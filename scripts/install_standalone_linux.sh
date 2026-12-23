#!/bin/bash
# ==============================================================================
#  卓盾 WAF (StandaloneWAF) 旗舰版 — 无宝塔 Linux 独立高性能 WAF 网关一键部署脚本
#  官方网站与授权中心: https://auth.srzxkj.com
#  完整 18 章使用手册: https://auth.srzxkj.com/docs/index.html
# ==============================================================================
set -e
umask 022

GREEN="\033[32m"
CYAN="\033[36m"
RED="\033[31m"
RESET="\033[0m"

echo -e "${CYAN}=================================================================${RESET}"
echo -e "${GREEN}  🛡️ 正在部署：卓盾 WAF 旗舰版 (无宝塔 Linux 独立网关版)${RESET}"
echo -e "${CYAN}=================================================================${RESET}"

if [ "$(id -u)" != "0" ]; then
    echo -e "${RED}[错误] 请使用 root 权限执行本脚本！${RESET}"
    exit 1
fi

TMP_PKG="/tmp/StandaloneWAF_Linux_v3.0.tar.gz"
DL_URL="https://auth.srzxkj.com/downloads/StandaloneWAF_Linux_v3.0.tar.gz?origin=1"

echo -e "${CYAN}[1/3] 正在下载 卓盾 WAF Linux 独立版安装包...${RESET}"
curl -fL --connect-timeout 15 --retry 2 "$DL_URL" -o "$TMP_PKG"

echo -e "${CYAN}[2/3] 正在解压至 /opt/ ...${RESET}"
mkdir -p /opt
tar -xzf "$TMP_PKG" -C /opt/
rm -f "$TMP_PKG"

echo -e "${CYAN}[3/3] 正在自动配置 OpenResty 高性能网关与守护服务...${RESET}"
cd /opt/standalone_waf
bash install_linux.sh --with-openresty

echo ""
echo -e "${GREEN}  📘 完整 18 章使用手册：https://auth.srzxkj.com/docs/index.html${RESET}"
echo -e "${GREEN}  🎁 商业授权与免费试用：https://auth.srzxkj.com${RESET}"
