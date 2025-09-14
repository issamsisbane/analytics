# Umami Analytics ansible

This folder contains the ansible playbook and role to configure the Umami webapp as a docker container.

## Ansible in a container

To avoid version mismatch python error between the controller ansible machine and the VM, I created a Dockerfile containing ansible, the specific version of python and everything needed to launch the playbook.

## Umami Docker Compose

Within the VM, a docker composer is used creating 4 containers :
- umami : the web application
- umami-db : the database of the web application
- nginx : the reverse-proxy serving our web application
- certbot : to dynamically generate the certificate for our application
