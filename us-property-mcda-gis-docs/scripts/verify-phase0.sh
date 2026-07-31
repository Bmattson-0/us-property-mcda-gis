#!/usr/bin/env bash
set -u

PASS=0
FAIL=0

check() {
    local name="$1"
    shift
    if "$@" >/dev/null 2>&1; then
        printf '[PASS] %s\n' "$name"
        PASS=$((PASS + 1))
    else
        printf '[FAIL] %s\n' "$name"
        FAIL=$((FAIL + 1))
    fi
}

check "Ubuntu OS detected" grep -q '^ID=ubuntu' /etc/os-release
check "Expected hostname" test "$(hostnamectl --static)" = "property-gis"
check "SSH service active" systemctl is-active --quiet ssh
check "Default route exists" sh -c "ip route | grep -q '^default '"
check "At least one non-loopback IPv4 address" sh -c "ip -4 -br address | grep -v '^lo' | grep -q 'UP'"
check "Root filesystem mounted read-write" sh -c "findmnt -no OPTIONS / | grep -q 'rw'"

printf '\nPassed: %d\nFailed: %d\n' "$PASS" "$FAIL"

if [ "$FAIL" -ne 0 ]; then
    exit 1
fi
