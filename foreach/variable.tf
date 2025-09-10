variable "vm_config" {
  type = map(object({
    name         = string
    machine_type = string
    zone         = string

  }))
  default = {
    "vm1" = {
      name         = "subhash-vm"
      zone         = "us-central1-b"
      machine_type = "e2-medium"

    }
    "vm2" = {
      name         = "lokesh-vm"
      zone         = "us-central1-a"
      machine_type = "e2-micro"

    }
  }

}