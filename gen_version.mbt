///|
async fn generate_version(input : String, output : String) -> Unit {
  let source = @fs.read_text(input)
  @fs.write_text(output, generate_version_source(source))
}
