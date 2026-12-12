# 无头与 Web 防火墙 Pro（v3.2.5）客户快速上手与排错手册

> 本手册适用于 **宝塔面板插件版（`bt_anti_headless`）** 与 **独立版（`Standalone WAF`）**，帮助您在 5 分钟内完成上线配置，并快速排查常见误杀与兼容性问题。

---

## 一、5 分钟快速上线流程

1. **安装并激活授权**
   - 宝塔版：在宝塔面板「软件商店 → 第三方应用 → 导入插件」上传 `bt_anti_headless.zip`（或 `.tar.gz`）安装。
   - 独立版：Linux 运行 `bash install_linux.sh`，Windows 解压运行启动脚本。
   - 打开插件面板，输入商业授权码激活（首次使用支持 7 天免费试用）。
2. **确认站点全部正常挂载**
   - 进入「站点管理」查看顶部横幅：若提示 **“发现未挂载站点”**，直接查看提示原因并点击 **「一键挂载」**。
   - 若站点已使用自定义 Lua 滤镜（如繁简转换 `body_filter_by_lua`），插件会自动降级为 `guard_rewrite_only.inc` 安全挂载，不会与原有配置冲突。
3. **推荐初始防护策略（稳妥不伤 SEO）**
   - **默认开启**：无头浏览器防护、AI 爬虫拦截库（30+ 爬虫）、蜘蛛池官方验真、CC 限速、全球黑 IP 威胁情报（Pro）。
   - **搜索引擎友好**：已内置百度 / Google / Bing / 360 / 搜狗 / 神马等官方真蜘蛛验真，且搜索引擎正常来路默认 **0-503 直通**，不影响收录与权重。

---

## 二、常见场景最佳实践（避免 80% 误杀）

### 1. 套了 CDN / Cloudflare / 反向代理的站点
- **必须先在 Nginx 配置真实 IP 还原**（`set_real_ip_from` + `real_ip_header CF-Connecting-IP` 或 `X-Forwarded-For`），否则防火墙看到的都是 CDN 节点 IP，触发限速后会误封整个 CDN 节点！
- 开启插件的 **CDN / 代理头信任** 后，可在「实时日志」核对客户端 IP 是否已显示为真实访客 IP。

### 2. 跨站播放器 / 统计 JS / API 接口站点
- 若某站点是专门被其他域名通过 `<iframe>` 嵌套的播放器、或跨站加载的 `.js` / API 服务：
  - 虽然 `v3.2.5` 已对浏览器 HTTP/2 跨站 `iframe` 与静态子资源（`.js`/`.css`/图片/字体）自动豁免 `IDC_DROP`；
  - 仍建议在「站点管理」中**单独关闭该站点的「禁止 IDC 机房 IP（`drop_idc`）」开关**，避免使用代理/海外网络或企业网关的真实访客无法加载接口。
  - 若业务有外部回调接口（如支付回调、Webhook、采集入库），请把对应 URI 路径加入 **URL 白名单**。

### 3. 开启 HTTPS 的站点请务必开启 HTTP/2
- 现代浏览器访问 HTTPS 默认协商 HTTP/2；若站点 Nginx 忘记写 `http2 on;`，会导致浏览器被迫降级为 HTTP/1.1，从而触发 `TLS_H1_DROP`（表现为 `ERR_CONNECTION_RESET`）。
- 确认站点配置文件中有 `listen 443 ssl;` 与 `http2 on;` 即可彻底避免。

---

## 三、遇到误杀 / 打不开时的 30 秒排错

1. **查看拦截原因（最准确）**
   - 打开插件面板「实时日志」或查看服务器日志 `/www/wwwlogs/anti_headless.log`，搜索访客 IP 或域名，查看 `action=` 字段：
     - `IDC_DROP`：访客使用了云服务器/VPN/机场代理 IP → 单独关闭该站 `drop_idc` 或将 IP 加白。
     - `TLS_H1_DROP`：HTTPS 站点未开启 `http2 on;` → 站点配置补上 `http2 on;` 并重载 Nginx。
     - `REGION_DROP`：触发了地域拦截（禁止国内/国外/指定省市）→ 检查对应地域规则。
     - `CC_LIMIT` / `BAN_DROP`：触发高频限流或自动封禁 → 在「IP 黑名单 / 动态封禁池」中一键解封并加入 IP 白名单。
     - `SPIDER_LIMIT`：命中 AI 爬虫或冷门 SEO 爬虫拦截 → 正常防护效果，如需放行可在「蜘蛛池」中勾选。
2. **一键临时放行 / 紧急止损**
   - 单个 IP 误杀：在面板「IP 白名单」添加该 IP，立即生效。
   - 单个站点排查：在「站点管理」关闭该站开关（自动注释 `guard.inc` 并重载 Nginx），无需卸载插件。
   - 如使用 Nginx 规则与业务冲突：可在站点配置文件中直接注释 `include .../guard*.inc;` 后执行 `nginx -t && nginx -s reload` 秒级恢复。

---

## 四、干净卸载说明

- **宝塔版**：在宝塔面板插件列表点击「卸载」，`install.sh uninstall` 会自动清理所有站点配置文件中的 `guard.inc` / `guard_rewrite_only.inc` 引用、清理 `ipset` 规则并执行 `nginx -t && nginx -s reload`，确保不留残留配置、不影响原有站点运行。
- **独立版**：Linux 执行 `bash uninstall_linux.sh` 即可完整回滚。
