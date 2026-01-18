#!/bin/bash

while read -r ip hostname rest; do
    [[ "$ip" =~ ^#.*$ ]] || [[ -z "$ip" ]] && continue
    [[ "$ip" =~ ^[0-9.]+$ ]] && [[ -n "$hostname" ]] || continue
    real_ip=$(dig +short "$hostname" @8.8.8.8 | grep -E '^[0-9.]+$' | head -1)
    if [[ -n "$real_ip" ]] && [[ "$ip" != "$real_ip" ]]; then
        echo "Bogus IP for $hostname in /etc/hosts !"
    fi
done < /etc/hosts
