terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.8.0"
    }
  }
}

provider "google" {
  project = var.project
  region  = var.region
  zone    = var.zone
}

# resource "google_project" "terraform-jenkins-server" {
#   name       = "Terraform Jenkins Server"
#   project_id = "terraform-jenkins-server"
# }

resource "google_compute_network" "vpc_network" {
  name = "terraform-network"
}

resource "google_compute_instance" "jenkins_host" {
  name         = "jenkins-host"
  machine_type = "e2-micro"
  tags         = ["jenkins", "host"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = google_compute_network.vpc_network.name
    access_config {
    }
  }
}
