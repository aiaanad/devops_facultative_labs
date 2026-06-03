resource "yandex_vpc_security_group" "minio_sg" {
  name = "minio-sg"
  network_id = yandex_vpc_network.minio_net.id

  ingress { 
    protocol = "TCP"
    port = 22
    v4_cidr_blocks = ["0.0.0.0/0"] 
  }
  ingress { 
    protocol = "TCP" 
    port = 9000
    v4_cidr_blocks = ["0.0.0.0/0"] 
  }
  ingress { 
    protocol = "TCP"
    port = 9001
    v4_cidr_blocks = ["0.0.0.0/0"] 
  }
  egress  { 
    protocol = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}