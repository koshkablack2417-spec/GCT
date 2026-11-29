# Startup, Save/Load, and Opening Mission

## Startup flow
1. Boot into the GRAND COAST title menu.
2. Show New Game, Continue, and Quit.
3. Continue is disabled when no valid save exists.
4. New Game initializes a fresh profile and starts the prologue.
5. Continue loads local progress and opens the free-roam prototype.

## Save data
The prototype stores JSON in Godot's user data directory at user://grand_coast_save.json. Fields include schema version, mission progress, completed missions, unlocked and active characters, player position, money, and in-game day/time.

Production still needs atomic writes/backups, multiple slots, autosave checkpoints, corruption recovery, settings/profile separation, and overwrite confirmation.

## Prologue — The First Morning
An original cinematic opening inspired by the broad dramatic-prologue structure of open-world crime adventures, not a recreation of GTA V's bank heist, characters, scenes, or tactics.

1. Dawn establishing shot over the Costa del Sol; quiet morning in Los Pacos.
2. Konstantin receives a call about an urgent fictional situation.
3. Follow a GPS marker to a meeting point.
4. A dramatic incident happens off-screen; no real-world bank-security bypass, weapon, hostage, or escape tactics are depicted.
5. Complete a timed driving sequence and reach a safe story checkpoint.
6. Mission ends, title card appears, free roam begins.

This is a narrative scaffold, not yet a full playable heist. Next: dialogue, camera timeline, road blockout, vehicle spawn, mission triggers, objective HUD, checkpoint integration, sound, and original animation.

## Persistence
Autosave after mission completion. Manual save from pause menu is planned. Continue restores progress and unlocks. Initial profile has Konstantin and Miroslava only; Yashin and Lucy remain story unlocks.
