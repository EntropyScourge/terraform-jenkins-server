output "ip" {
  value = google_compute_instance.jenkins_host.network_interface.0.network_ip
}

output "ssh_command" {
  value = "ssh -i terraform-ssh-key.pem terraform@${google_compute_instance.jenkins_host.network_interface[0].access_config[0].nat_ip}"
}
