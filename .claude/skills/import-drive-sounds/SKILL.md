---
name: import-drive-sounds
description: Use when the user asks to check the shared Google Drive folder for new KekwSoundBoard sounds from friends ("check the drive", "import new sounds", "mira el drive"). Downloads new uploads, adds each to the addon with its own slash command, commits and pushes to master, and syncs the PC clone.
---

# Import friends' sounds from Google Drive into KekwSoundBoard

The user asked for this flow to run in one go: no preview or approval step per sound.

## Fixed facts

- Drive folder: "KekwSoundBoard sounds", id `1EGtEKyDjbj72E9YFHAGreqEUJwSUCbB-`
  (https://drive.google.com/drive/folders/1EGtEKyDjbj72E9YFHAGreqEUJwSUCbB-). Also stored in `tools/drive_imports.json`.
- Repo: https://github.com/Pumpelgit/KekwSoundBoard (public). Push straight to `master`, never a feature branch.
- PC clone: `F:\World of Warcraft\_forever_\Interface\AddOns\KekwSoundBoard`. It has git but no credentials, so it can pull but not push.
- `tools/drive_imports.json` maps Drive file id to what was imported. A file whose id is listed there is never imported again, even if renamed.
- `tools/import_sound.py` does the per-file work: derives the key (lowercase ASCII letters and digits from the file name, adds a number if taken, avoids common WoW commands), converts anything that is not .mp3/.ogg/.wav to mp3, trims clips over 15 s, copies into `Sounds/`, appends the `data["key"]` entry to `KekwSoundBoardPkg.lua` and records the manifest entry. The slash command `/<key>` is registered automatically by the addon from that entry.

## Steps

1. **Repo**: work in a cloud clone with push access (`add_repo` Pumpelgit/KekwSoundBoard with access "push" if the session lacks it). `git pull --ff-only origin master` so you start from the latest master.
2. **List the folder**: Drive `search_files` with query `parentId = '1EGtEKyDjbj72E9YFHAGreqEUJwSUCbB-' and trashed = false`, `includeRichMetadata: true`, `excludeContentSnippets: true`. Page through `nextPageToken`. Also look one level into subfolders (`mimeType = 'application/vnd.google-apps.folder'`) in case a friend made one.
3. **Pick new files**: drop every file whose id is already a key under `imported` in `tools/drive_imports.json`. Skip non-audio files (Google Docs, images, etc.) and say so in the reply. Videos (.mp4, .webm, .mov) are fine: ffmpeg takes their audio.
   If nothing is new, tell the user "no new sounds" and stop (no commit).
4. **Download and import each new file**, one at a time:
   - `download_file_content` with the file id. The binary is saved to a path printed in the result (under `/tmp/claude-tool-results/`). Use that path; never paste base64.
   - Run:
     `python3 -I tools/import_sound.py --repo . --src "<saved path>" --name "<Drive title>" --drive-id <id> --uploader "<ownerName, else lastModifyingUserName>"`
   - It prints one JSON line. `added` gives the key; `skipped` means already imported; `error` means the file is not usable audio: report it and continue with the rest.
   - If the uploader wrote a command in the file name like `/foo` or `foo - something`, the script uses the whole stem. Pass `--key foo` only when the title plainly names the command.
5. **Validate**: `luac -p KekwSoundBoardPkg.lua` if available; otherwise check the appended blocks look like the template and `git diff --stat` only touches `Sounds/`, `KekwSoundBoardPkg.lua` and `tools/drive_imports.json`.
6. **Changelog**: add the new commands under an `## Unreleased` heading at the top of `CHANGELOG.md` (create it if missing, below the `# KekwSoundBoard` title), e.g. `- Sonidos nuevos de amigos: /foo, /bar`.
7. **Commit and push** in one commit: message `Add friends' sounds: /foo, /bar`, author as configured, with the session's attribution trailer. `git push origin master`. If the push is rejected because master moved, `git pull --rebase origin master` and push again once.
8. **Sync the PC clone**: start a Remote Control session in `F:\World of Warcraft\_forever_\Interface\AddOns` that runs, in `KekwSoundBoard`: `git status --short` (stop and report if there are local changes), then `git pull --ff-only origin master`, and reports the new HEAD. If Remote Control is unavailable, copy the new `Sounds/` files and `KekwSoundBoardPkg.lua` with `device_commit_files` and tell the user to run `git pull` later.
9. **Reply** with: the list of new commands (`/key` from "Drive title", by uploader), anything skipped and why, the commit link, and a reminder that WoW must be fully restarted (not `/reload`) to load new sound files, and that friends need the updated addon to hear them.

## Releasing (only when the user asks)

Friends who install from the GitHub release zip only get new sounds after a release: bump `## Version` in both `.toc` files, move `## Unreleased` in the changelog to the new version, commit, push, then push the `vX.Y.Z` tag. Ask once before tagging.

## Don't

- Don't delete or move files in the Drive folder; the manifest is what tracks progress.
- Don't edit existing sound entries or the playback code.
- Don't push to any branch other than master.
