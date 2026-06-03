#!/bin/bash

YC_OUT=$(yc compute instance get minio-vm --format json 2>/dev/null)

MINIO_IP=$(echo "$YC_OUT" | jq -r '.network_interfaces[0].primary_v4_address.one_to_one_nat.address' 2>/dev/null)

if [ -z "$MINIO_IP" ] || [ "$MINIO_IP" == "null" ]; then
    echo '{"_meta": {"hostvars": {}}}'
    exit 0
fi

cat <<EOF
{
    "minio": {
        "hosts": ["$MINIO_IP"]
    },
    "_meta": {
        "hostvars": {
            "$MINIO_IP": {
                "ansible_user": "ubuntu"
            }
        }
    }
}
EOF