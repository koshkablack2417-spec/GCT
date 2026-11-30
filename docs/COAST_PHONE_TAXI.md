# CoastPhone — taxi service prototype

## Controls
- Press **P** to open or close CoastPhone.
- Select **Вызвать такси** to dispatch a yellow GCT taxi.
- The prototype taxi moves toward the player and stops nearby.
- The phone reports when the taxi has arrived.

## Current scope
This is a first gameplay prototype. It does not yet include a phone-call animation, voice acting, fare calculation, GPS route, destination picker, passenger boarding, or a full taxi journey. Those are separate milestones.

The interface is a CanvasLayer overlay so it remains fixed on the screen while the 3D world moves. See the [Godot CanvasLayer documentation](https://docs.godotengine.org/ru/4.x/classes/class_canvaslayer.html).
