# Interface translations

ADD Texture uses the `craft-i18n` runtime from craft-libs and optional catalogs from craft-i18n
(upstream: [storytold/craft-i18n](https://github.com/storytold/craft-i18n); this fork builds from
[DanielPierre2023/craft-i18n](https://github.com/DanielPierre2023/craft-i18n), which carries the
`add-texture.tsv` catalogs and the Romanian one).

Set `CRAFT_I18N_DIR` to the absolute path of a craft-i18n checkout before building.
The build embeds `locales/<locale>/common.tsv` and `add-texture.tsv`. Without catalog input,
the application uses English. `CRAFT_I18N_REQUIRED=1` makes missing/invalid input a build error.
The same catalogs are embedded for native and WebAssembly builds; no runtime files are needed.

Feature changes add English strings through `tr`, `n_` or `trf`. Translations belong in
craft-i18n PRs. A missing translation displays English and does not block a feature or release.
Run `cargo test -p add-texture-ui-egui translation_coverage_report -- --nocapture` with
catalog input to inspect untranslated and unused/shared keys. Shared catalogs contain other
apps' strings, so unused shared keys are informational, not candidates for automatic deletion.

Upstream's initial migration is tracked in storytold/texturecraft#419.
Saved `pt-BR` and `zh-Hans` preferences retain their original spelling and meaning.

A language in `LANGUAGES` (`crates/ui-egui/src/i18n.rs`) is offered only when its catalog is
embedded. Romanian (`ro`) is this fork's addition: `locales/ro/add-texture.tsv` covers every
interface string of ADD Texture 0.6.1; when upstream adds English strings, add their Romanian rows
there (the coverage report lists them) and move the pin.

## CI and release catalog revision

`craft-i18n.rev` pins the catalog commit. `.github/workflows/build.yml` reads this file, checks
out DanielPierre2023/craft-i18n at that commit and sets `CRAFT_I18N_DIR` together with
`CRAFT_I18N_REQUIRED=1` for the quality gate and the Windows build.

The catalog commit must be pushed to DanielPierre2023/craft-i18n before the change that pins it
is merged.
