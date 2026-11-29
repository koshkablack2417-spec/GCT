# GCT Mission System

## Status
Mission manager code and three opening-mission data entries have been added as an early implementation. The scene still needs mission trigger areas, HUD widgets, dialogue, GPS integration and an in-engine test pass.

## Flow
- Mission definitions are loaded from `res://data/opening_missions.json`.
- `MissionManager.start_mission(id)` begins an available mission.
- `complete_current_objective()` advances the objective index.
- `fail_active_mission(reason)` ends the active mission as failed.
- Signals expose mission start, objective change, completion and failure to HUD/scene scripts.
- Completion is passed to the existing SaveManager.

## First missions
1. A New Morning — home introduction and first drive.
2. Our Neighborhood — explore the local district.
3. A First Drive — learn driving and parking.

These are original GCT missions, not reproductions of GTA missions. They are data and logic foundations; gameplay triggers and presentation remain to be implemented and tested.
