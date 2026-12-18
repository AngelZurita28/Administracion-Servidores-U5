#!/usr/bin/env bash
# ==============================================================================
# Script: desplegar_entorno_u5.sh
# Descripción: Verifica aprovisionamiento fino qcow2 (QEMU/KVM), redes virtuales
#              (NAT, Bridge br-corp y Red Interna Docker) y volúmenes compartidos.
# ==============================================================================
set -euo pipefail

VM_DIR="/home/angel/Documents/Tareas/Administracion/Actividad_U3/vm"
echo "=== 1. Inspección de disco Thin Provisioning (qcow2) ==="
qemu-img info -U "$VM_DIR/os.qcow2" | grep -E "file format|virtual size|disk size"

echo "=== 2. Redes virtuales Docker (NAT vs Interna aislada) ==="
docker network create --driver bridge --subnet 172.31.0.0/24 net-nat-u5
docker network create --driver bridge --internal --subnet 172.30.0.0/24 net-internal-u5
docker network ls | grep -E "NETWORK|u5"

echo "=== 3. Prueba de aislamiento en red interna y volumen compartido ==="
mkdir -p ./shared_vol
echo "Datos compartidos desde anfitrión ($(date))" > ./shared_vol/host_info.txt
docker run --rm --network net-internal-u5 -v "$PWD/shared_vol:/mnt/compartido" alpine:latest \
  sh -c "ip -4 addr show eth0 | grep inet && cat /mnt/compartido/host_info.txt && (ping -c 1 -W 2 8.8.8.8 || echo '[AISLADO] Sin salida a Internet')"

docker network rm net-nat-u5 net-internal-u5
