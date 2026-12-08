# godot-game

Minimal Godot 4.3 Mobile starter project (`TapGame`) with a working `Control` UI scene and a pre-configured `arm64-v8a` Android APK export preset—zero external plugins or custom Gradle builds required.

[![Godot 4.3](https://img.shields.io/badge/Godot-4.3-478CBF?logo=godotengine&logoColor=white)](https://godotengine.org/)
[![Android arm64-v8a](https://img.shields.io/badge/Platform-Android%20arm64--v8a-3DDC84?logo=android&logoColor=white)](export_presets.cfg)
[![Latest Release](https://img.shields.io/github/v/release/Osaka-Research/godot-game)](https://github.com/Osaka-Research/godot-game/releases)
[![GitHub Stars](https://img.shields.io/github/stars/Osaka-Research/godot-game?style=social)](https://github.com/Osaka-Research/godot-game/stargazers)

[Quick Start](#quick-start) · [Why This Exists](#why-this-exists) · [Features](#features) · [How It Works](#how-it-works) · [Configuration](#configuration)

```mermaid
flowchart LR
    A[project.godot<br/>Godot 4.3 Mobile] --> B[Main.tscn<br/>Control + Score + TapButton]
    B --> C[Main.gd<br/>pressed signal -> score += 1]
    A --> D[export_presets.cfg<br/>Android arm64-v8a]
    D --> E[TapGame.apk]
```

---

## Why This Exists

Starting a Godot mobile prototype usually means repeating the same setup before testing a single screen on a device: switching to the Mobile renderer, anchoring responsive UI controls, configuring Android `arm64-v8a` export options, and keeping `.apk` and `.keystore` files out of Git. `godot-game` gives you a minimal, runnable baseline so you can clone, test, and build `TapGame.apk` right away.

| Aspect | Blank Godot Project | `godot-game` |
| --- | --- | --- |
| Renderer Configuration | Default Forward+ | Pre-set to `mobile` (`project.godot`) |
| Initial Runnable Scene | Empty scene tree | Full-rect `Control` UI (`Main.tscn` + `Main.gd`) |
| Android Export Preset | Manual setup required | `Android` preset targeting `arm64-v8a` (`TapGame.apk`) |
| Custom Gradle / Third-Party SDKs | Manual if enabled | None (`use_gradle_build=false`) |
| Build & Keystore `.gitignore` | Manual setup | Ignores `*.apk`, `*.aab`, `*.keystore`, `*.jks`, `build/` |

---

## Features

- **Runnable Tap-Counter Baseline**: Launches directly into `res://Main.tscn`, connecting `TapButton.pressed` in `Main.gd` to increment `score` and update the `Score` label (`"Score: %d"`).
- **Godot 4.3 Mobile Renderer**: Configured with `config/features=PackedStringArray("4.3", "Mobile")` and `renderer/rendering_method="mobile"` for mobile GPU targets.
- **Pre-Wired Android `arm64-v8a` Export**: `export_presets.cfg` configures immersive fullscreen mode (`screen/immersive_mode=true`), `package/unique_name="com.example.tapgame"`, signed debug output, and standard template packaging (`gradle_build/use_gradle_build=false`).
- **Responsive Anchor Layout**: Uses Godot `Control` anchors (`anchors_preset=15` root, `anchors_preset=5` centered label, `anchors_preset=8` centered button) so the UI scales across small, normal, large, and xlarge screens.
- **Secret-Safe `.gitignore`**: Excludes generated `*.apk`, `*.aab`, `*.keystore`, `*.jks`, `build/`, `dist/`, `.gradle/`, and `export_web/` directories from version control.

---

## Quick Start

### 1. Clone the repository

```bash
git clone https://github.com/Osaka-Research/godot-game.git
cd godot-game
```

### 2. Run or open in Godot

Launch the project directly or open it in the Godot 4.3+ editor (also works with Godot on Termux):

```bash
# Run the game scene immediately
godot --path .

# Or open in the Godot editor
godot --path . --editor
```

Click **TAP!** to verify the counter increments from `Score: 0` to `Score: 1`.

### 3. Export `TapGame.apk`

Before exporting on a new machine, check `keystore/debug` in `export_presets.cfg` (currently `/data/data/com.termux/files/home/.config-godot-home/debug.keystore`) and point it to your local `debug.keystore` via **Project → Export → Android**. Then export from the editor or CLI:

```bash
godot --headless --path . --export-debug "Android" TapGame.apk
```

Expected output: a signed `TapGame.apk` in the project root (ignored by `.gitignore`).

---

## How It Works

1. `project.godot` sets `config/name="TapGame"`, loads `res://Main.tscn` as `run/main_scene`, and enables the `mobile` renderer.
2. `Main.tscn` defines a full-screen `Control` root (`Main`) with two child nodes: `Score` (`Label`, font size `48`) and `TapButton` (`Button`, font size `36`, text `"TAP!"`).
3. `Main.gd` attaches to `Main`, connects `$TapButton.pressed` in `_ready()`, and increments `score` inside `_on_tap()`.
4. `export_presets.cfg` defines `[preset.0]` (`name="Android"`) to package all resources into `TapGame.apk` for `arm64-v8a`.

### Key Files

| File | Purpose |
| --- | --- |
| [`project.godot`](project.godot) | Engine version (`config_version=5`), app name (`TapGame`), main scene, and Mobile renderer settings |
| [`Main.tscn`](Main.tscn) | Root `Control` scene containing the `Score` label and `TapButton` |
| [`Main.gd`](Main.gd) | GDScript handler connecting button press events to score state updates |
| [`export_presets.cfg`](export_presets.cfg) | Android `arm64-v8a` export preset, package metadata, immersive mode, and keystore paths |
| [`.gitignore`](.gitignore) | Ignores `.apk`/`.aab` binaries, keystores, and Gradle/build output directories |

---

## Configuration

Key settings defined in [`project.godot`](project.godot) and [`export_presets.cfg`](export_presets.cfg):

| Setting | Default Value | Description |
| --- | --- | --- |
| `application/config/name` | `"TapGame"` | Project and launcher display name |
| `application/run/main_scene` | `"res://Main.tscn"` | Entry scene loaded on startup |
| `rendering/renderer/rendering_method` | `"mobile"` | Godot Mobile rendering backend |
| `export_path` | `"TapGame.apk"` | Output path for the Android export preset |
| `architectures/arm64-v8a` | `true` | Target CPU architecture (64-bit ARM; `armeabi-v7a`, `x86`, `x86_64` disabled) |
| `gradle_build/use_gradle_build` | `false` | Uses Godot's standard Android export template instead of a Gradle build |
| `package/unique_name` | `"com.example.tapgame"` | Android application ID (`applicationId`) — change before publishing |
| `version/code` / `version/name` | `1` / `"1.0"` | Android `versionCode` and `versionName` |
| `screen/immersive_mode` | `true` | Hides Android system navigation/status bars during gameplay |
| `keystore/debug` | `/data/data/com.termux/files/home/.config-godot-home/debug.keystore` | Path to local debug keystore (`androiddebugkey` / `android`); update for your environment |
| `keystore/release` | `""` | Release keystore path (empty by default; required for store distribution) |

---

## Next Steps for Your Game

- Change `package/unique_name` in `export_presets.cfg` from `com.example.tapgame` to your reverse-domain identifier.
- Replace the default debug keystore path with your machine's keystore and configure `keystore/release` for production builds.
- Add a `LICENSE` file matching your intended distribution terms.

---

If this template saved you setup time, consider starring the repo so other Godot developers can find it.
