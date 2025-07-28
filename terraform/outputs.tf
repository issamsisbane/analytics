# output "server_ip" {
#   description = "IP publique de la VM"
#   value       = hcloud_primary_ip.umami_primary_ip.ip_address
# }

# output "server_private_ip" {
#   description = "IP privée de la VM"
#   value       = tolist(hcloud_server.umami_server.network)[0].ip
# }

