#!/usr/bin/env python3
"""Add one downloaded audio file to KekwSoundBoard.

Copies (or converts) the file into Sounds/, appends a data["<key>"] entry to
KekwSoundBoardPkg.lua and, with --drive-id, records it in tools/drive_imports.json
so later runs skip it.

Usage:
  python3 -I tools/import_sound.py --repo . --src /path/blob.mp3 --name "Original Name.mp3" \
      [--drive-id ID] [--uploader "Friend"] [--key custom] [--long keep|trim] \
      [--text "* what the player says *"] [--msg " what others see after the name"] [--emote cheer] [--dry-run]

Prints one JSON line with the result: {"status": "added"|"skipped"|"too_long"|"error", ...}.
Clips over 15 s are not imported unless --long says what to do (ask the user first).
Keys are kept short: at most 8 characters.
"""
import argparse
import datetime
import json
import os
import re
import shutil
import subprocess
import sys
import unicodedata

PLAYABLE = {".mp3", ".ogg", ".wav"}
MAX_SECONDS = 15
MAX_KEY = 8
# Common built-in WoW slash commands; the addon also skips taken commands at runtime.
RESERVED = {
    "dance", "roar", "cheer", "laugh", "lol", "flex", "sit", "sleep", "kneel", "wave",
    "who", "say", "s", "yell", "y", "party", "p", "guild", "g", "raid", "r", "w",
    "whisper", "emote", "e", "me", "reload", "rl", "help", "logout", "camp", "quit",
    "exit", "afk", "dnd", "roll", "random", "invite", "inv", "kick", "join", "leave",
    "target", "tar", "follow", "f", "train", "chicken", "kiss", "hug", "cry", "kekw",
    "played", "time", "macro", "console", "script", "run", "dump", "stopwatch", "trade",
}


def slug(text):
    text = unicodedata.normalize("NFKD", text).encode("ascii", "ignore").decode()
    return re.sub(r"[^a-z0-9]", "", text.lower())


def out(**kw):
    print(json.dumps(kw, ensure_ascii=False))


def duration(path):
    try:
        r = subprocess.run(
            ["ffprobe", "-v", "error", "-show_entries", "format=duration",
             "-of", "default=nw=1:nk=1", path],
            capture_output=True, text=True, timeout=60)
        return float(r.stdout.strip())
    except Exception:
        return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", default=".")
    ap.add_argument("--src", required=True)
    ap.add_argument("--name", required=True, help="original file name, used for the key")
    ap.add_argument("--key")
    ap.add_argument("--drive-id")
    ap.add_argument("--uploader", default="")
    ap.add_argument("--long", choices=["keep", "trim"])
    ap.add_argument("--text", help='said in /say, e.g. "* AND HIS NAME IS JOHN CENA! *"')
    ap.add_argument("--msg", help='shown after the player name, starts with a space')
    ap.add_argument("--emote", help="DoEmote token, e.g. cheer, flex, dance, roar")
    ap.add_argument("--dry-run", action="store_true")
    a = ap.parse_args()

    repo = os.path.abspath(a.repo)
    pkg = os.path.join(repo, "KekwSoundBoardPkg.lua")
    sounds = os.path.join(repo, "Sounds")
    manifest_path = os.path.join(repo, "tools", "drive_imports.json")

    manifest = {"imported": {}}
    if os.path.exists(manifest_path):
        with open(manifest_path, encoding="utf-8") as f:
            manifest = json.load(f)
    if a.drive_id and a.drive_id in manifest.get("imported", {}):
        return out(status="skipped", reason="already imported", name=a.name,
                   key=manifest["imported"][a.drive_id].get("key"))

    stem, ext = os.path.splitext(a.name)
    ext = ext.lower()
    base = slug(a.key or stem)
    if not base:
        base = "sonido"
    if base[0].isdigit() and not a.key:
        base = "s" + base
    base = base[:MAX_KEY]

    with open(pkg, encoding="utf-8") as f:
        lua = f.read()
    used_keys = {k.lower() for k in re.findall(r'data\["([^"]+)"\]\s*=', lua)}
    used_keys |= {k.lower() for k in re.findall(r'\["cmd\d+"\]\s*=\s*"([^"]+)"', lua)}
    used_texts = set(re.findall(r'\["text"\]\s*=\s*"([^"]*)"', lua))
    used_files = {n.lower() for n in os.listdir(sounds)}

    if a.text:
        a.text = a.text.replace('"', "'").strip()
        if not a.text.startswith("*"):
            a.text = "* %s *" % a.text
        if a.text in used_texts:
            return out(status="error", reason="text already used by another sound: " + a.text, name=a.name)
    key, n = base, 2
    while (key in used_keys or key in RESERVED
           or "* %s *" % key in used_texts
           or any(key + e in used_files for e in PLAYABLE)):
        key, n = "%s%d" % (base[:MAX_KEY - len(str(n))], n), n + 1
    text = a.text or "* %s *" % key

    probe = duration(a.src)
    if probe is None:
        return out(status="error", reason="not a readable audio file", name=a.name)

    if probe > MAX_SECONDS and not a.long:
        return out(status="too_long", name=a.name, seconds=round(probe, 1), key=key)
    trim = probe > MAX_SECONDS and a.long == "trim"
    convert = ext not in PLAYABLE or trim
    out_ext = ".mp3" if convert else ext
    dest_name = key + out_ext
    dest = os.path.join(sounds, dest_name)

    if not a.dry_run:
        if convert:
            cmd = ["ffmpeg", "-nostdin", "-loglevel", "error", "-y", "-i", a.src, "-vn",
                   *(["-t", str(MAX_SECONDS)] if trim else []), "-ac", "2", "-ar", "44100",
                   "-codec:a", "libmp3lame", "-b:a", "128k", dest]
            r = subprocess.run(cmd, capture_output=True, text=True, timeout=300)
            if r.returncode != 0:
                return out(status="error", reason="ffmpeg failed: " + r.stderr[-300:], name=a.name)
        else:
            shutil.copyfile(a.src, dest)

        lines = ['data["%s"] = {' % key,
                 '\t["text"] =\t\t"%s",' % text,
                 '\t["AllianceEnemyText"] = \t"",',
                 '\t["HordeEnemyText"] = \t\t"",']
        if a.msg:
            m = a.msg.replace('"', "'")
            lines.append('\t["msg"] = "%s",' % (m if m.startswith(" ") else " " + m))
        if a.emote:
            lines.append('\t["emote"] = "%s",' % re.sub(r"[^a-z]", "", a.emote.lower()))
        lines += ['\t["file"] = dir.."%s",' % dest_name, '};']
        entry = "\n".join(lines) + "\n"
        with open(pkg, "a", encoding="utf-8", newline="\n") as f:
            if not lua.endswith("\n"):
                f.write("\n")
            f.write(entry)

        if a.drive_id:
            manifest.setdefault("imported", {})[a.drive_id] = {
                "name": a.name,
                "key": key,
                "file": dest_name,
                "uploader": a.uploader,
                "imported_at": datetime.date.today().isoformat(),
            }
            with open(manifest_path, "w", encoding="utf-8", newline="\n") as f:
                json.dump(manifest, f, indent=2, ensure_ascii=False)
                f.write("\n")

    notes = []
    if convert:
        notes.append("converted to mp3" + (" and trimmed to %ds" % MAX_SECONDS if trim else ""))
    if key != base:
        notes.append("key %s was taken, used %s" % (base, key))
    out(status="added", name=a.name, key=key, file=dest_name, text=text,
        seconds=round(probe, 1), notes=notes, dry_run=a.dry_run)


if __name__ == "__main__":
    sys.exit(main())
