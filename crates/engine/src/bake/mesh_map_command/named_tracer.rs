use add_texture_bake::tracing::Tracer;

pub(super) struct NamedTracer;

impl Tracer for NamedTracer {
    fn name(&self) -> String {
        "gpu".into()
    }

    fn scene<'a>(
        &'a self,
        _: &[add_texture_bake::tracing::TraceMesh<'a>],
    ) -> std::result::Result<Box<dyn add_texture_bake::tracing::RayScene + 'a>, add_texture_bake::BakeError> {
        Err(add_texture_bake::BakeError::Tracer("test tracer".into()))
    }
}
