#!/bin/bash
set -e
umask 022
GREEN="\033[32m"; CYAN="\033[36m"; YELLOW="\033[33m"; RED="\033[31m"; RESET="\033[0m"
echo -e "${CYAN}=================================================================${RESET}"
echo -e "${GREEN}  🛡️ 正在安装：无头与Web防火墙 Pro v3.2 (宝塔面板旗舰版)${RESET}"
echo -e "${CYAN}=================================================================${RESET}"
if [ "$(id -u)" != "0" ]; then echo -e "${RED}[错误] 请使用 root 权限运行此安装脚本！${RESET}"; exit 1; fi
if [ ! -d "/www/server/panel" ]; then
    echo -e "${RED}[错误] 未检测到宝塔 Linux 面板 (/www/server/panel)！${RESET}"
    echo -e "  无宝塔环境请执行: curl -fsSL https://auth.srzxkj.com/downloads/install_standalone_linux.sh | bash"
    exit 1
fi
TMP_PKG="/tmp/bt_anti_headless_latest.tar.gz"
curl -fL --connect-timeout 15 --retry 2 "https://auth.srzxkj.com/downloads/bt_anti_headless.tar.gz" -o "$TMP_PKG"
mkdir -p /www/server/panel/plugin
tar -xzf "$TMP_PKG" -C /www/server/panel/plugin/
rm -rf /www/server/panel/plugin/bt_anti_headless/__pycache__ "$TMP_PKG"
chmod -R a+rX /www/server/panel/plugin/bt_anti_headless
bash /www/server/panel/plugin/bt_anti_headless/install.sh install
/www/server/nginx/sbin/nginx -t && /www/server/nginx/sbin/nginx -s reload
/etc/init.d/bt reload >/dev/null 2>&1 || true
echo -e "${GREEN}🎉 安装成功！请登录宝塔面板 -> 软件商店 -> 已安装 -> 打开【无头与Web防火墙Pro】${RESET}"
echo -e "🎁 点击右上角【免费试用7天】(或输入 FREE-TRIAL-7D) 解锁全功能专业版！手册: https://auth.srzxkj.com/docs/index.html"
