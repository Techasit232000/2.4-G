#!/bin/bash
# ============================================================
# 2.4G Wi-Fi Fast Upgrade Script (One-Step Installer)
# GitHub Ready Version — by Techasit Luantorn
# ============================================================
# This script optimizes 2.4GHz Wi-Fi performance on Linux-based
# routers (e.g., OpenWrt, Debian, Ubuntu, RPi OS).
# ============================================================

echo "🚀 Starting 2.4G Wi-Fi Fast Upgrade..."

# --- STEP 1: Install required tools ---
sudo apt update -y
sudo apt install -y wireless-tools iw hostapd ethtool net-tools

# --- STEP 2: Optimize network interface ---
IFACE="wlan0"
sudo ifconfig $IFACE down
sudo iwconfig $IFACE mode Master
sudo iwconfig $IFACE txpower 30
sudo ifconfig $IFACE up
sudo ethtool -s $IFACE speed 100 duplex full autoneg on

# --- STEP 3: Configure hostapd for high performance ---
sudo tee /etc/hostapd/hostapd.conf > /dev/null <<EOF
interface=wlan0
driver=nl80211
ssid=FAST_2G_WIFI
hw_mode=g
channel=6
ieee80211n=1
wmm_enabled=1
ht_capab=[HT40+][SHORT-GI-20][SHORT-GI-40]
wpa=2
wpa_passphrase=superfastwifi
wpa_key_mgmt=WPA-PSK
rsn_pairwise=CCMP
EOF

# --- STEP 4: Apply system optimizations ---
sudo sysctl -w net.core.netdev_max_backlog=5000
sudo sysctl -w net.ipv4.tcp_congestion_control=bbr
sudo sysctl -w net.ipv4.tcp_window_scaling=1
sudo sysctl -w net.ipv4.tcp_rmem='4096 87380 6291456'
sudo sysctl -w net.ipv4.tcp_wmem='4096 65536 6291456'

# --- STEP 5: Enable hostapd service ---
sudo systemctl unmask hostapd
sudo systemctl enable hostapd
sudo systemctl restart hostapd

# --- STEP 6: Summary ---
echo "✅ 2.4G Wi-Fi upgraded successfully!"
echo "SSID: FAST_2G_WIFI"
echo "Password: superfastwifi"
echo "Enjoy your enhanced wireless performance ⚡"
