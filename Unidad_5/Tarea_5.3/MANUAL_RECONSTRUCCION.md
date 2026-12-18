# Manual de Reconstrucción Automatizada — Proyecto Integrador (Tarea 5.3)

**Estudiante:** Angel Fabian Zurita Garcia (`i21050357`) — TecNM Campus Monclova

## 1. Requisitos del Anfitrión
- Linux x86_64 con aceleración KVM (`/dev/kvm`), `qemu-system-x86_64`, `qemu-img`, `docker` y `python3`.

## 2. Replicación Paso a Paso (Infraestructura como Código)
1. **Crear discos finos (`qcow2`) y VM Ubuntu 24.04 LTS:**
   ```bash
   qemu-img create -f qcow2 -F qcow2 -b ubuntu-24.04-base.img os.qcow2 20G
   qemu-img create -f qcow2 disk-quota.qcow2 2G
   qemu-img create -f qcow2 disk-backup.qcow2 2G
   qemu-img create -f qcow2 disk-raid1.qcow2 1G
   qemu-img create -f qcow2 disk-raid2.qcow2 1G
   qemu-img create -f qcow2 disk-raid-spare.qcow2 1G
   ```
2. **Desplegar servicios de Unidad 3 (Usuarios, ACLs/Cuotas/Respaldos, RAID 1/NAS/CUPS):**
   ```bash
   sudo ~/Unidad_3/Tarea_3.1/alta_usuarios.sh usuarios.csv
   sudo ~/Unidad_3/Tarea_3.1/aplicar_politicas.sh
   sudo ~/Unidad_3/Tarea_3.2/configurar_acls_cuotas.sh
   sudo ~/Unidad_3/Tarea_3.3/configurar_raid_nas.sh
   sudo ~/Unidad_3/Tarea_3.3/configurar_cups.sh
   ```
3. **Desplegar servicios de Unidad 4 (DHCP/DNS, Web HTTPS/PHP/MariaDB/SFTP, Postfix/Dovecot):**
   ```bash
   sudo ~/Unidad_4/Tarea_4.1/desplegar_4_1.sh
   sudo ~/Unidad_4/Tarea_4.2/desplegar_4_2.sh
   sudo ~/Unidad_4/Tarea_4.3/desplegar_4_3.sh
   ```
4. **Respaldo de estado en caliente (Snapshot) y recuperación ante fallo:**
   ```bash
   ./snapshot_restore.sh save pre_fallo_u5
   ./snapshot_restore.sh list
   # En caso de fallo crítico de configuración:
   ./snapshot_restore.sh load pre_fallo_u5
   ```
