#!/bin/bash

# Network Status Monitor for Waybar (ULTIMATE EDITION)
# Shows: WARP status, CF/EU/router ping, IPv4/v6, packet loss, DNS, bandwidth with sparkline

# === WARP Status Check ===
cf_test=$(ping -c 1 -W 1 1.1.1.1 2>/dev/null | grep -oP 'time=\K[0-9.]+' | head -1)
if [ -n "$cf_test" ] && [ "$(printf "%.0f" "$cf_test")" -lt 20 ]; then
    warp_status="WARP"
    warp_class="warp-active"
else
    warp_status="DIRECT"
    warp_class="warp-inactive"
fi

# === IPv4/v6 Detection ===
has_v4=$(ip -4 addr show enp9s0 2>/dev/null | grep -q "inet " && echo "1" || echo "0")
has_v6=$(ip -6 addr show enp9s0 2>/dev/null | grep -q "inet6" && echo "1" || echo "0")
if [ "$has_v4" = "1" ] && [ "$has_v6" = "1" ]; then
    ip_stack="4+6"
elif [ "$has_v6" = "1" ]; then
    ip_stack="v6"
else
    ip_stack="v4"
fi

# === Cloudflare Ping (US) with Packet Loss ===
cf_result=$(ping -c 3 -W 1 1.1.1.1 2>/dev/null)
cf_ping=$(echo "$cf_result" | grep -oP 'time=\K[0-9.]+' | head -1)
cf_loss=$(echo "$cf_result" | grep -oP '\d+(?=% packet loss)')
if [ -n "$cf_ping" ]; then
    cf_ping_int=$(printf "%.0f" "$cf_ping")
    cf_display="CF:${cf_ping_int}ms"
else
    cf_display="CF:--"
    cf_ping="N/A"
    cf_loss="100"
fi

# === EU Ping (Pornhub CDN - Real EU latency) ===
eu_ping=$(ping -c 1 -W 1 pornhub.com 2>/dev/null | grep -oP 'time=\K[0-9.]+' | head -1)
if [ -n "$eu_ping" ]; then
    eu_ping_int=$(printf "%.0f" "$eu_ping")
    eu_display="EU:${eu_ping_int}ms"
else
    eu_display="EU:--"
    eu_ping="N/A"
fi

# === Gateway Ping ===
router_ping=$(ping -c 1 -W 1 192.168.101.1 2>/dev/null | grep -oP 'time=\K[0-9.]+' | head -1)
if [ -n "$router_ping" ]; then
    router_ping_int=$(printf "%.0f" "$router_ping")
    router_display="GW:${router_ping_int}ms"
else
    router_display="GW:--"
    router_ping="N/A"
fi

# === DNS Response Time ===
dns_start=$(date +%s%N)
nslookup google.com 1.1.1.1 &>/dev/null
dns_end=$(date +%s%N)
dns_time=$(( (dns_end - dns_start) / 1000000 ))
dns_display="DNS:${dns_time}ms"

# === Work VPN Status ===
if ping -c 1 -W 1 192.168.199.1 &>/dev/null; then
    vpn_status="WORK"
else
    vpn_status=""
fi

# === Bandwidth Calculation with Sparkline ===
rx_bytes=$(cat /sys/class/net/enp9s0/statistics/rx_bytes 2>/dev/null || echo 0)
tx_bytes=$(cat /sys/class/net/enp9s0/statistics/tx_bytes 2>/dev/null || echo 0)

tmp_file="/tmp/waybar-net-stats"
sparkline=""
if [ -f "$tmp_file" ]; then
    read old_rx old_tx old_time spark_data < "$tmp_file"
    current_time=$(date +%s)
    time_diff=$((current_time - old_time))

    if [ "$time_diff" -gt 0 ]; then
        rx_rate=$(( (rx_bytes - old_rx) / time_diff / 1024 ))
        tx_rate=$(( (tx_bytes - old_tx) / time_diff / 1024 ))

        # Convert to Mbps if > 1024 KB/s
        if [ "$rx_rate" -gt 1024 ]; then
            rx_display="$((rx_rate / 1024))M"
        else
            rx_display="${rx_rate}K"
        fi

        if [ "$tx_rate" -gt 1024 ]; then
            tx_display="$((tx_rate / 1024))M"
        else
            tx_display="${tx_rate}K"
        fi

        bandwidth="↓${rx_display} ↑${tx_display}"

        # Simple sparkline (last 8 values)
        spark_data="${spark_data} ${rx_rate}"
        spark_array=($spark_data)
        if [ ${#spark_array[@]} -gt 8 ]; then
            spark_data="${spark_array[@]: -8}"
        fi

        # Generate bar chart sparkline
        sparkline=" "
        for val in $spark_data; do
            if [ "$val" -lt 100 ]; then
                sparkline+="▁"
            elif [ "$val" -lt 500 ]; then
                sparkline+="▃"
            elif [ "$val" -lt 2000 ]; then
                sparkline+="▅"
            else
                sparkline+="▇"
            fi
        done
    else
        bandwidth="↓0K ↑0K"
        spark_data="${spark_data:-0}"
    fi
else
    bandwidth="↓0K ↑0K"
    spark_data="0"
fi
echo "$rx_bytes $tx_bytes $(date +%s) $spark_data" > "$tmp_file"

# === Build Compact Display ===
# Format: CF:7ms EU:25ms | GW:2ms DNS:15ms | ↓125K ↑45K ▁▃▅▇▅▃▁▁
ping_parts="${cf_display} ${eu_display}"
local_parts="${router_display} ${dns_display}"

# Add work VPN indicator as a dot/icon instead
work_indicator=""
if [ -n "$vpn_status" ]; then
    work_indicator=" •"
fi

text="${ping_parts} │ ${local_parts} │ ${bandwidth}${sparkline}${work_indicator}"

# === Enhanced Tooltip ===
tooltip="╔══ Network Status ══╗\n"
tooltip+="WARP: ${warp_status}\n"
tooltip+="IP Stack: ${ip_stack}\n"
tooltip+="─────────────────────\n"
tooltip+="Cloudflare US: ${cf_ping}ms (${cf_loss}% loss)\n"
tooltip+="Cloudflare EU: ${eu_ping}ms\n"
tooltip+="Router: ${router_ping}ms\n"
tooltip+="DNS Lookup: ${dns_time}ms\n"
tooltip+="─────────────────────\n"
tooltip+="Download: ${rx_display:-0K}/s\n"
tooltip+="Upload: ${tx_display:-0K}/s\n"
if [ -n "$vpn_status" ]; then
    tooltip+="─────────────────────\n"
    tooltip+="Work VPN: Connected"
fi

# Output JSON for waybar
echo "{\"text\":\"${text}\", \"tooltip\":\"${tooltip}\", \"class\":\"${warp_class}\"}"
