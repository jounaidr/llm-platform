output "vm_ip" {
  description = "IP address of the LLM server"
  value       = openstack_compute_instance_v2.llm_server.network[0].fixed_ip_v4
}

output "ssh_command" {
  description = "SSH command to connect to the VM"
  value       = "ssh ubuntu@${openstack_compute_instance_v2.llm_server.network[0].fixed_ip_v4}"
}