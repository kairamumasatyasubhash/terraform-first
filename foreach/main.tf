provider "google" {
    project = "subash-469507"
    region = "us-central1"
  
}





resource "google_compute_instance" "vm" {
  for_each     = var.vm_config
  name         = each.value.name
  zone         = each.value.zone
  machine_type = each.value.machine_type
  boot_disk {
    initialize_params {
      image = "debian-12"
    }
  }
  network_interface {
    network = "default"
    access_config {

    }
  }

}