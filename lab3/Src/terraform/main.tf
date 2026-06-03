resource "yandex_compute_instance" "minio_vm" {
  name = "minio-vm"
  zone = var.zone
  platform_id = "standard-v3"

  resources { 
    cores = 2
    memory = 2 
  }

  boot_disk {
    initialize_params { 
      image_id = var.image_id
      size = 20 
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.minio_subnet.id
    nat = true
    security_group_ids = [yandex_vpc_security_group.minio_sg.id]
  }

  labels = {
    app = "minio"
  }

  metadata = {
    ssh-keys = "ubuntu:${file("~/.ssh/id_lab_new.pub")}"
  }
}

