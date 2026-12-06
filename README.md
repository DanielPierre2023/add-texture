<p align="center">
  <img src="assets/app-icon/hicolor/256x256/apps/com.addindividualsolutions.add-texture.png" width="128" height="128" alt="ADD Texture icon: the ADD mark with the TEXTURE label">
</p>

<h1 align="center">ADD Texture</h1>

<p align="center">
  <b>3D texture painting; an open-source, modern texture painting application, built in pure Rust.</b>
</p>

<p align="center">
  A fast, open-source 3D texture painting workflow: paint PBR materials straight onto your models in
  layers with masks, bake mesh maps, drive smart materials from them and export textures for any
  engine. It runs natively on macOS, Windows, Linux and FreeBSD, and in the browser via WebAssembly.<br>
  <i>ADD Individual Solutions Ltd's version of TextureCraft by the ArtCraft team.</i>
</p>

<p align="center">
  <img alt="Status: in active development" src="https://img.shields.io/badge/status-in%20active%20development-c2672b?style=flat-square">
  <img alt="Written in pure Rust" src="https://img.shields.io/badge/pure-Rust-b83a24?style=flat-square&logo=rust&logoColor=white">
  <img alt="Runs on macOS, Windows, Linux, FreeBSD and the web" src="https://img.shields.io/badge/runs%20on-macOS%20%C2%B7%20Windows%20%C2%B7%20Linux%20%C2%B7%20FreeBSD%20%C2%B7%20Web-555555?style=flat-square">
  <img alt="MCP server for agents" src="https://img.shields.io/badge/agents-MCP%20server-555555?style=flat-square">
  <img alt="License: MIT OR Apache-2.0" src="https://img.shields.io/badge/license-MIT%20OR%20Apache--2.0-555555?style=flat-square">
  <br>
  <a href="https://github.com/DanielPierre2023/add-texture/actions/workflows/build.yml"><img alt="Build" src="https://github.com/DanielPierre2023/add-texture/actions/workflows/build.yml/badge.svg"></a>
</p>

<p align="center">
  <a href="https://github.com/DanielPierre2023/add-texture/releases/latest"><b>Download</b></a> ·
  <a href="https://github.com/DanielPierre2023/add-texture/issues">Report a problem</a> ·
  <a href="https://github.com/DanielPierre2023/add-texture">Source</a>
</p>

> **ADD Texture is ADD Individual Solutions Ltd's modified version of
> [TextureCraft](https://github.com/storytold/texturecraft)** by the ArtCraft Team, under the same
> MIT OR Apache-2.0 licence. It renames the product to ADD Texture, uses the ADD brand mark as its
> icon, removes the ArtCraft brand and community links, adds Romanian as an interface language, and
> builds its Windows release with its own workflow. Projects are unchanged: `.tcraft` files move
> between both apps. ADD Texture is not made or endorsed by the ArtCraft Team. Details are in
> [NOTICE](NOTICE) and [`tools/add-sync/README.md`](tools/add-sync/README.md).

<br>

<p align="center">
  <img src="docs/images/texturecraft-workspace.png" alt="The ADD Texture workspace: the material library on the left; the 3D viewport and the 2D UV view of a 1970s portable TV in aged cream plastic with a hand-drawn crayon flower; and the texture set list, the layer stack with its Crayon doodle and Wear and dirt folders, and the fill layer properties on the right" width="100%">
  <br><sub><b>The workspace</b>: asset shelf, 3D viewport, 2D UV view, texture sets, layer stack and properties</sub>
</p>

<p align="center">
  <a href="#a-look-around">A look around</a> ·
  <a href="#made-in-add-texture">Made in ADD Texture</a> ·
  <a href="#why-add-texture">Why ADD Texture</a> ·
  <a href="#quick-start">Quick start</a> ·
  <a href="#status">Status</a> ·
  <a href="#downloads">Downloads</a> ·
  <a href="#license-and-credits">License</a>
</p>

## A look around

<table>
<tr>
<td width="50%" valign="top">
  <img src="docs/images/texturecraft-bake.png" alt="Bake mode on the portable TV: its seven texture sets and the mesh map bakers on the left, the common bake parameters below them, and the Bake selected textures button under the viewport" width="100%">
  <p align="center"><sub><b>Bake mesh maps</b>: ambient occlusion, curvature, thickness and more, ray traced on the GPU</sub></p>
</td>
<td width="50%" valign="top">
  <img src="docs/images/texturecraft-export.png" alt="The Export textures dialog: texture sets to export, the output directory, an output template, file type, size, padding and normal map format" width="100%">
  <p align="center"><sub><b>Export textures</b>: presets for common engines, or your own output templates with channel packing</sub></p>
</td>
</tr>
<tr>
<td width="50%" valign="top">
  <img src="docs/images/texturecraft-rendering.png" alt="Rendering mode: the portable TV path traced on the GPU at 256 samples with denoising, the curved screen catching the studio light, and the render settings in a card over the viewport" width="100%">
  <p align="center"><sub><b>Rendering mode</b> (F10): your textures path traced on the GPU, with a denoiser</sub></p>
</td>
<td width="50%" valign="top">
  <img src="docs/images/texturecraft-light.png" alt="ADD Texture in the light brightness level with the blue accent: the same panels as tiles on a light background around the dark 3D viewport" width="100%">
  <p align="center"><sub><b>Light theme</b>: four brightness levels and seven accent colours</sub></p>
</td>
</tr>
</table>

## Made in ADD Texture

Two original props, modelled procedurally by contributors, textured layer by layer with ADD Texture's
own materials, masks and mesh-map generators (no textures or models from anywhere else) and path
traced on the GPU by `add-texture-cli render`.

<table>
<tr>
<td width="50%" valign="top">
  <img src="docs/images/texturecraft-lantern.png" alt="A path-traced storm lantern on a dark stage: red enamel chipped to bare steel on the edges, rust and grime in the seams, a cream pinstripe, a tarnished brass burner and knob, rusty guard wires and a glowing flame behind the glass globe" width="100%">
  <p align="center"><sub><b>Storm lantern</b>: chipped enamel, rust, soot and a lit flame over eight texture sets</sub></p>
</td>
<td width="50%" valign="top">
  <img src="docs/images/texturecraft-camera.png" alt="A path-traced vintage rangefinder camera: black enamel worn through to brass along the edges and corners of the top plate, cognac leatherette, knurled chrome dials, a black lens barrel with an engraved distance scale and a coated front element" width="100%">
  <p align="center"><sub><b>Rangefinder camera</b>: black paint brassing, leatherette, chrome and coated glass</sub></p>
</td>
</tr>
</table>

## Why ADD Texture

- **Familiar.** The layout, tools, menus, panels and shortcuts texture artists already know: texture
  sets, a layer stack with per-channel blending, masks and generators, smart materials, the tool
  shelf, the 3D and 2D views. You already know how to use it.
- **Fast.** A tiled, copy-on-write texel engine on every CPU core and a wgpu viewport (Vulkan,
  Metal, DX12, WebGPU). Mesh maps bake on the GPU about 12× faster than on the CPU, Rendering mode
  path traces about 25× faster, and 8K texture sets stay responsive while you paint.
- **Seamless.** Brush stamps live on the 3D surface, so strokes flow across UV seams, and the
  camera's visibility keeps paint off the back of your model.
- **Robust.** No panics in shipped code, every command tested with hostile input, unlimited undo
  from copy-on-write snapshots, and lossless `.tcraft` projects.
- **Open.** glTF/GLB, FBX, COLLADA, USD, Alembic, OBJ, PLY and STL in; PNG, JPEG, TGA, TIFF, BMP,
  WEBP, EXR and HDR textures out at 8, 16 or 32 bits, with UDIM tiles; textured OBJ, GLB and USD
  mesh export. Every material, environment, brush alpha and built-in mesh is procedural.
- **Works with ADD Material.** Node-based materials from
  ADD Material, or [MaterialCraft](https://github.com/storytold/materialcraft) (`.mcmat`, sent straight to the
  shelf) paint and fill like any material, and their graph inputs stay sliders, colors and
  presets here: each change re-cooks the material at the texture set's resolution, with this
  mesh's baked maps feeding the graph.
- **Agent-native.** Every menu item and tool is a command you can drive from the CLI, a JSON
  control channel or an **MCP server**, so Claude and other agents can paint, bake and export the
  way a person does.
- **Everywhere.** One codebase for the desktop apps and the same UI in the browser.

The full list of what's in it is in [`docs/features.md`](docs/features.md).

## Quick start

```sh
git clone https://github.com/DanielPierre2023/add-texture
cd add-texture

cargo run --release -p add-texture                          # desktop app (starts with no project)
cargo run --release -p add-texture -- model.glb             # a new project from a mesh
cargo run --release -p add-texture -- --control 7878        # + JSON control channel
cargo run --release -p add-texture-cli -- mcp               # MCP server (stdio)
cargo run --release -p add-texture-cli -- new builtin:crate crate.tcraft --sample
cargo run --release -p add-texture-cli -- render crate.tcraft crate.png --samples 256   # path traced
cargo run --release -p add-texture-cli -- export crate.tcraft textures                 # headless export
cd apps/add-texture-web && trunk serve                      # web build
cargo xtask ci                                               # fmt, clippy, tests, layering, wasm (not on Windows)
```

You need Rust 1.95 or newer. The app opens with no project (**File ▸ Open sample project** loads a baked one, and **File ▸ Close** returns to the empty state).
**File ▸ New project** starts from your own mesh file and a project template. ADD Texture generates UVs if the mesh has none.

Japanese, Chinese, Korean and Arabic interface text uses the fonts of
[storytold/craft-fonts](https://github.com/storytold/craft-fonts) where it has them, an optional
build input (releases always use it): `CRAFT_FONTS_DIR="$PWD/../craft-fonts" cargo run --release -p add-texture`
(an absolute path). Without it, the desktop app uses the installed system fonts.

If the app cannot start (no usable GPU, say) or has to close, it says why in a message box and
appends the details to `errors.log` beside its settings (`%APPDATA%\ADD Texture\data` on Windows,
`~/Library/Application Support/ADD Texture` on macOS, `~/.local/share/add-texture` on Linux).
On a machine with several GPUs, `--gpu <part of the name>` or `--power-pref high` picks one.

### Use it from Claude Code and other agents

Register the MCP server with Claude Code, giving it the folders it may read and write:

```sh
claude mcp add add-texture -- /path/to/add-texture-cli mcp --read-root /work/project --write-root /work/project
```

To drive the running app instead, start it with `--control 7878` and bridge to it:

```sh
claude mcp add add-texture-app -- /path/to/add-texture-cli mcp --bridge 7878
```

The details are in [`docs/control-protocol.md`](docs/control-protocol.md).

## Status

ADD Texture is under active development. [**ROADMAP.md**](ROADMAP.md) has the parity estimate by
area, the remaining work and what's next.

**Where we are (2026-11-01):** we estimate about 93% of a texture artist's daily workflow works end
to end, weighted by how much of the day each area carries: importing meshes, texture sets and UDIM
tiles, the layer stack with masks, effects and smart materials, every painting tool, baking, the PBR
viewport and Rendering mode, export presets and templates, and the full menu set. The interface
speaks English, French, German, Spanish, Portuguese, Italian, Romanian, Japanese, Chinese, Korean and
Arabic; [localization-parity.md](docs/localization-parity.md) has the details. The scores are
self-assessed from our code against public documentation.

**What's missing:**
- hardware ray tracing in Rendering mode;
- pen tilt, and pen pressure on Linux, macOS and desktop browsers (the windowing layer doesn't
  report them yet);
- Alembic files in the older HDF5 container, and Alembic animation (the first sample is read);
- a native-speaker review of the translations;
- the first signed release on every platform.

**Where we're going:** the first release, v0.1.0, on every platform; then the remaining rendering
and file format gaps. The ranked list is in [`ROADMAP.md`](ROADMAP.md).

**Workspace:** `crates/{core, texel, geom, compose, bake, paint, formats, engine, render, automation, ui-egui}`
and `apps/{add-texture, add-texture-cli, add-texture-web}`. The egui frontend is its own crate, so
the UI can be swapped without touching the engine; [`docs/architecture.md`](docs/architecture.md)
explains how it fits together.

Agent and contributor rules (clean room, the asset policy, no panics in shipped code, quality gates)
are in [`AGENTS.md`](AGENTS.md), and [`docs/releasing.md`](docs/releasing.md) explains how releases
are built and published. Every bundled asset is listed with its licence in
[`ATTRIBUTION.md`](ATTRIBUTION.md).

## Downloads

Each new version merged to `main` is published as a [GitHub release](https://github.com/DanielPierre2023/add-texture/releases/latest) for Windows ([all releases](https://github.com/DanielPierre2023/add-texture/releases)):

| Windows | Installer | Portable |
|---|---|---|
| x64 (64-bit Intel/AMD) | `add-texture-<ver>-windows-x64.msi` | `add-texture-<ver>-windows-x64-portable.zip` |

Each release lists `SHA256SUMS.txt`, the SHA-256 checksums of both files. The files are not
code-signed yet, so Windows SmartScreen warns on first launch: choose **More info**, then **Run
anyway**. ADD Launcher and the in-app updater check every download against `SHA256SUMS.txt`.

The installer puts ADD Texture in `Program Files\ADD Texture` for everyone on the computer, adds it
to the Start menu and opens `.tcraft` projects with it. The portable zip runs from any folder.

ADD Texture's releases are built for Windows x64 only. The source still builds for macOS, Linux,
FreeBSD and the web, and the packaging scripts for those platforms work locally: see
[`docs/releasing.md`](docs/releasing.md).

## License and credits

ADD Texture is dual-licensed under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option.
Copyright (c) 2026 ArtCraft Team and the TextureCraft contributors; modifications copyright (c) 2026
ADD Individual Solutions Ltd. Required notices are in [NOTICE](NOTICE).

Bundled fonts, icons, images and other assets keep their own open licenses; each one is listed
with its author, source and license in [ATTRIBUTION.md](ATTRIBUTION.md). Release builds also embed
the fonts of [craft-fonts](https://github.com/storytold/craft-fonts/blob/main/ATTRIBUTION.md)
(Japanese, Simplified Chinese and Arabic faces; SIL Open Font License 1.1).

Every material, environment, brush alpha and mesh shown is generated procedurally by the app
itself; no third-party textures or models appear in the screenshots. The screenshots in this README
are TextureCraft's, taken before the rename.

The app icon is the ADD brand mark with the TEXTURE label; its files are in
[`assets/app-icon/`](assets/app-icon/).

ADD Texture is ADD Individual Solutions Ltd's modified version of
[TextureCraft](https://github.com/storytold/texturecraft) by the ArtCraft Team and is not made or
endorsed by them. The ArtCraft name, wordmark and logos are trademarks of the ArtCraft Team; this
fork does not use them. The ADD name and mark are ADD Individual Solutions Ltd's.
