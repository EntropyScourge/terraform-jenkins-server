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

resource "google_compute_network" "jenkins_vpc_network" {
  name = "terraform-network"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "jenkins-host-subnet"
  ip_cidr_range = "10.2.0.0/16"
  region        = var.region
  network       = google_compute_network.jenkins_vpc_network.id 
}

resource "google_compute_instance" "jenkins_host" {
  name         = "jenkins-host"
  machine_type = "e2-micro"
  tags         = ["jenkins", "host", "ssh"]

  metadata = {
  ssh-keys = "terraform:${tls_private_key.host_ssh.public_key_openssh}"
  }

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    # network = google_compute_network.jenkins_vpc_network.name
    # subnetwork = google_compute_subnetwork.subnet.name
    network = "default"
    access_config {
      
    }
  }

  metadata_startup_script = file("host_startup.sh")
}

resource "google_compute_instance" "jenkins_agent" {
  name         = "jenkins-agent"
  machine_type = "e2-micro"
  tags         = ["jenkins", "agent", "ssh"]

  metadata = {
  ssh-keys = "terraform:${tls_private_key.agent_ssh.public_key_openssh}"
  }

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    # network = google_compute_network.jenkins_vpc_network.name
    # subnetwork = google_compute_subnetwork.subnet.name
    network = "default"
    access_config {
      
    }
  }

  metadata_startup_script = file("agent_startup.sh")
}

resource "tls_private_key" "host_ssh" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "tls_private_key" "agent_ssh" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "local_file" "host_private_key" {
  content  = tls_private_key.host_ssh.private_key_pem
  filename = "host-ssh-key.pem"
  file_permission = "0600"
}

resource "local_file" "agent_private_key" {
  content  = tls_private_key.agent_ssh.private_key_pem
  filename = "agent-ssh-key.pem"
  file_permission = "0600"
}

resource "google_compute_firewall" "ssh" {
  name    = "allow-ssh"
  network = google_compute_network.jenkins_vpc_network.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["ssh-access"]
}