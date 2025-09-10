provider "google" {
    project = "subash-469507"
    region = "us-central1"
  
}





resource "google_compute_instance" "vm" {
  name         = "subhashvm"
  zone         = "us-central1-a"
  machine_type = "e2-medium"
  boot_disk {
    initialize_params {
      image = "debian-12"
    }
  }
  network_interface {
    network = "subhash1-vpc"
    access_config {

    }
  }
  depends_on = [ google_compute_network.subash4 ]

}


resource "google_compute_network" "subash4" {
  name = "subhash1-vpc"
  auto_create_subnetworks = true
}