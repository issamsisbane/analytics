resource "hcloud_network" "network" {
  name     = "network"
  ip_range = "10.0.0.0/16"
}

resource "hcloud_network_subnet" "network_subnet" {
  type         = "cloud"
  network_id   = hcloud_network.network.id
  network_zone = "eu-central"
  ip_range     = "10.0.1.0/24"
}

# resource "hcloud_primary_ip" "umami_primary_ip" {
#   name          = "umami-primary-ip"
#   datacenter    = "nbg1"
#   type          = "ipv4"
#   assignee_type = "server"
#   auto_delete   = true
#   labels = {
#     "app" = "umami"
#   }
# }

resource "hcloud_firewall" "umami_firewall" {
  name = "umami-firewall"

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "22"
    source_ips = ["0.0.0.0/0", "::/0"]
  }

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "80"
    source_ips = ["0.0.0.0/0", "::/0"]
  }

  rule {
    direction  = "in"
    protocol   = "tcp"
    port       = "443"
    source_ips = ["0.0.0.0/0", "::/0"]
  }
}

