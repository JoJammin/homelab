
#!/usr/bin/env bash

# Weekly Ubuntu server maintenance
# Performs package updates and a controlled reboot.

set -Eeuo pipefail

export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
export DEBIAN_FRONTEND=noninteractive

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S %Z')] $*"
}

trap 'rc=$?; log "ERROR: Maintenance failed (exit code $rc)."; exit "$rc"' ERR

if [[ $EUID -ne 0 ]]; then
    echo "ERROR: This script must run as root."
    exit 1
fi

case "${1:-}" in
    --dry-run)
        log "Simulating available package upgrades."
        apt-get --simulate --with-new-pkgs upgrade
        log "Dry run complete. No reboot performed."
        exit 0
        ;;
    --no-reboot|"")
        ;;
    *)
        echo "Usage: $0 [--dry-run|--no-reboot]"
        exit 1
        ;;
esac

log "Starting weekly maintenance."

log "Refreshing package indexes."
apt-get update --error-on=any

log "Installing available package upgrades."
apt-get --with-new-pkgs -y \
    -o Dpkg::Options::=--force-confold upgrade

log "Package upgrades completed successfully."

if [[ "${1:-}" == "--no-reboot" ]]; then
    log "Maintenance complete. Reboot skipped."
    exit 0
fi

log "Initiating scheduled reboot."
systemctl reboot
