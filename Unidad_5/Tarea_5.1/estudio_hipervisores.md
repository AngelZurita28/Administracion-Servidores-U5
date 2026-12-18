# Estudio Analítico de Arquitecturas de Virtualización e Hipervisores — Tarea 5.1

**Estudiante:** Angel Fabian Zurita Garcia (`i21050357`) — TecNM Campus Monclova

## 1. Clasificación de Arquitecturas

1. **Hipervisores Tipo 1 (Bare-Metal):** Se ejecutan directamente sobre el hardware físico sin un sistema operativo anfitrión intermedio. Ejemplos: **Proxmox VE (KVM)**, **VMware ESXi**, **Microsoft Hyper-V Server**.
2. **Hipervisores Tipo 2 (Hosted):** Se ejecutan como una aplicación sobre un sistema operativo anfitrión (Windows/Linux/macOS). Ejemplos: **Oracle VirtualBox**, **VMware Workstation/Player**, **QEMU/KVM en escritorio**.
3. **Contenedores de Sistema Operativo:** Comparten el kernel del anfitrión y aíslan procesos mediante *namespaces* y *cgroups* sin emular hardware completo. Ejemplos: **Docker**, **Podman**, **LXC**.

## 2. Tabla Comparativa Técnica

| Criterio Técnico | Hipervisor Tipo 1 (Bare-Metal) | Hipervisor Tipo 2 (Hosted) | Contenedores de SO (Docker/LXC) |
| :--- | :--- | :--- | :--- |
| **Sobrecarga de hardware (Overhead)** | Muy baja (1–5%). Acceso directo a CPU/RAM vía VT-x/AMD-V. | Moderada-alta (10–25%). Doble capa de planificador (Host OS + Guest OS). | Casi nula (<1%). Sin emulación de hardware ni kernel duplicado. |
| **Gestión de memoria** | Overcommit agresivo, *memory ballooning*, KSM/TPS (deduplicación de páginas). | Ballooning básico dependiente de la gestión de RAM del SO anfitrión. | Asignación dinámica por *cgroups* (límites soft/hard instantáneos). |
| **Almacenamiento compartido** | Nativo para clústeres: Ceph, iSCSI, Fibre Channel, NFS, vSAN, ZFS. | Discos locales (`.vdi`, `.vmdk`, `.qcow2`) y carpetas compartidas. | Volúmenes persistentes, bind mounts y drivers CSI (NFS, Ceph, EBS). |
| **Rendimiento de red** | Cercano a velocidad de cable (SR-IOV, vSwitches, VirtIO, DPDK). | Limitado por pila de red del SO anfitrión (NAT/Bridge virtual). | Nativo vía `veth`, bridges Linux, macvlan/ipvlan y overlay VXLAN. |
| **Aislamiento de seguridad** | Muy alto (kernel independiente por VM y aislamiento por hardware). | Alto (kernel independiente, aunque expuesto a vulnerabilidades del Host OS). | Medio (comparten el mismo kernel; requiere seccomp/AppArmor/SELinux). |
| **Escala organizacional ideal** | Data centers, producción crítica, alta disponibilidad y nube privada. | Desarrollo local, pruebas multi-SO, laboratorios académicos. | Microservicios, CI/CD, despliegue ágil y alta densidad en nube. |
