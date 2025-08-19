output "host_ip" {
  value = google_compute_instance.jenkins_host.network_interface[0].access_config[0].nat_ip
}

output "host_ssh_command" {
  value = "ssh -i host-ssh-key.pem terraform@${google_compute_instance.jenkins_host.network_interface[0].access_config[0].nat_ip}"
}

output "agent_ip" {
  value = google_compute_instance.jenkins_agent.network_interface[0].access_config[0].nat_ip
}

output "agent_ssh_command" {
  value = "ssh -i agent-ssh-key.pem terraform@${google_compute_instance.jenkins_agent.network_interface[0].access_config[0].nat_ip}"
}

# output "ip" {
#   value = google_compute_instance.jenkins_host.network_interface.0.network_ip
# }

# output "ssh_command" {
#   value = "ssh -i terraform-ssh-key.pem terraform@${google_compute_instance.jenkins_host.network_interface[0].access_config[0].nat_ip}"
# }