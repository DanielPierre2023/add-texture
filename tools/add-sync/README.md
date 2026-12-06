# Upstream sync

`UPSTREAM_COMMIT` is the commit of storytold/texturecraft that ADD Texture was last taken from
(TextureCraft 0.6.1). The weekly sync reads it, renames the newer upstream changes the same way
and merges them, then moves it forward.

## Renames

| Upstream | ADD Texture |
|---|---|
| TextureCraft, Texturecraft, TEXTURECRAFT (display name, any casing) | ADD Texture |
| `texturecraft` (binaries, packages, folders, kebab ids, MCP server name) | `add-texture` |
| `texturecraft_` / `_texturecraft` / `texturecraft::` (Rust crate names, snake ids) | `add_texture_` / `_add_texture` / `add_texture::` |
| `TextureCraft<Name>`, `Texturecraft<Name>` (identifiers, WiX ids) | `AddTexture<Name>` |
| `TEXTURECRAFT_` (environment variables, e.g. `TEXTURECRAFT_BUILD_CHANNEL`, `TEXTURECRAFT_CONTROL_TOKEN`) | `ADD_TEXTURE_` |
| Windows registry classes `TextureCraft.Project`, `TextureCraft.Mesh`; `TextureCraft.AppDir`, `TextureCraft.icns` | `AddTexture.Project`, `AddTexture.Mesh`; `AddTexture.AppDir`, `AddTexture.icns` (these names take no space) |
| the exported log's file name `Log_TextureCraft_…` | `Log_ADD-Texture_…` |
| `ai.storyteller.texturecraft` (bundle, app and desktop id, the macOS project UTI, the `.nightly-v1` profile) | `com.addindividualsolutions.add-texture` |
| storytold/texturecraft (any case) | DanielPierre2023/add-texture |
| storytold/craft-libs (Cargo.toml, Cargo.lock) | DanielPierre2023/craft-libs, same revision |
| `CARGO_BIN_EXE_texturecraft…` | `CARGO_BIN_EXE_add-texture…` (Cargo keeps the dash) |
| "ArtCraft Launcher" | "ADD Launcher" |
| Manufacturer / vendor / developer / package maintainer | ADD Individual Solutions Ltd |
| MaterialCraft, `materialcraft_…` identifiers (the companion app, see below) | ADD Material, `add_material_…` |

"a ADD" in English text becomes "an ADD". The WiX UpgradeCode is ADD Texture's own and must never
take upstream's value, so ADD Texture installs beside TextureCraft.

### The name has a space

Upstream's display name and binary name fold to the same word (`TextureCraft` → `texturecraft`).
"ADD Texture" and `add-texture` do not, so every place that derived one from the other by changing
case needs care after a sync:

- quote "ADD Texture" in shell scripts (`packaging/macos/nightly-lib.sh`);
- an environment-variable prefix takes the underscore (`ADD_TEXTURE_…`);
- the per-user install fences compare folder names without case, and the test that pins this
  uses the two-word name (`lookalike_names_are_not_overlaps_but_case_folding_is` in
  `apps/add-texture/src/profile_root.rs`);
- the data folder is `Documents/ADD Texture` (`crates/ui-egui/src/lib.rs`,
  `crates/automation/src/headless.rs`);
- `packaging/linux/nightly-launch.sh` is pinned by hash in
  `packaging/linux/nightly-launch-test.sh`: the pinned bytes are upstream's with the binary name,
  the profile id and "ADD Launcher" in one comment. When upstream changes the launcher, rename
  it the same way and pin the new hash (`bash packaging/nightly-checks.sh` runs the test).

## The companion app: ADD Material

TextureCraft works with MaterialCraft (Open in MaterialCraft, re-cooking `.mcmat` materials through
its command-line tool). ADD Texture names the companion **ADD Material** everywhere the user sees
it and looks for it under ADD's names first, then under upstream's
(`MATERIAL_APP`, `MATERIAL_CLI` and `locate_material_tool` in `crates/engine/src/link_cmds.rs`):

1. the environment variable `ADD_MATERIAL` / `ADD_MATERIAL_CLI`, then upstream's `MATERIALCRAFT` /
   `MATERIALCRAFT_CLI`;
2. `add-material` / `add-material-cli` next to ADD Texture's own program, then `materialcraft` /
   `materialcraft-cli` there;
3. the same names on `PATH`, ADD's first.

So an installed MaterialCraft keeps working until ADD Material exists, and nothing changes here
when it ships. Upstream's tests that set `MATERIALCRAFT_CLI` are unchanged and cover the fallback;
`the_companion_is_found_under_its_add_name_first_and_its_upstream_name_second` covers the order.
`.mcmat` files and the `craft-mcmat` crate are untouched.

ADD Material's **File ▸ Send to ADD Texture** writes the material into this app's library folder,
`Documents/ADD Texture/library`. Upstream MaterialCraft's "Send to TextureCraft" writes to
`Documents/TextureCraft/library`, which ADD Texture does not read: a material sent from an
upstream MaterialCraft appears here only when ADD Texture's data folder is pointed at
`Documents/TextureCraft` (Settings › General › Files › Data folder takes any path), or the
`.mcmat` file is copied over.

## Kept as upstream wrote them

- the project format: `.tcraft` carries no application name, and the MIME type stays
  `application/x-texturecraft` (desktop file, MIME XML, AppStream, Info.plist, WiX), so projects
  and file associations move between both apps;
- `.mcmat` and everything in craft-libs (`craft-mcmat`, `craft-update`, `craft-i18n`, the UI crates);
- upstream's fallback names for the companion: `materialcraft`, `materialcraft-cli`,
  `MATERIALCRAFT`, `MATERIALCRAFT_CLI`;
- the test and tooling switches `TC_UI_SNAPSHOTS`, `TC_UPDATE_PARITY` and the other `TC_…`
  variables;
- the ADD Launcher's on-disk layout: `xdg-data/ArtCraft/versions` in the Flatpak manifests and
  the `ArtCraft` suite folder beside `ADD` in the per-user install fences
  (`apps/add-texture/src/profile_root.rs`), which are the launcher's folder names, not this app's;
- other storytold repositories: storytold/egui and storytold/winit (URLs unchanged at upstream's
  revisions), storytold/craft-fonts in upstream's docs, craft-contrib, storytold/materialcraft, and
  links to numbered upstream issues, pull requests and commits;
- authorship: "TextureCraft contributors" in ATTRIBUTION.md, the licences and NOTICE; upstream's
  screenshots in `docs/images/` (taken of TextureCraft before the rename; their file names are
  unchanged);
- the copper accent colour of the interface (`crates/ui-egui/src/theme.rs`): it is the app's
  theme, not the ArtCraft brand.

## Not taken from upstream

- The ArtCraft brand: `docs/brand/`, the Help menu's Discord item (`ui.help.discord`, its parity
  row and catalog rows) and the Discord, getartcraft.com, SonarCloud, CodeRabbit, star-history and
  "Crafting Apps" parts of the README.
- The engraved-zebra icon: `assets/app-icon/` is the ADD mark with the TEXTURE label
  (`add-texture.svg`, `add-texture-small.svg`), rendered by `packaging/icons.sh` (resvg; the
  Nightly variants are the same artwork on a deeper tile); upstream's
  `packaging/nightly-icons.py` and `nightly-provenance.json` are gone, with the `icons_match`
  check that compared against them in `packaging/nightly-tests.py`.
- Upstream's workflows (`.github/workflows/*`), `.github/actionlint.yaml`,
  `.github/dependabot.yml`, the nightly-signing policy and Linux public key, their contract test
  (`packaging/nightly-release-tests.py`, and its line in `packaging/nightly-tests.py`),
  `docs/nightly-release-preparation.md`, `docs/nightly-signing-policy.example.json` and
  `sonar-project.properties`. CI is `.github/workflows/build.yml`.
- LICENSE-MIT, NOTICE, README.md, AGENTS.md's "This repository" section, ATTRIBUTION.md's icon
  rows, `assets/app-icon/README.md` and `LICENSE.txt`, `docs/internationalization.md`,
  `docs/release-playbook.md` and the head of `docs/releasing.md` carry ADD's own text: merge
  upstream changes into them by hand.

## ADD's own additions

- Self-update from this repository's releases, with the ADD icon, navy accent, developer and
  bundle id (`UPDATE_APP` in `crates/ui-egui/src/lib.rs`); the Windows version resource's
  CompanyName and LegalCopyright (`apps/add-texture/build.rs`, `apps/add-texture-cli/build.rs`).
- About: "ADD Individual Solutions Ltd's version of TextureCraft by the ArtCraft team." and a
  "Report a problem" link to this repository's issues (`crates/ui-egui/src/windows.rs`).
- Romanian as an interface language: the `ro` row in `LANGUAGES` (`crates/ui-egui/src/i18n.rs`)
  and `locales/ro/add-texture.tsv` in DanielPierre2023/craft-i18n, pinned by `craft-i18n.rev`.
  When upstream adds English strings, add their Romanian rows there
  (`cargo test -p add-texture-ui-egui translation_coverage_report -- --nocapture` lists the gaps)
  and move the pin. Upstream's own pin names a storytold/craft-i18n commit: never take it; the
  catalogs here are named `add-texture.tsv`.
- The Windows MSI has its own upgrade code, manufacturer and help link
  (`packaging/windows/add-texture.wxs`), and the per-user install fences also name the `ADD` suite
  folder (`apps/add-texture/src/profile_root.rs`).
- CI checks out DanielPierre2023/craft-fonts at upstream's pinned commit and
  DanielPierre2023/craft-i18n at `craft-i18n.rev`, and sets `CRAFT_FONTS_DIR`, `CRAFT_I18N_DIR`
  and `CRAFT_I18N_REQUIRED=1` (`.github/workflows/build.yml`).
