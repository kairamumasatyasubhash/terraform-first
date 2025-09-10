provider "google" {
    project = "subash-469507"
    region = "us-central1"
  
}

provider "google" {
    project = "peak-key-463905-i9"
    alias = "lokesh-project"
    region = "us-central1"
    credentials = file("lokicreds.json")
  
}

resource "google_compute_instance" "vm1" {
    name = "subhash-vm"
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



resource "google_compute_instance" "vm" {
    name = "lokesh-vm"
    zone = "us-west4-b"
    machine_type = "e2-micro"
    boot_disk {
      initialize_params {
        image = "centos-stream-9"
      }
    }
    network_interface {
      network = "default"
      access_config {
        
      }
    }
    provider = google.lokesh-project
  
}