# output "server_ip" {
#   description = "VM's Public IP"
#   value       = hcloud_primary_ip.umami_primary_ip.ip_address
# }

# output "server_private_ip" {
#   description = "VM's Private IP"
#   value       = tolist(hcloud_server.umami_server.network)[0].ip
# }

