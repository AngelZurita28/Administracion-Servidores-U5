#!/usr/bin/env bash
# ==============================================================================
# Script: snapshot_restore.sh
# Descripción: Gestiona snapshots en caliente de la VM QEMU/KVM vía monitor.sock
# Uso: ./snapshot_restore.sh save <nombre> | list | load <nombre>
# ==============================================================================
set -euo pipefail
SOCK="/home/angel/Documents/Tareas/Administracion/Actividad_U3/vm/monitor.sock"
ACCION="${1:-list}"
TAG="${2:-pre_fallo_u5}"

send_mon() {
  python3 - "$SOCK" "$1" <<'PY'
import socket, sys, time
s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
s.connect(sys.argv[1])
s.settimeout(2.0)
try: s.recv(4096)
except: pass
s.sendall((sys.argv[2] + "\n").encode())
time.sleep(4.0)
out = b""
while True:
    try:
        c = s.recv(4096)
        if not c: break
        out += c
    except: break
s.close()
print(out.decode(errors="replace"))
PY
}

case "$ACCION" in
  save) send_mon "savevm $TAG" ;;
  load) send_mon "loadvm $TAG" ;;
  list) send_mon "info snapshots" ;;
  *) echo "Uso: $0 save|load|list [nombre_snapshot]" >&2; exit 1 ;;
esac
