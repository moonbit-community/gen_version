///|
async test "generate_version reads the specified input and truncates the output" {
  let dir = @fs.tmpdir(prefix="gen_version_test")
  defer @fs.remove(dir, recursive=true)
  let input = "\{dir}/custom.mod"
  let output = "\{dir}/version.mbt"
  @fs.write_text(input, "version = \"1.2.3\"")
  let expected = "const MODULE_VERSION = \"1.2.3\"\n"
  generate_version(input, output)
  assert_eq(@fs.read_text(output), expected)
  @fs.write_text(output, expected + "stale trailing content")
  generate_version(input, output)
  assert_eq(@fs.read_text(output), expected)
}
