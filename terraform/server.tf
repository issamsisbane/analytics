# Génération de la clé SSH
resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# Export de la clé privée dans un fichier local
resource "local_file" "private_key" {
  content              = tls_private_key.ssh_key.private_key_pem
  filename             = "${path.module}/id_rsa"
  file_permission      = "0600"
  directory_permission = "0700"
}

# Enregistrement de la clé publique dans AWS
resource "hcloud_ssh_key" "umami_ssh_key" {
  name   = "terraform-deployer"
  public_key = tls_private_key.ssh_key.public_key_openssh
}


resource "hcloud_server" "umami_server" {
  name              = "umami-server"
  image             = "ubuntu-24.04"
  server_type       = "cx22"
  location          = "nbg1"
  ssh_keys          = [hcloud_ssh_key.umami_ssh_key.id]
  firewall_ids      = [hcloud_firewall.umami_firewall.id]

  network {
    network_id = hcloud_network.network.id
    ip         = "10.0.1.5"
  }

  public_net {
    ipv4_enabled = true
    ipv6_enabled = false
  }

  labels = {
    "app" = "umami"
  }
}

