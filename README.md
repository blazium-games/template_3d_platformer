# Platformer 3D

![Platformer 3D](https://raw.githubusercontent.com/blazium-games/template_3d_platformer/master/docs/media/header.png)

![Platformer 3D screenshot](https://raw.githubusercontent.com/blazium-games/template_3d_platformer/master/docs/media/screenshot.png)

[Watch the preview (MP4)](https://github.com/blazium-games/template_3d_platformer/blob/master/docs/media/preview.mp4)

Jump onto one platform and reach the goal. A second jump in the air is rejected.

Follow-on scene: `scenes/rise.tscn`.

## What you get

- A small 3D level built from KayKit platformer pieces: a green deck, a gap, and a blue step with a yellow goal flag on top, on pillars in the sky.
- A knight player (`Walker`, the KayKit Knight) with walking, one leap, gravity, and idle, run, and jump animations.
- A star over the gap that you can grab on the way. It is only for show and changes no rule.
- A HUD in the m5x7 pixel font: title panel, a notice line for every rule (rejected air leap, fall, star, goal), a pause veil, and a "Made with Blazium" line.
- Sounds for leap, rejected leap, star, fall, and goal; dust puffs, sparkles, a follow camera, and a small screen shake.
- Rules in plain GDScript (`scripts/rules.gd`) with Autowork tests, so you can change them without opening a window.
- A wall-cling rule that stays locked until the follow-on scene grants it, ready for you to build on.
- A scripted demo in `tools/capture/` that plays the level and prints `CHECK` lines.

## How to play

- Walk with WASD, the left stick, or the d-pad.
- Leap with Space or the south gamepad button. You get one leap until you land again.
- Leap the gap onto the blue step and touch the yellow flag. After a short goal jingle the game moves on to `scenes/rise.tscn`.
- If you fall off, you go back to the start.
- Escape or Start pauses. Press it again to resume.

## Where to start editing

- `scripts/rules.gd` for the rules: leaping, the goal, and the cling.
- `scripts/presenter.gd` for input, movement, the star, and the scene change.
- `scripts/feel.gd` for sounds, particles, the follow camera, and screen shake.
- `scripts/hud.gd` for the HUD text and the pause veil. `scripts/walker_look.gd` for the knight model and its animations.
- `scenes/opener.tscn` for the level layout, sky, lights, and camera. The art lives in `assets/`.
- `scenes/rise.tscn` and `scripts/rise_grant.gd` for the follow-on scene.
- `tests/gdscript/test_loop.gd` for the rule tests.

To replay the demo from the preview: `blazium --path . res://tools/capture/capture.tscn`. Set `DEMO_NO_CAPTIONS=1` to hide the captions and the HUD.

## Open

Download the editor from [blazium.app/download](https://blazium.app/download), or install it with:

```text
blazium-cli install latest-release
```

Open this folder and press Play. The main scene is `scenes/opener.tscn`.

## Controls

WASD, the left stick, or the d-pad moves. Space or the south gamepad button leaps. Escape or Start pauses. F, left click, or the west gamepad button is the primary action. It is in the input map for you to use, but this starter does not bind it to anything yet.

## Tests

From this folder, with `blazium` on your PATH:

```text
blazium --headless --path . -s res://run_tests.gd
python tools/check_names.py
```

Exit code 0 on both is the pass. Crash reporting is in [docs/crash-reporting.md](docs/crash-reporting.md). How to extend this starter is in [docs/engineer.md](docs/engineer.md).

Game MCP tools: `read_plat3d, reset_plat3d, set_halt, exercise_plat3d`. `exercise_*` calls one public rule method. Pass `action` and an `args` array. It is not eval. Headless Autowork does not start MCP unless you also pass `--enable-mcp`.

## Blazium Engine

[Blazium Engine](https://blazium.app) is the free MIT game engine. The editor belongs to it. `blazium-cli` installs editors, manages projects, remote-controls a running editor, and deploys to Steam and itch.io. Two lines ship: `blazium-dev` is the Godot 4.3+ line, and `blazium_4.8` is the Godot 4.8+ line. Hub, the crash reporter, skills, and subagents track `blazium_4.8`.

## Blazium Games

[Blazium Games](https://blazium.games) is a separate store, operated by Divine Games, Inc. It is the platform for playing and publishing games, applications, mods, and assets. A game on that store does not have to be made with the Blazium engine, and the engine does not require that store. `chauffeur` is the only upload tool for Blazium Games. Docs are at [docs.blazium.games](https://docs.blazium.games).

## Publish on Blazium Games

Games made from this starter can be published on [Blazium Games](https://blazium.games). Docs are at [docs.blazium.games](https://docs.blazium.games). Upload builds with `chauffeur` (the `@blazium-games/cli` package). The Blazium engine and the Blazium Games store are independent: a game on the store does not have to use the engine, and the engine does not require the store.

## Credits

Art, sounds, and the font are CC0 packs from itch.io: KayKit Platformer and KayKit Adventurers (Kay Lousberg), Ninja Adventure (pixel-boy), Interface SFX Pack 1 (obsydianx), and m5x7 (managore). The full list of files is in [assets/CREDITS.md](assets/CREDITS.md).

## Community

- Official website: [https://blazium.app/](https://blazium.app/)
- IndieDB blog: [https://www.indiedb.com/engines/blazium-engine](https://www.indiedb.com/engines/blazium-engine)
- Official community: [Discord](https://blazium.app/chat)
- Docs: [docs.blazium.app](https://docs.blazium.app)

## Platform

- Docs: [docs.blazium.app](https://docs.blazium.app) and [docs.blazium.games](https://docs.blazium.games)
- Skills: `npm install @blazium-engine/skills`
- Editor MCP: http://127.0.0.1:6506/mcp for scenes, scripts, and Autowork tools
- Game MCP: http://127.0.0.1:6507/mcp for this starter only
- CLI: [blazium-cli](https://github.com/blazium-games/blazium-cli) installs the editor. It is not the Games uploader.
- Hub: [BlaziumHub](https://github.com/blazium-games/blazium-hub) opens projects in the editor
- Launcher: [BlaziumLauncher](https://github.com/blazium-games/games_launcher) plays store games. It does not open this starter.
- Support: [blazium-games/support](https://github.com/blazium-games/support/issues). Status: [status.blazium.games](https://status.blazium.games)

Run one starter at a time. Every starter uses ports 6506 and 6507.

## Support

- Bugs in this starter: open an issue on this repository.
- Engine bugs: [blazium-games/blazium](https://github.com/blazium-games/blazium/issues).
- Store, account, or payment issues: [blazium-games/support](https://github.com/blazium-games/support/issues) or [blazium.games/support](https://blazium.games/support). Email [support@blazium.games](mailto:support@blazium.games) for account and payment problems. Do not post passwords, login codes, API keys, or payment details.
- Security reports: use the private advisory on [blazium-games/support](https://github.com/blazium-games/support/security/advisories/new). Do not open a public issue.
- Status: [status.blazium.games](https://status.blazium.games).

## License

Licensed under the MIT License. See [LICENSE](LICENSE).
