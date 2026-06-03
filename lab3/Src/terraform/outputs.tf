output "minio_public_key"{
    value = yandex_compute_instance.minio_vm.network_interface[0].nat_ip_address
}