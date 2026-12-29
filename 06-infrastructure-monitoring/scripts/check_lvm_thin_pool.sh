#!/bin/bash

export LC_ALL=C

pool=$(lvs --noheadings -o data_percent,metadata_percent pve/data 2>/dev/null)
reserve=$(vgs --noheadings --units b --nosuffix -o vg_free pve 2>/dev/null)

read -r data meta <<< "$pool"
read -r free <<< "$reserve"

if [[ ! $data =~ ^[0-9]+(\.[0-9]+)?$ ||
      ! $meta =~ ^[0-9]+(\.[0-9]+)?$ ||
      ! $free =~ ^[0-9]+(\.[0-9]+)?$ ]]; then
    echo '3 "LVM Thin Pool Data" - Cannot retrieve LVM metrics'
    echo '3 "LVM Thin Pool Metadata" - Cannot retrieve LVM metrics'
    echo '3 "LVM VG Reserve" - Cannot retrieve LVM metrics'
    exit 0
fi

awk -v d="$data" -v m="$meta" -v b="$free" '
BEGIN {
    f = b / 1073741824

    ds = (d >= 80 ? 2 : d >= 65 ? 1 : 0)
    ms = (m >= 85 ? 2 : m >= 70 ? 1 : 0)
    fs = (f < 3.5 ? 2 : f < 7 ? 1 : 0)

    printf "%d \"LVM Thin Pool Data\" data_usage=%.2f;65;80;0;100 Data usage: %.2f%%\n", ds,d,d
    printf "%d \"LVM Thin Pool Metadata\" metadata_usage=%.2f;70;85;0;100 Metadata usage: %.2f%%\n", ms,m,m
    printf "%d \"LVM VG Reserve\" vg_free_gib=%.2f Available reserve: %.2f GiB\n", fs,f,f
}'
