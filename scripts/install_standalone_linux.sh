#!/bin/bash
set -e
umask 022
if [ "$(id -u)" != "0" ]; then echo "[错误] 请使用 root 权限执行本脚本！"; exit 1; fi
TMP_PKG="/tmp/StandaloneWAF_Linux_v3.0.tar.gz"
curl -fL --connect-timeout 15 --retry 2 "https://auth.srzxkj.com/downloads/StandaloneWAF_Linux_v3.0.tar.gz" -o "$TMP_PKG"
mkdir -p /opt && tar -xzf "$TMP_PKG" -C /opt/ && rm -f "$TMP_PKG"
cd /opt/standalone_waf && bash install_linux.sh
