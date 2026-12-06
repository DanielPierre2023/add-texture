/// Only the version is needed before handing the full package to ADD Material.
#[derive(serde::Deserialize)]
pub(super) struct VersionMarker {
    pub(super) version: u32,
}
