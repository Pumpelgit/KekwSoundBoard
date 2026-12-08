# KekwSoundBoard

## [v2.3.0](https://github.com/Pumpelgit/KekwSoundBoard/tree/v2.3.0) (2026-12-08)
[Full Changelog](https://github.com/Pumpelgit/KekwSoundBoard/compare/v2.2.1...v2.3.0) [Previous Releases](https://github.com/Pumpelgit/KekwSoundBoard/releases)

- Aviso de actualización: el addon comparte su versión con la hermandad y el grupo; si alguien tiene una más nueva, sale una ventana (una vez por sesión) con el enlace del instalador  
- Comando nuevo: /kekw version  

## [v2.2.1](https://github.com/Pumpelgit/KekwSoundBoard/tree/v2.2.1) (2026-12-08)
[Full Changelog](https://github.com/Pumpelgit/KekwSoundBoard/compare/v2.1.0...v2.2.1) [Previous Releases](https://github.com/Pumpelgit/KekwSoundBoard/releases)

- Sonidos nuevos de amigos: /peru, /max, /cena, cada uno con su frase, mensaje y emote  
- Sonido nuevo: /payaso  
- Opción "Risa de payaso al morir" (solo local, con botón de prueba)  
- Página de KekwSoundBoard en Opciones > AddOns del juego, con los mismos controles que la pestaña Opciones  

## [v2.1.0](https://github.com/Pumpelgit/KekwSoundBoard/tree/v2.1.0) (2026-12-06)
[Full Changelog](https://github.com/Pumpelgit/KekwSoundBoard/compare/v2.0.1...v2.1.0) [Previous Releases](https://github.com/Pumpelgit/KekwSoundBoard/releases)

- Parar sonidos: "Parar" los corta en tu juego y "Parar para todos" corta tus propios sonidos también a quien te oyó en /decir (con esta versión)  
- Opción "un sonido a la vez" (activada por defecto) y elección del canal de audio  
- Ventana nueva: pestañas Todos / Favoritos / Recientes / Opciones, buscador por nombre o frase, lo que suena ahora, botón Aleatorio, posición recordada  
- Botón del minimapa: clic derecho abre opciones, clic central para los sonidos; se puede ocultar  
- Atajos de teclado (abrir, parar, parar para todos, aleatorio) y compartimento de addons  
- Comandos nuevos: /kekw stop, /kekw stopall, /kekw random, /kekw options  
- 10 sonidos nuevos: gatoRisa, ranarisa, gondor, hayuno, lohtioh, orcosLOTR, pajaro, tension, tevoymata, toma  

## [v1.1.1](https://github.com/Pumpelgit/KekwSoundBoard/tree/v1.1.1) (2026-03-29)
[Full Changelog](https://github.com/Pumpelgit/KekwSoundBoard/commits/v1.1.1) [Previous Releases](https://github.com/Pumpelgit/KekwSoundBoard/releases)

- Update release.yml  
- Update release.yml  
- Merge KekwSoundBoard\_Classic into main addon  
    Combines the two-addon structure into a single addon folder.  
    Audio files moved to Sounds/, pkg.lua moved to root, Classic  
    TOC and junk files removed.  
- Fix slash commands line in Classic TOC being parsed as file path  
    The line listing slash commands was not prefixed with ## so WoW's  
    TOC parser tried to load it as a file.  
- Update release.yml  
- Update release.yml  
- Update release.yml  
- Update release.yml  
- Add Version field to TOC files for WoWUp update detection  
- Update release.yml  
- Fix ADDON\_ACTION\_FORBIDDEN error in dungeons  
    Replace loadstring() with a proper closure for slash command handlers.  
    loadstring() produces tainted closures that can't call protected  
    functions like SendChatMessage inside instances.  
- Add install guide for friends  
- Update release.yml  
- Update release.yml  
- Add Mainline flavor TOC for WowUp Hub compatibility  
- Update release.yml  
- Update release.yml  
- Update release.yml  
- Update release.yml  
- Update release.yml  
- Create release.yml  
- Update readme with KekwSoundBoard references  
- Remove workflow (add via GitHub UI)  
- Rename addon to KekwSoundBoard  
    - Renamed all files, folders, and code references  
    - LeeroyHillCatsPower -> KekwSoundBoard  
    - LHCP\_Classic -> KekwSoundBoard\_Classic  
    - LHCP\_ prefix -> Kekw\_ prefix  
    - /lhcp command -> /kekw command  
    - Updated .pkgmeta for BigWigs packager  
- Rename addon to KekwSoundBoard  
    - Renamed all files, folders, and code references  
    - LeeroyHillCatsPower -> KekwSoundBoard  
    - LHCP\_Classic -> KekwSoundBoard\_Classic  
    - LHCP\_ prefix -> Kekw\_ prefix  
    - /lhcp command -> /kekw command  
    - Updated .pkgmeta for BigWigs packager  
- Temporarily remove workflow (will add via GitHub UI)  
- Restructure repo for WowUp compatibility  
    - Main addon files at repo root  
    - LHCP\_Classic as subfolder with move-folders in .pkgmeta  
    - BigWigs packager workflow for proper releases  
