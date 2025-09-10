provider "google" {
    project = "subash-469507"
    region = "us-central1"
  
}



resource "google_compute_instance" "vm1" {
    count = 2
    name = "subhash-vm-${count.index}"
    zone = "us-central1-a"
    machine_type = "e2-medium"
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