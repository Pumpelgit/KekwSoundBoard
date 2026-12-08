---
name: add-sound
description: Use when the user wants to add a new sound (emote) to KekwSoundBoard, e.g. "add this mp3 as /foo", "new sound", "añade un sonido". Covers placing the audio file, registering the entry in KekwSoundBoardPkg.lua, validation, and release.
---

# Add a sound to KekwSoundBoard

## How the addon works (read before editing)

- Audio files live in `Sounds/`. Supported: `.mp3`, `.wav` (also `.ogg` if the extension is written explicitly). WoW only sees new files after a **full game restart**, not `/reload`.
- Every sound is one entry in `KekwSoundBoardPkg.lua`, a table `data["<key>"] = { ... };`. `dir` is already defined at the top of that file.
- `<key>` becomes the slash command `/<key>`. Typing it makes the player `/say` the entry's `text`.
- Other players' addons recognise the sound by matching that exact `text` in chat, so **`text` must be unique** and everyone must run the same addon version to hear new sounds.
- Duplicate keys do not error: the later entry silently replaces the earlier one.

## Entry template

Append at the **end** of `KekwSoundBoardPkg.lua` (match the existing tab style):

```lua
data["<key>"] = {
	["text"] =		"* <what the player says> *",
	["AllianceEnemyText"] = 	"",
	["HordeEnemyText"] = 		"",
	["msg"] = " <what others see after the player's name>",
	["emote"] = "<optional emote token>",
	["file"] = dir.."<filename.ext>",
};
```

Field rules:
- `text` (required): wrapped in `* ... *`, unique across the file.
- `file` (required): `dir.."name.mp3"` with the extension included.
- `msg` (optional): printed as `PlayerName..msg`, so start it with a space. Use `""` for none.
- `emote` (optional): a `DoEmote` token such as `dance`, `roar`, `cheer`, `laugh`, `flex` (see `KekwSoundBoard_emotes` in `KekwSoundBoardData.lua`). Omit the line for no emote.
- `nsfw = true` (optional): only plays for players who ran `/kekw nsfw`.
- `cmd1`, `cmd2`, ... (optional): extra slash aliases.
- Keep `AllianceEnemyText` / `HordeEnemyText` as `""` unless the user gives values.

## Steps

Shortcut: `python3 -I tools/import_sound.py --repo . --src <file> --name <name> --key <short key> [--long keep|trim]` does steps 2 to 4 (keys max 8 characters; clips over 15 s need `--long`, ask the user first) (copy or convert, conflict checks, append entry). For sounds friends drop in the shared Google Drive folder, use the `import-drive-sounds` skill instead.


1. **Gather** from the user: the audio file (path or URL), the key/command, the `text`, and optionally `msg`, `emote`, nsfw. Propose defaults from the file name if they don't specify; ask only for what you can't infer.
2. **Copy the audio** into `Sounds/` with a lowercase name, no spaces or accents (e.g. `mi_sonido.mp3`). If the source is another format, ask before converting (ffmpeg if available). Warn if the file is longer than ~10 s or larger than ~1 MB.
3. **Check for conflicts** before editing:
   - key not already used: `grep -ni 'data\["<key>"\]' KekwSoundBoardPkg.lua`
   - key not a built-in WoW slash command (`/dance`, `/roar`, `/who`, `/sit`, ...) or an existing `cmdN` alias
   - `text` not already used: `grep -nF '"<text>"' KekwSoundBoardPkg.lua`
   - file name not already in `Sounds/`
4. **Append the entry** using the template.
5. **Validate**: `luac -p KekwSoundBoardPkg.lua` if Lua is installed; otherwise re-read the new block and check quotes, commas and the closing `};`. Confirm the `file` name matches the file in `Sounds/` exactly (case included).
6. **Tell the user** to fully restart WoW (new files are not picked up by `/reload`), then test with `/kekw play <key>` (private) or `/<key>` (says it out loud).
7. **Release (only when the user asks)**: bump `## Version` in both `KekwSoundBoard.toc` and `KekwSoundBoard_Mainline.toc`, add the changelog section, commit and push to master. The release workflow tags it and publishes the zip; don't push tags yourself. Never commit or push without the user's OK.

## Don't

- Don't change other entries, the playback code, or the `.toc` file list.
- Don't reuse an existing `text`; that breaks the other sound.
