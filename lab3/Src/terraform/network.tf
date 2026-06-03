resource "yandex_vpc_network" "minio_net" { name = "minio-network" }

resource "yandex_vpc_subnet" "minio_subnet" {
  name = "minio-subnet"
  network_id = yandex_vpc_network.minio_net.id
  v4_cidr_blocks = ["10.0.1.0/24"]
  zone = var.zone
}