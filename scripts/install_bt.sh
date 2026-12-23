#!/bin/bash
# ==============================================================================
#  卓盾 WAF (ZhuoDun WAF / ZX-WAF) — 宝塔面板一行命令极速安装脚本
#  官方网站与授权中心: https://auth.srzxkj.com
#  完整 18 章使用手册: https://auth.srzxkj.com/docs/index.html
# ==============================================================================
set -e
umask 022

GREEN="\033[32m"
CYAN="\033[36m"
YELLOW="\033[33m"
RED="\033[31m"
RESET="\033[0m"

echo -e "${CYAN}=================================================================${RESET}"
echo -e "${GREEN}  🛡️ 正在安装：卓盾 WAF (ZhuoDun WAF / ZX-WAF) 宝塔面板版${RESET}"
echo -e "${CYAN}=================================================================${RESET}"

if [ "$(id -u)" != "0" ]; then
    echo -e "${RED}[错误] 请使用 root 权限运行此安装脚本（sudo -i 后重试）！${RESET}"
    exit 1
fi

if [ ! -d "/www/server/panel" ]; then
    echo -e "${RED}[错误] 未检测到宝塔 Linux 面板 (/www/server/panel)！${RESET}"
    echo -e "${YELLOW}提示：无宝塔环境请使用卓盾 WAF 独立网关版安装命令：${RESET}"
    echo -e "  curl -fsSL https://auth.srzxkj.com/downloads/install_standalone_linux.sh | bash"
    exit 1
fi

if [ ! -x "/www/server/nginx/sbin/nginx" ]; then
    echo -e "${RED}[错误] 未检测到宝塔 Nginx/OpenResty，请先在宝塔「软件商店」安装 Nginx！${RESET}"
    exit 1
fi

if ! /www/server/nginx/sbin/nginx -V 2>&1 | grep -qi "lua"; then
    echo -e "${RED}[错误] 当前安装的 Nginx 未编译 Lua (ngx_lua) 模块！${RESET}"
    echo -e "${YELLOW}请在宝塔「软件商店」重装宝塔官方默认 Nginx（极速安装/编译安装均默认内置 Lua）或 OpenResty 后重试。${RESET}"
    exit 1
fi

TMP_PKG="/tmp/bt_anti_headless_latest.tar.gz"
DL_URL="https://auth.srzxkj.com/downloads/bt_anti_headless.tar.gz?origin=1"

echo -e "${CYAN}[1/4] 正在从官方高速节点拉取最新卓盾 WAF 安装包...${RESET}"
curl -fL --connect-timeout 15 --retry 2 "$DL_URL" -o "$TMP_PKG"

echo -e "${CYAN}[2/4] 正在解压插件至宝塔目录 /www/server/panel/plugin/bt_anti_headless ...${RESET}"
mkdir -p /www/server/panel/plugin
tar -xzf "$TMP_PKG" -C /www/server/panel/plugin/
rm -rf /www/server/panel/plugin/bt_anti_headless/__pycache__
chmod -R a+rX /www/server/panel/plugin/bt_anti_headless
rm -f "$TMP_PKG"

echo -e "${CYAN}[3/4] 正在初始化 OpenResty 20 层防护引擎、双栈内核驱动与离线 IP 情报库...${RESET}"
bash /www/server/panel/plugin/bt_anti_headless/install.sh install

# 自动将卓盾 WAF 固定到宝塔面板首页【软件】快捷区，免去在软件商店翻找
PYBIN="/www/server/panel/pyenv/bin/python3"
[ -x "$PYBIN" ] || PYBIN="python3"
"$PYBIN" - <<'PYEOF' 2>/dev/null || true
import json, os
idx = "/www/server/panel/data/index.json"
if os.path.isfile(idx):
    arr = json.loads(open(idx, "r", encoding="utf-8").read() or "[]")
    if isinstance(arr, list) and "bt_anti_headless" not in arr:
        arr.append("bt_anti_headless")
        open(idx, "w", encoding="utf-8").write(json.dumps(arr))
PYEOF

echo -e "${CYAN}[4/4] 正在校验并平滑重载 Nginx 与宝塔面板服务...${RESET}"
/www/server/nginx/sbin/nginx -t
/www/server/nginx/sbin/nginx -s reload
/etc/init.d/bt reload >/dev/null 2>&1 || true

echo ""
echo -e "${GREEN}=================================================================${RESET}"
echo -e "${GREEN}  🎉 安装成功！卓盾 WAF (ZX-WAF) 已成功挂载并固定至宝塔首页！${RESET}"
echo -e "${GREEN}=================================================================${RESET}"
echo -e "  👉 打开路径：登录宝塔面板 -> 【首页软件快捷区】或【软件商店 -> 已安装/第三方应用】-> 打开【卓盾WAF】"
echo -e "  🎁 免费试用：点击插件内【免费试用 30 天】即可一键解锁企业专业版（到期后基础防护永久免费）！"
echo -e "  📘 使用手册：https://auth.srzxkj.com/docs/index.html"
echo -e "  🔑 官网中心：https://auth.srzxkj.com"
echo ""
