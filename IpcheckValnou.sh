#!/bin/bash

verify_host() {
    local hostname=$1
    local ip=$2
    local dns_server=$3
    real_ip=$(dig +short "$hostname" @"$dns_server" | grep -E '^[0-9.]+$' | head -1)
    if [[ -n "$real_ip" ]] && [[ "$ip" != "$real_ip" ]]; then
        echo "Bogus IP for $hostname in /etc/hosts !"
    fi
}

while read -r ip hostname rest; do
    [[ "$ip" =~ ^#.*$ ]] || [[ -z "$ip" ]] && continue
    [[ "$ip" =~ ^[0-9.]+$ ]] && [[ -n "$hostname" ]] || continue
    verify_host "$hostname" "$ip" "8.8.8.8"
done < /etc/hosts
