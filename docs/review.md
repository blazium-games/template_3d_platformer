# Review: Platformer 3D (phase 2, art and polish)

## What was missing or weak

- Art: the whole level was grey-box primitives. The player was a blue capsule, the goal a thin yellow stick, the deck and step plain boxes on a flat blue background. Nothing read as a platformer.
- Readability: the camera sat far back and never moved, so the player was small and the gap was hard to judge.
- Feedback: rules were silent. A rejected air leap, a fall back to the start, and reaching the goal gave no sound, text, or effect. The goal changed scenes on the same frame it was touched.
- HUD: none. No title, no controls hint, no pause indicator (Esc froze the game with no sign that it was paused).
- Audio: none at all.
- Follow-on scene: `rise.tscn` was an empty green slab and a box, with no hint that the cling was unlocked.
- Docs: README media links were relative, so they break in the release zip (docs/media is excluded). No credits, no publishing section.

## What changed

- Art (CC0, `assets/`): KayKit Platformer pieces for the deck, step, goal flag, star, pillars, sign, cones, and floating background platforms (one shared texture). The player is the KayKit Knight with idle, run, and jump clips borrowed from the KayKit Rig_Medium animation libraries (`scripts/walker_look.gd`). Collision shapes and positions are unchanged, so the jump, the gap, and the goal distance behave exactly as before.
- Look: procedural sky, light fog, SSAO, soft glow, warmer sun with shadows. The rise scene gets its own dusk sky.
- Camera: follows the Walker smoothly and stops at deck height when you fall, so a fall reads as a fall.
- Feedback (`scripts/feel.gd`, `scripts/hud.gd`): HUD in m5x7 with a #231C37 panel and #AD41DE accent bar, controls hint, notice line for each rule ("No second leap in the air", "You fell. Back to the start", "Star!", "Goal! On to the next scene", "Wall cling unlocked"), pause veil "Paused / Esc to resume", "Made with Blazium". Sounds for leap, rejected leap, star, fall, goal at -12 dB. Dust puffs on leap and landing, sparkles on the star and goal, a small shake on reject/fall/goal, a pop tween on the flag and star.
- Goal: one second beat (pause-aware) before the scene change so the jingle and burst are seen.
- Star: a cosmetic pickup over the gap. It is not a rule and has no test; it only gives the leap a target.
- Capture driver: `DEMO_NO_CAPTIONS=1` hides captions and HUD for a clean header frame; caption moved below the HUD panel.
- README: absolute media URLs, header image, updated level description and file guide, Publish on Blazium Games, Credits. `assets/CREDITS.md` lists every file. `docs/.gdignore` keeps the engine from importing docs/media.

## Still left

- The cling rule is still only a flag: the rise scene shows the unlock but has no player or wall to cling to yet. That is the intended next step for whoever extends the starter.
- The star is not counted or saved. A real collectible would need a rule and a test.
- No music loop (kept the download small).
- The first headless import of the KayKit .gltf files prints `ERROR: Parameter "t" is null.` once per model (engine importer bug); a second import is clean and the models render.
- The notice fade keeps running while paused (the HUD processes always so the veil can show).
