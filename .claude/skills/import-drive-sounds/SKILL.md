---
name: import-drive-sounds
description: Use when the user asks to check the shared Google Drive folder for new KekwSoundBoard sounds from friends ("check the drive", "import new sounds", "mira el drive"). Downloads new uploads, adds each to the addon with its own slash command, commits and pushes to master, and syncs the PC clone.
---

# Import friends' sounds from Google Drive into KekwSoundBoard

The user asked for this flow to run in one go: no preview or approval step per sound. The one exception: clips longer than 15 s need the user's answer first (see step 4).

## Fixed facts

- Drive folder: "KekwSoundBoard sounds", id `1EGtEKyDjbj72E9YFHAGreqEUJwSUCbB-`
  (https://drive.google.com/drive/folders/1EGtEKyDjbj72E9YFHAGreqEUJwSUCbB-). Also stored in `tools/drive_imports.json`.
- Repo: https://github.com/Pumpelgit/KekwSoundBoard (public). Push straight to `master`, never a feature branch.
- PC clone: `F:\World of Warcraft\_forever_\Interface\AddOns\KekwSoundBoard`. It has git but no credentials, so it can pull but not push.
- `tools/drive_imports.json` maps Drive file id to what was imported. A file whose id is listed there is never imported again, even if renamed.
- `tools/import_sound.py` does the per-file work: derives the key (lowercase ASCII letters and digits, at most 8 characters, adds a number if taken, avoids common WoW commands), converts anything that is not .mp3/.ogg/.wav to mp3, refuses clips over 15 s unless told `--long keep` or `--long trim`, copies into `Sounds/`, appends the `data["key"]` entry to `KekwSoundBoardPkg.lua` and records the manifest entry. The slash command `/<key>` is registered automatically by the addon from that entry.

## Steps

1. **Repo**: work in a cloud clone with push access (`add_repo` Pumpelgit/KekwSoundBoard with access "push" if the session lacks it). `git pull --ff-only origin master` so you start from the latest master.
2. **List the folder**: Drive `search_files` with query `parentId = '1EGtEKyDjbj72E9YFHAGreqEUJwSUCbB-' and trashed = false`, `includeRichMetadata: true`, `excludeContentSnippets: true`. Page through `nextPageToken`. Also look one level into subfolders (`mimeType = 'application/vnd.google-apps.folder'`) in case a friend made one.
3. **Pick new files**: drop every file whose id is already a key under `imported` in `tools/drive_imports.json`. Skip non-audio files (Google Docs, images, etc.) and say so in the reply. Videos (.mp4, .webm, .mov) are fine: ffmpeg takes their audio.
   If nothing is new, tell the user "no new sounds" and stop (no commit).
4. **Download and import each new file**, one at a time:
   - `download_file_content` with the file id. The binary is saved to a path printed in the result (under `/tmp/claude-tool-results/`). Use that path; never paste base64.
   - **Pick a really short key yourself** (the user wants short commands): 3 to 6 letters if possible, never more than 8, lowercase, one recognisable word from the title (e.g. "Toma Jaja Que Risa.mp3" -> `toma` or `jaja`; "Gandalf you shall not pass.m4a" -> `pass` or `gandalf`). If the title already names a command (`/foo`, `foo - ...`), use that. Pass it as `--key`.
   - **Write a message that fits the sound** (the user wants every sound to have one), based on what the file is (title, the meme or quote it comes from):
     - `--text`: what the player says in /say, wrapped in `* ... *`, short and recognisable, often the catchphrase itself (e.g. `* AND HIS NAME IS JOHN CENA! *`, `* ALERTA! ALERTA PERU! *`). Must be unique; the script errors if it is taken.
     - `--msg`: what others see after the player's name, in Spanish like the rest of the addon, starting with a space (e.g. ` invoca a John Cena!`).
     - `--emote`: one fitting emote token from those already used in the file: dance, roar, cheer, flex, cry, point, gasp, threaten, salute, wave, laugh.
   - Run:
     `python3 -I tools/import_sound.py --repo . --src "<saved path>" --name "<Drive title>" --key <short> --text "<text>" --msg "<msg>" --emote <emote> --drive-id <id> --uploader "<ownerName, else lastModifyingUserName>"`
   - It prints one JSON line. `added` gives the final key (a digit is appended if yours was taken); `skipped` means already imported; `error` means the file is not usable audio: report it and continue with the rest.
   - `too_long` (over 15 s): nothing was imported. Finish and push the other files first, then ask the user with one decision card per long clip (title, length): "Trim to 15 s" / "Keep it whole" / "Skip it". On their answer, rerun with `--long trim` or `--long keep` and commit and push again; for "Skip it" add the id to the manifest by hand with `"skipped": true` so it is not asked again.
5. **Validate**: `luac -p KekwSoundBoardPkg.lua` if available; otherwise check the appended blocks look like the template and `git diff --stat` only touches `Sounds/`, `KekwSoundBoardPkg.lua` and `tools/drive_imports.json`.
6. **Version and changelog (every import is a release)**: bump the patch number of `## Version` in both `KekwSoundBoard.toc` and `KekwSoundBoard_Mainline.toc` (e.g. v2.2.0 -> v2.2.1). At the top of `CHANGELOG.md`, below the `# KekwSoundBoard` title, add a section in the existing format:
   `## [vX.Y.Z](https://github.com/Pumpelgit/KekwSoundBoard/tree/vX.Y.Z) (YYYY-MM-DD)`, the `[Full Changelog](.../compare/<previous>...vX.Y.Z) [Previous Releases](...)` line, then `- Sonidos nuevos de amigos: /foo, /bar  `.
7. **Commit and push** in one commit: message `Add friends' sounds: /foo, /bar (vX.Y.Z)`, author as configured, with the session's attribution trailer. `git push origin master`. If the push is rejected because master moved, `git pull --rebase origin master` and push again once.
8. **Sync the PC clone**: start a Remote Control session in `F:\World of Warcraft\_forever_\Interface\AddOns` that runs, in `KekwSoundBoard`: `git status --short` (stop and report if there are local changes), then `git pull --ff-only origin master`, and reports the new HEAD. If Remote Control is unavailable, copy the new `Sounds/` files and `KekwSoundBoardPkg.lua` with `device_commit_files` and tell the user to run `git pull` later.
9. **Clean up Drive** (the user wants imported files removed from the folder): for each file imported in this run (and each "Skip it" file), `trash_file` it if its `canTrash` is true. The Drive connector usually can't trash files it didn't create (friends' uploads, even the user's own), so where `canTrash` is false, don't try: list those files with their links in the reply and ask the user to delete them in Drive. The manifest stops them from being imported twice either way.
10. **Reply** with: the list of new commands (`/key` from "Drive title", by uploader), anything skipped and why, the commit and release links, and a reminder that WoW must be fully restarted (not `/reload`) to load new sound files, and that friends need the updated addon to hear them.

## How the release happens

`.github/workflows/release.yml` runs on every push to master that changes `KekwSoundBoard.toc`: it tags the commit with the toc version, builds the zip with the BigWigs packager and publishes the GitHub release (with `KekwSoundBoard.zip`, the stable download name friends use). This session cannot push tags or create releases itself, so never try; the version bump in step 6 is what triggers it. After pushing, check the run: `gh api repos/Pumpelgit/KekwSoundBoard/actions/runs?per_page=1` and report the release link (https://github.com/Pumpelgit/KekwSoundBoard/releases/tag/vX.Y.Z) or the failure. If the workflow file is missing from the repo, tell the user releases are not automatic and point them to add it.

## Don't

- Don't trash Drive files that were not imported (errors, non-audio, clips still waiting on the user); the manifest, not the folder, is what tracks progress.
- Don't edit existing sound entries or the playback code.
- Don't push to any branch other than master.
