<div align="center">

<img src="assets/hero-banner.svg" alt="无头与Web防火墙 Pro v3.2 架构与大屏预览" width="100%">

<br>

# 🛡️ 卓盾 WAF · ZhuoDun WAF (ZX-WAF v3.5.46)

**卓翔安全出品 · 宝塔免费 WAF 插件 & 专杀无头浏览器 / 高匿代理 / AI 爬虫的内核级 Web 防火墙**

[![Version](https://img.shields.io/badge/Release-v3.5.46-10b981?style=flat-square)](https://github.com/guxiaokang91-del/bt-waf-pro/releases/latest)
[![Engine](https://img.shields.io/badge/Powered%20By-OpenResty%20LuaJIT-2563eb?style=flat-square)](https://openresty.org/)
[![Platform](https://img.shields.io/badge/Platform-宝塔面板%20%7C%20Linux%20%7C%20Docker%20%7C%20Windows-7c3aed?style=flat-square)](https://auth.srzxkj.com/#downloads)
[![Docs](https://img.shields.io/badge/📘%20官方文档-15章全功能手册-f59e0b?style=flat-square)](https://auth.srzxkj.com/docs/index.html)
[![Free Trial](https://img.shields.io/badge/🎁%20免费试用-30天企业专业版%20·%20到期永久免费续用-ef4444?style=flat-square)](https://auth.srzxkj.com/)
[![Affiliate](https://img.shields.io/badge/🤝%20合伙人推广-立赚25%25返佣-059669?style=flat-square)](https://auth.srzxkj.com/aff)
[![QQ Group](https://img.shields.io/badge/👥%20官方交流QQ群-1140722615-0284c7?style=flat-square)](https://auth.srzxkj.com/)
[![Telegram Group](https://img.shields.io/badge/✈️%20Telegram%20交流群-点击加入-26A5E4?style=flat-square)](https://t.me/+dCsqg8JqQnY4OWI9)

[**📦 下载安装包**](https://github.com/guxiaokang91-del/bt-waf-pro/releases/latest) · [**📖 快速上手手册**](CUSTOMER_GUIDE.md) · [**📘 15章图文手册**](https://auth.srzxkj.com/docs/index.html) · [**📚 实战防CC专栏**](https://auth.srzxkj.com/articles/index.html) · [**🎁 免费领 30 天企业版**](https://auth.srzxkj.com/) · [**🤝 推广赚 25% 返佣**](https://auth.srzxkj.com/aff) · [**English README**](README_EN.md)

</div>

---

## 🆕 v3.5.46 最新版本亮点（2027-01-02 · 「SEO 护航防刷」模式上线 · 保百度暗访质检 & 专克“一 IP 刷一次”代理池）

- **🔍 新增站点级「SEO 护航防刷 (`seo_guard`)」模式（首页 100% 免 503 直出 200 OK）**：彻底解决正规工具站/内容站改版重审期遭遇搜索引擎非蜘蛛 IP「普通浏览器暗访质检」时被默认首次 `503 + noindex` 误伤掉首页收录的痛点——国内合规浏览器及暗访节点访问首页默认 `100%` 直出 `200 OK` 原生 HTML（仅在首页全站突发 CC 超阈值时自动拉起无感盾）；
- **🪣 深层内页「全站跨 IP 共享令牌桶」+ 伪造自来路秒杀（专克“换 IP 刷、一个 IP 只刷一次”）**：针对拨号家宽秒换 IP 池单 IP 计数失效难题，对空 Referer / 外站来路直刷深层内页采用**全站跨所有陌生 IP 共享的令牌桶**（每 60 秒全站仅放行 3 个免盾名额保偶发暗访，第 4 个新 IP 起首包全部强制弹 503 拖动滑块），并对伪造 `Referer == 当前 URL` 自来路的爬虫 0 额度当场弹滑块；
- **🧹 动态源码防护 SEO 净空修复**：移除 `dynamic_body.lua` 外层壳中的 `<meta name="robots" content="noindex,nofollow">`，彻底杜绝动态混淆场景下的 `noindex` 标签污染；👉 [查看 v3.5.46 SEO 暗访护航与防换 IP 刷架构复盘](https://auth.srzxkj.com/articles/waf-v3546-seo-guard-dark-probe-cross-ip-token-bucket.html)

## 🆕 v3.5.45 版本亮点（2027-01-01 · 单 URL CC 规则与官方真蜘蛛豁免优先级修复版）

- **🕷️ 修复单 URL / API 限流（`CC_URL` / `single_url_cc`）误拦官方真蜘蛛（Bingbot / Baiduspider / Googlebot）**：将官方真蜘蛛早期免疫校验（`ngx.ctx.verified_spider`）执行顺序前移至 `3a` L7 突发防护与 `3b` 单 URL / API CC 引擎之前，并在 `enforce_endpoint_cc_list` 及兜底单 URL CC 逻辑中默认豁免已通过官方网段/rDNS 认证的真搜索引擎蜘蛛（普通恶意并发与伪造假蜘蛛仍按单 URL 阈值精准拦杀，且单站点关闭某类蜘蛛的策略依然生效）；
- **📈 消除伪静态路由放开抓取后的 SEO 隐形误伤**：彻底解决站点对 `/play/`、`/detail/` 等动态入口配置每分钟单 URL 限流后，放开 `robots.txt` 抓取时官方 Bingbot / Baiduspider 高频回抓触发 `single_url_cc` 503 滑块的问题；👉 [查看 v3.5.45 真蜘蛛误拦复盘](https://auth.srzxkj.com/articles/waf-v3545-single-url-cc-official-spider-exemption.html)

## 🆕 v3.5.44 版本亮点（2026-12-30 · OpenResty 内核性能与零泄漏紧急修复版）

- **🔥 根治 OpenResty 每请求 `package.path / package.cpath` 无限拼接导致的 $O(N^2)$ 内存与 CPU 泄漏**：修复 `anti_headless.lua` 与 `telemetry_log.lua` 在 `access_by_lua_file` / `log_by_lua_file` 顶层每次 HTTP 请求重复拼接搜索路径的隐藏缺陷，升级为 Worker 级幂等单次初始化（`_G.__BT_AH_PKG_PATH_INIT` + 存在性校验），彻底消除高并发长运行时 Nginx worker 内存缓慢膨胀与字符串反复拷贝开销；
- **⚡ 新增 Worker 级核心模块正/负缓存（`_G.__BT_AH_MOD_CACHE` / `_G.__BT_AH_TEL_MOD`）**：所有核心与可选子模块（含 `cjson`、`waf_rules`、`geo_ipv4`、`telemetry`、`semantic_waf`、`zh_s2t` 等）在每个 Nginx worker 生命周期内仅探测一次，缺失的可选模块缓存为 `false` 负结果，彻底根治每请求重复 `openat()` ENOENT 系统调用风暴；
- **📉 生产环境实测**：高并发 4 核节点修复重载后，Nginx worker 系统态 CPU 暴降 **95%+**（整机 CPU 从 30% 降至 **1.2%**，空闲率 **98.9%**），worker 内存长期稳定不涨，强烈建议所有历史版本用户立刻一键热升级！👉 [查看 v3.5.44 底层排障复盘](https://auth.srzxkj.com/articles/openresty-lua-package-path-leak-openat-storm-v3544.html)

## 🆕 v3.5.43 版本亮点（2026-12-30 · 零误杀深度调优版）

- **✅ 彻底消除国内正常 Chrome 出现 `socket hang up`（444 断连）**：重构 `TLS_H1_DROP` 与 `missing_chrome_sec_headers` 国内外分层策略——仅对海外/IDC 机房的 HTTP/1.1 恶意脚本即时 `444`，对国内非机房真实用户（含经由企业/杀软 HTTP 代理的 Chrome 150~159）彻底告别粗暴断连，100% 稳定返回 `200`；
- **📱 移动端原生豁免安卓 `Dalvik / okhttp` App 与弹幕/AJAX 接口**：修复 `PROXY_MOBILE_FP` 误拦原生安卓 App（`Dalvik/2.1.0`）拉取 `/dmku/?ac=dm` 等业务接口的问题，同时继续精准拦杀伪造型号/未来版本的拨号代理爬虫；
- **🧩 静态指纹豁免 `/favicon.ico` 与 `/sw.js`**：消除 PWA Service Worker 后台静默更新与老客户端图标请求的零星误报；
- **🛡️ 「自我学习 2.0」国内宽带 `/24` 防误封护栏**：自动识别待封 C 段归属——海外/机房代理段维持 `15次/4IP` 闪电封段下沉内核 `ipset`，中国大陆居民宽带段门槛自动提升至 `≥ 80次 且 ≥ 10IP`，杜绝误封国内共享小区宽带；👉 [查看 v3.5.43 零误杀全网审计复盘](https://auth.srzxkj.com/articles/waf-v3543-zero-false-positive-chrome-app-isp-tuning.html)

## 🆕 v3.5.42 版本亮点（2026-12-29 · 「自我学习 2.0」自主日志分析 · 攻防归档 · 规则自愈）

- **🧠 自主全站 Nginx + WAF 双源日志分析（每 5 分钟自动巡检 + 面板一键秒扫）**：彻底摆脱老式“纯内存学习重启即丢、看不见访问日志”的局限，自动尾读各站 Nginx 访问日志与 WAF 日志，精准识别 **旋转代理池 404/410 扫图风暴**、**分布式高匿/海外代理轰炸**、**热点死链路径刷爆** 以及 **SEO 搜索访客 503 误伤自检**；
- **📚 攻防事件持久化归档台账（`learned_archives.json` · 重启永不丢）**：按站点自动整理归档完整攻击档案（总攻击次数、独立 IP 数、TOP 攻击路径、TOP 恶意 `/24` 网段、伪造高版本 Chrome 特征、已执行修复规则），支持面板一键溯源与清空；
- **🛡️ 防御规则全自动修复 + 一键回滚**：发现实锤攻击后全自动执行两类零误杀自愈并毫秒热生效——① 自动封杀高频旋转代理 `/24` C 段并下沉 Linux 内核 `ipset hash:net`（自动校验 0 真机通过、与官方蜘蛛库及白名单 0 重合）；② 自动生成单站精准 `444` 自定义规则拦杀被狂刷的死链/坏图路径（自动豁免官方蜘蛛）；每起归档均提供 **「一键回滚规则」** 按钮随时撤销；👉 [查看 v3.5.42 自我学习 2.0 实战报告](https://auth.srzxkj.com/articles/waf-v3542-self-learning-2-autonomous-audit-auto-heal.html)

## 🆕 v3.5.41 版本亮点（2026-12-29 · 代理池 & 无头浏览器深度识别大升级）

- **🎯 静态资源前移 Chrome / 无头协议指纹核验（`PROXY_STATIC_FP`）**：彻底堵死旋转代理池专刷 `.jpg / .gif / .png / .js / .css` 绕过无头与 Client-Hints 校验的漏洞——凡 HTTPS 桌面 `Chrome/100+` 缺失 `Sec-CH-UA / Sec-Fetch-Mode / Sec-Fetch-Dest / Accept-Language` 或版本/系统指纹矛盾，即使请求图片后缀也当场 `444` 秒断（真桌面浏览器零误伤）；
- **📱 移动端假冒无头 & 安卓拨号代理拦截（`PROXY_MOBILE_FP`）**：将 `HeadlessChrome / Playwright / Puppeteer` 拦截提前至移动端放行之前，精准拦杀伪造 HTTPS 现代 Android Chrome 却缺失 `Sec-Fetch / Accept-Language` 的拨号代理脚本（严格豁免微信、QQ、百度 App、夸克、UC、微博、WebView、各厂商自带浏览器与搜索引擎来路）；
- **🧱 `/24` 旋转代理 404/410 风暴实时联动 Linux 内核 `ipset hash:net`（`PROXY_SUBNET_BAN`）**：在 `log_by_lua`（`telemetry.lua`）首行实时捕获所有 `404/410`（含 Nginx `location { return 410; }` 抢跑阶段）——同一 `/24` 代理段 60 秒内出现 `≥ 6` 个独立 IP 轰炸 `≥ 20` 次 `404/410` 且 `0` 次真机验证通过时，自动封段 30 分钟并下沉内核 `bt_ah_drop_net`（`hash:net` / `nftables`）网卡层 0 CPU 丢包（下沉前自动校验官方蜘蛛库与白名单，绝不误封）；
- **🔒 堵死静态刷图「洗白」自学习 + `cluster_worker.py` 双层 `flock` 防雪崩**：仅携带真实 `Sec-Fetch-Dest` 的子资源才计入 `/24` 静态加载分；后台 cron 加装 `fcntl.flock` + `/usr/bin/flock -n` 双重排他锁与 50 秒硬超时，彻底根治 1C/2C 小内存服务器遭遇 443 攻击时的进程堆叠假死；👉 [查看 v3.5.41 完整攻防复盘](https://auth.srzxkj.com/articles/waf-v3541-rotating-proxy-static-fp-subnet-ipset.html)

## 🆕 v3.5.40 版本亮点（2026-12-28）

- **✨ 自动应急「按本机 CPU + 物理内存智能算值」+ 防 OOM 内存联动（彻底小白免计算）**：
  - 安装与初始化自动检测宿主机 CPU 核数与物理内存，分 5 档自动填充最优保命阈值（`≤2G 小内存防OOM型 110%/85%`、`2C4G 轻量小机型 120%/85%`、`4C8G 标准中配型 150%/90%`、`8C16G 高配主力型 200%/92%`、`16C32G+ 旗舰型 250%/93%`）；
  - 面板「负载诊断 / 应急助手」新增 **「✨ 按本机硬件智能填值（X核 X.XG）」** 一键按钮与输入实时 `≈绝对负载` 换算，不懂 Linux 负载的新手用户开箱即用；
  - 新增 **物理内存爆满防 OOM 联动秒开**：当物理内存占用 `≥ 93%` 且可用 `≤ 256 MB` 同时负载 `≥ 100%` 时，不等 CPU 打满立即拉起无感五秒盾，防止小内存机被 OOM 杀掉 MySQL / Nginx。

## 🆕 v3.5.39 版本亮点（2026-12-28）

- **🛡️ 原生「保命兜底」自动高负载应急引擎重构（彻底根治误拉闸 · 核数自适应 · 零重启毫秒生效）**：
  - 废除旧版 `QPS≥35` 或 `近2分钟拦截≥100` 任一满足即误触发的 `OR` 逻辑，升级为严格 **`AND` 保命兜底**：**仅当【1 分钟负载% ≥ 150%（2核≈3.0 / 4核≈6.0 / 8核≈12.0）且 实时 CPU ≥ 90%】连续 2 分钟**才自动拉起**无感五秒盾**（`shield`，绝不默认强滑块）；极端过载（**负载% ≥ 300% 且 CPU ≥ 95%**）立刻秒开保命；
  - 采用 Lua 共享字典 `<2ms` 零重启热生效（严禁高载时执行 `nginx -s reload` 引发 OOM），自动写入应急快照并在概览/站点列表实时可见；当负载回落 ≤ `80%` 且 CPU ≤ `70%` 稳定满 `5` 分钟后全自动撤防还原原配置；
  - 面板「负载诊断 / 应急助手」同步升级，支持 `80%~1500%` 自由调节并实时换算本机核数对应绝对负载值，同时修复低负载（如 CPU 10% / 负载 5%）仅因常规背景拦截达 80 次就被误判红字「CC 导致负载飙高」的诊断失真问题。

## 🆕 v3.5.38 版本亮点（2026-12-27）

- **🧠 智能攻击建议防误伤升级（无感五秒盾替代硬 444 + 阈值降噪）**：
  - 将「海外非搜索直刷深层路径」建议的默认动作从 `444 直接断连` 升级为 **`verify_silent`（无感五秒盾）**：脚本与代理爬虫直接挡下，而**海外收藏夹 / 浏览器直接输入网址 / 挂梯子访问的真人**自动通过 JS 无感校验领通行 Cookie 畅通访问，**真正零误封**（同时继续自动豁免官方真蜘蛛与搜索来路）；
  - 将触发阈值从 `40 次/2小时` 上调至 **`150 次/2小时`**，过滤零星背景扫描噪点；并在建议条内置 **「📋 自定义规则」「🚫 黑白名单」** 一键直达管理按钮，已应用规则/封禁随时可查、可改、可删。
- **🏷️ 面板全局版本号常驻展示与一键检测更新**：在顶部导航栏与概览引擎状态栏常驻显示当前版本号徽标（如 `v3.5.38`），点击即可查看版本详情、更新日志或执行一键无损 OTA 热升级。

## 🆕 v3.5.37 版本亮点（2026-12-27）

- **⚡ 网站监控报表 & 假蜘蛛详情「增量字节偏移断点缓存引擎」（50×~200× 极速秒开）**：
  - **监控报表（含蜘蛛报表 / 状态码 / URI / 高消耗 IP）**：根治活跃日志持续写入导致精确文件大小匹配永远失效（单次打开重复全量扫两遍耗时 9.5 秒）的瓶颈；升级为 `inode + 字节偏移` 增量断点引擎——20 秒 / 512 KB 内零解析热命中（`4,785 ms → 23.6 ms`，快 **202×**），超时后通过 `f.seek(offset)` 仅增量解析尾部新增行并精确合并（`87.8 ms`，快 **55×**），数据 100% 精确无截断。
  - **🎭 假蜘蛛详情**：为 `anti_headless.log` 新增独立增量断点缓存，并仅对最新 ≤300 条 `SPIDER_LIMIT` 执行明细富化，彻底消除 70MB+ 大日志每次点击全量重扫卡顿（`1,364 ms → 6.9 ms` 热命中 / `15.7 ms` 增量追加，快 **87×~197×**）。
  - **📍 离线 GeoIP 库进程级常驻复用**：将 `geo_ipv4.bin` 缓存提升至类级共享，避免宝塔面板每次请求重复加载，进一步压低日志查询延迟。

## 🆕 v3.5.36 版本亮点（2026-12-27）

- **📍 滑块真机验证放行/拦截日志归属地精确修复（含历史记录即时回显）**：为滑块 `slide_verified` / `slide_bot_reject` 日志补齐 `geo=` 归属地字段，并在面板日志解析层接入离线 `geo_ipv4.bin` 极速二分反查兜底，彻底消除「真机验证放行记录」中大量国内宽带 IP 显示「未知」的误导，新旧记录全部精确展示省市/国家（如 `中国/江苏省`、`中国/海南省`）。

## 🆕 v3.5.35 版本亮点（2026-12-27）

- **🖼️ HTTP/2 多图页同源子资源并发保护（根治图库/详情页百图并发误封）**：在 L7 抗 DDoS 每秒突发引擎（`DDOS_L7_DROP`）与静态资源快路径中，精准识别浏览器同源 HTTP/2 图片/样式/脚本子资源（`Sec-Fetch-Dest: image/style/script/font/media` + 同源 `Sec-Fetch-Site` / `Referer`，完整兼容 `/image?url=...` 等无后缀动态图床代理接口），独立赋予 `≥400/s` 突发通道，彻底杜绝单页加载上百张海报时误触 `DDOS_L7_DROP` 封禁真人 IP，同时对直接 HTML 洪泛保持原阈值毫秒级封堵。
- **🌐 浏览器版本号基线适配**：将智能攻击分析中的异常未来版本号阈值上调至 `Chrome/200+`、`Firefox/200+`，完美兼容 2026 最新版 Chrome / Firefox 真实浏览器。

## 🆕 v3.5.34 版本亮点（2026-12-27）

- **🧠 概览页「智能攻击画像与一键精准止血建议」（100% 本地零 Key 实时分析）**：自动分析近 2 小时拦截日志，识别 **海外代理直刷深层路径**、**伪造未来版本号 UA 模板**、**持续轰炸的纯垃圾机房/商业爬虫 `/24` 网段** 与 **高频垃圾单 IP**，直接在概览顶部推送可一键点击生效的精准规则与永久封禁建议（比全站应急零误伤 SEO 与搜索访客）。
- **🗑️ 纯垃圾机房 / 恶意爬虫持续轰炸全自动永久拉黑 + 内核 `ipset` 下沉**：后台每 5 分钟巡检并联动单 IP 实时追踪（同步补齐 `TLS_H1_DROP` / `PROXY_DROP` 自动拉黑），对 1 小时内持续轰炸达阈值（默认 `/24` 需 ≥3 个不同攻击 IP 且 ≥300 次、单 IP ≥80 次）且 **0 真机验证通过、0 蜘蛛/白名单/CF 重合** 的纯垃圾来源自动加入黑名单并下沉 `ipset`（自我学习页可自定义阈值，黑白名单随时解封）。
- **🛡️ 自定义规则 `444/403/封禁` 真蜘蛛硬豁免**：默认对官方搜索引擎蜘蛛与落地页质检段免疫（`exempt_spider=true`），确保任何精准路径规则绝不误伤收录。

## 🆕 v3.5.33 版本亮点（2026-12-27）

- **🚨 多站点应急/强防状态全景可视化 & 单站一键解除**：
  - **概览顶部告警条**：无论自动应急、手工应急、单站开启还是 QPS 自动熔断，首页横幅直接列出所有应急中站点胶囊（标注来源 + 无感盾/滑块模式 + 剩余倒计时），支持单站 `×解除`、一键筛选应急站点与一键全撤；
  - **网站防护列表**：新增 **「🚨 仅看应急中 (N)」** 筛选按钮、应急站点浅红行高亮与域名下方状态标签（完整兼容多域名 vhost），支持行内 1 秒点 `[解除]`；
  - **应急助手弹窗**：顶部直出「当前处于应急 / 强防状态的站点清单表」，多站运维一目了然。

## 🆕 v3.5.32 版本亮点（2026-12-27）

- **🕷️ 百度/谷歌落地页质检与渲染爬虫全路径豁免（SEO 零误杀）**：补齐百度移动落地页体验/质检段（`180.97.39.0/24`、`180.97.106.0/24`、`36.155.132.0/24`、`110.242.68.0/24` 等），官方搜索引擎蜘蛛 CIDR 即使以普通手机/桌面浏览器 UA 访问落地页，也将全程豁免 `drop_idc`、紧急强防、自我学习与 CC 限流，杜绝因质检吃 503 导致抓取额度被锁死。
- **🔍 搜索来路真实访客防误伤保护（带防伪造限频）**：真实搜索点击（手机百度 `m.baidu.com`/`baiduboxapp`、走海外代理/机房 IP 访问的 Google 中文用户、Bing/搜狗/360/神马）在满足真实现代浏览器 `HTTP/2` + `Sec-Fetch` + 每 IP 人工速率上限（≤25 次/分钟）前提下，免受 `drop_idc` 直接 444 断连和紧急模式 503 滑块弹窗，确保统计脚本（`hm.js`）正常加载；高并发伪造搜索 Referer 爬虫仍会被精准拦截。
- **🤖 自动高负载应急撤防 Bug 根治 & 默认改用无感五秒盾**：修复多站点机器下低威胁背景拦截噪音（`SPIDER_LIMIT`/`ABROAD_DROP`/`TLS_H1_DROP`）卡死自动撤防计时的 Bug，改为按真实高危 CC/突发攻击计数 + 负载/QPS 判断并增加兜底自动撤防机制；同时自动应急触发时默认切入无感 JS 五秒盾（`shield`）而非强弹手动滑块（`slide`），并修复单站点 `under_attack_action` 生效优先级。

## 🆕 v3.5.31 版本亮点（2026-12-26）

- **📊 网站监控报表「全量无截断流式引擎 + 历史归档融合」**：自动兼容宝塔 `history_backups/*.log.gz` 与 `logrotate` 历史压缩日志，新增 **「前天」** 时间维度（支持今日 / 昨日 / 前天 / 近 7 天 / 全部），40 万+ 日志行全量精确加和零误差，不可变归档摘要本地缓存命中仅需 `60ms`（依然零额外守护进程、省内存磁盘）。
- **🕷️ SEO 蜘蛛报表深度升级（总量 + 链接 + 重复抓取）**：每类蜘蛛卡片直接展示 **真实抓取总次数 / 独立链接数 / 重复抓取次数 / 蜘蛛 IP 数**，新增 **「🔗 蜘蛛抓取链接 TOP 榜」** 精准识别重复抓取与 200/异常状态码，并补齐 `Claude-SearchBot` / `Claude-User` 等 AI 爬虫识别。
- **✅ 真实访客 IP 与拦截/验证 IP 彻底分离**：站点总览将「真实浏览量 (PV) / 真实访客 IP」与「拦截/验证 IP」独立分卡，剔除滑块验证接口噪音；高消耗 IP 排行新增 **「真实访客 / 拦截验证 / 蜘蛛 IP」** 三路一键切换。
- **🎭 防护事件「假蜘蛛详情」专项化 + 全量 WAF 日志扫描**：防护事件页聚焦伪造假蜘蛛拦截（自动识别冒充百度/谷歌/神马/搜狗等目标与独立 IP 数），采用全量字节流预筛扫描（90 MB 大日志仅 ~1s），不遗漏任何历史假蜘蛛；真蜘蛛统一归口监控报表并支持一键直达跳转。
- **🔧 全局钩子自愈保护 & HTTP/HTTPS 面板全兼容**：修复 Lua 共享字典自愈时可能覆盖全局 `access_by_lua_file` 的隐患，确保单/多站永不掉挂；全面兼容纯 HTTP 宝塔面板（含非 HTTPS 环境剪贴板复制降级兜底）。

## 🆕 v3.5.25 版本亮点（2026-12-23）

- **🤖 轻量级「AI 安全分析与规则生成助手」**：支持配置 DeepSeek / 通义千问 / OpenAI / 任意 OpenAI 兼容接口（免 Key 亦内置免费本地极速诊断），自动聚合近期攻击特征并输出可一键点击生效的防护规则 / 防护例外 / IP 封禁建议。
- **🔎 EdgeOne 风格「7 维多维攻击特征 TOP 聚合」+ `X-WAF-Request-Id` 追踪**：在防护事件页一键按 IP / `/24` 网段 / Path / UA / 规则 / 地区 / 站点联动钻取，全链路注入 `X-WAF-Request-Id` 支持秒级反查日志。
- **🛡️ 独立「防护例外（精细跳过）」+ 🗂️「复用型 IP 组」**：可针对支付回调 / Webhook / 健康检查单独跳过滑块、CC 或 OWASP 而不必全站白名单；复用型 IP 组支持 `.txt/.csv` 批量导入并在规则中直接引用。
- **⚙️ 27 维自定义规则（`AND / OR` + 观察模式 + 空条件防呆）+ 🤖 8 大分类可视化 Bot 库**：新增 `observe` 灰度观察模式、`GPTBot / DeepSeekBot / ClaudeBot / PerplexityBot` 独立覆盖开关（叠加 FCrDNS 真蜘蛛防伪造）。
- **📥 独立版新增「宝塔 / 1Panel 站点与 SSL 证书一键导入」**：支持本机宝塔目录免密直读（自动同步 SSL 证书）与远程宝塔 / 1Panel API 批量拉取导入。

## 🆕 v3.5.24 最新版本亮点（2026-12-23）

- **🔧 Lua 共享字典自动巡检与一键自愈**：彻底根治高防多 IP / 自定义 Nginx 环境下 `lua_shared_dict bt_anti_headless` 缺失导致的面板空白与规则跳过问题，支持 60 秒后台自检与顶部一键修复。
- **🌐 HTTPS 跳转与 Chrome 验证零循环**：全面修复 HTTP→HTTPS 跳转后 Chrome `Partitioned`（CHIPS）Cookie 冲突导致的验证页无限转圈问题，验证通过率 100%。
- **🛡️ 全局 HTTP 层 Slowloris 防慢速连接**：L7 防慢速攻击规则升级下沉至全局 `http` 块，实测 `slowhttptest` 并发慢速攻击下 0 负载稳抗。
- **⚡ 稳定性与多 IP 兼容全面加固**：
  - 修复宝塔面板自定义规则/接口限流保存时的保留参数冲突；
  - 修复多 IP 独立监听与重复 `default_server` 导致的重载端口冲突；
  - 防护大屏全面启用 SQLite `WAL` 模式与高并发重试，彻底告别 `database is locked`；
  - 永久硬件 UUID 机器码（同机重装系统不变）+ 5 大核心模块 RSA-2048 完整性防篡改签名校验 + OTA 热升级零中断。

---

## 🔥 WAF Pro 正式商业版 · 六大实战核心卖点

> 经多台高并发生产服务器与 70+ 真实站点长期实战打磨，开箱即用、不伤收录、不误杀业务。

1. **🚨 高负载 / 真人代理攻击一键应急助手（自动快照 + 一键还原）**
   - 打开面板自动监测服务器 1 分钟负载、热点站点 QPS 与近 2 分钟高危/代理拦截暴涨，触发阈值自动弹窗告警并标出受攻击域名与高频 `/24` 代理段。
   - 支持自由勾选 **「内核级 `ipset` 0-CPU 网卡丢包」「单站/全站强滑块验证」「444 静默断连 + 低耗收紧 CC」「临时封禁高频 `/24` 代理段」**，点击即可生效；开启前自动保存原始配置快照，攻击结束后 **一键取消还原原配置**。
2. **📈 SEO 0-503 直通 & 全平台站长验证器/验证文件自动放行**
   - 百度 / Google / Bing / 360 / 搜狗 / 神马等官方真蜘蛛支持 FCrDNS 双向验真，正常搜索引擎来路 **0-503 直通不伤收录与权重**。
   - 原生补齐 **Google（含 `Google-Site-Verification`、`Google-adstxt` 与新加坡/亚洲网段 `64.233.160.0/19`、`74.125.0.0/16`、`192.178.0.0/15`）、百度、搜狗、搜狐、360、神马、Bing、Yandex** 站长验证器 UA，并对根目录验证文件（`google*.html`、`baidu_verify_*.html`、`sogousiteverification.txt`、`BingSiteAuth.xml`、`MP_verify_*.txt`、`ads.txt` 等）自动免拦截放行。
3. **🤖 30+ AI 大模型爬虫专项拦截库**
   - 内置并持续更新 `ClaudeBot`、`GPTBot`、`OAI-SearchBot`、`DeepSeekBot`、`PerplexityBot`、`Meta-ExternalAgent`、`Google-Extended` 等 30+ AI 采集器与冷门 SEO 爬虫规则，立省 60%+ 带宽与源站算力。
4. **🎬 跨站 `iframe` 播放器与静态子资源零误杀**
   - 原生支持 HTTPS `SameSite=None; Secure; Partitioned` Cookie 与刷新死循环熔断；浏览器 HTTP/2 跨站 `iframe` 与 `.js/.css`/字体/图片子资源自动豁免 `IDC_DROP`，完美兼容影视弹幕播放器与跨站统计脚本。
5. **🛡️ 未挂载站点自动检测弹窗 + 自定义 Lua 滤镜无冲突兼容**
   - 自动识别新建漏挂或被手动 `#` 注释禁用的站点，面板顶部横幅 + 弹窗直接列出原因并支持 **一键挂载**。
   - 自动识别已有 `header_filter_by_lua` / `body_filter_by_lua`（如繁简转换）的站点，智能降级挂载 `guard_rewrite_only.inc` 零冲突，且卸载时自动零残留清理。
6. **⚡ 内核级 `ipset` 丢包 + 全球黑 IP 威胁情报 + 干净卸载**
   - 联动 FireHOL / EmergingThreats / CINSscore 全球威胁情报库与 28+ 云机房库，恶意 IP 下发 Linux 内核态直接丢包（0 CPU 消耗）；提供独立版与宝塔版全套干净安装/卸载回滚脚本与 [CUSTOMER_GUIDE.md](CUSTOMER_GUIDE.md) 排错手册。

---

## 💡 为什么要做这套防火墙？（直击站长三大痛点）

1. **官方收费 WAF 每年动辄上千元**，而普通开源 Lua 脚本界面简陋、误封搜索引擎真蜘蛛、规则稍多就拖慢并发；
2. 现在的采集器早已不是简单的 `curl/python`——它们使用 **Playwright / Puppeteer / Selenium 无头浏览器 + 伪造手机 UA + 海外/住宅代理池**，传统基于特征码的 WAF 形同虚设；
3. 同行恶意爬接口（如 CMS 资源库 API、弹幕接口、模糊搜索页）在 **慢速低频遍历** 时根本不触发传统 CC 阈值，却能把源站 MySQL CPU 打到 100%。

**无头与Web防火墙 Pro (v3.2)** 直接在 OpenResty `lua_shared_dict` 共享内存层构建了 **20 层微秒级检测流水线**，1:1 复刻清爽大气的**自适应大窗口 / 全屏可视化中控台**，单核即可轻松承载数万 QPS！

---

## ✨ 八大核心黑科技亮点

| 防御维度 | 传统免费脚本 / 基础防火墙 | 🛡️ 无头与Web防火墙 Pro v3.2 |
| :--- | :--- | :--- |
| **操作界面体验** | 窄小弹窗或纯改 `.conf` 文本 | **自适应超宽大屏 + 一键全屏铺满**，交互式环形图、面积趋势图、黑底 HTTP 原始报文还原弹窗 |
| **无头浏览器专杀** | 仅查 `HeadlessChrome` 字符串 | **WebGL 真实显卡渲染器 (`SwiftShader/llvmpipe` 虚拟显卡识别) + Canvas 2D + 触控屏/窗口尺寸硬件探针** |
| **高匿代理穿透** | 挂上住宅代理即无法识别 | **TLS 握手版本与 `Sec-CH-UA` / `Sec-Fetch` / 压缩编码协议栈交叉比对**，当场揪出伪装现代浏览器的代理脚本 |
| **禁机房/云代理 IP** | 无机房库，或一刀切误杀百度/谷歌收录 | 内置 **全球 28+ 云厂商与机场 ASN 二进制库 (`idc_ipv4.bin`)** + **单站点独立 12 类蜘蛛抓取开关**（可按站独立开放/关闭百度、搜狗、神马、360、头条、Google、Bing、AI大模型爬虫） |
| **慢速采集器反制** | 低频慢爬完全不触发 CC | **独创「纯抓 HTML 网页 vs 0 静态资源加载」行为评分** + **页面自动注入人类不可见隐形蜜罐陷阱**，踩中即封 24 小时 |
| **自定义规则引擎** | 仅支持简单 URL 正则，需手输域名 | **自动读取本机全部站点（支持全站/单选/多站勾选）** + **四大类 25 项细分字段** + **14 种算子** + **多条件 `AND` 组合与一键模板** |
| **抗 CC 与内核丢包** | Nginx 层返 403 仍耗带宽 | 默认 `444` 零字节极速断连 + **QPS 超限自动开启紧急五秒盾熔断** + **Linux `ipset` 网卡内核态直接丢包（0 CPU 消耗）** |
| **部署与在线升级** | 绑死单一环境，升级需手工覆盖 | 同时提供 **宝塔插件 / Linux 独立版 / Windows 免安装版**，控制台内置 **SHA-256 校验一键无损在线热升级 (OTA)** |

---

## 🚀 30 秒极速安装指南

### 方式一：宝塔 Linux 面板 · SSH 一行命令安装（强烈推荐）
无需依赖宝塔付费防火墙，宝塔免费版 / 企业版均可直接执行：

```bash
curl -fsSL https://auth.srzxkj.com/downloads/install_bt.sh | bash
```

> **或者使用宝塔面板离线上传导入**：
> 1. 下载本仓库 [`releases/bt_anti_headless.zip`](releases/bt_anti_headless.zip)（或官网高速源 [`bt_anti_headless.tar.gz`](https://auth.srzxkj.com/downloads/bt_anti_headless.tar.gz)）；
> 2. 打开宝塔面板 → **软件商店 → 第三方应用 → 导入插件** 上传压缩包；
> 3. 点击安装后打开插件，自动开启大窗口控制台！

---

### 方式二：无宝塔 Linux 服务器 · 独立 WAF 网关一键部署
适用于纯净 Ubuntu / Debian / CentOS / RockyLinux 服务器反向代理保护任意后端服务（Java / Go / Node / PHP / Docker）：

```bash
curl -fsSL https://auth.srzxkj.com/downloads/install_standalone_linux.sh | bash
```

---

### 方式三：Windows Server / Win10 / Win11 · 免安装双击即用
1. 前往 [**官方下载中心**](https://auth.srzxkj.com/#downloads) 下载 `StandaloneWAF_Windows_Full_v3.0.zip`（内置完整 OpenResty-Win64 运行时，零环境依赖）；
2. 解压到任意目录（如 `D:\StandaloneWAF`），右键以管理员身份运行 `start_waf.bat`；
3. 浏览器访问 `http://127.0.0.1:9588` 即可进入可视化防火墙中控台（自动联动 Windows Defender 系统防火墙封禁恶意 IP）。

---

## 🧩 强大的可视化自定义规则引擎（自动选站 + 25 维特征 + 多条件 AND）

打开控制台 **【自定义规则 → + 新增自定义规则】**，无需手写一行 Lua 代码：
- **生效站点自动同步**：自动读取宝塔面板下全部站点域名，支持 `🌐 全部站点 (*)`、`📌 单选指定站点`、`☑️ 多选勾选多个站点`；
- **四大类 25 项匹配字段**：
  1. **URL 与参数**：`完整 URL`、`纯请求路径`、`URL 文件后缀名 (如 sql/zip/php)`、`Query 参数串`
  2. **HTTP 请求头**：`User-Agent`、`Referer`、`Cookie`、`Host`、`Origin`、`Accept-Language`、`Accept`、`Content-Type`、`X-Forwarded-For`、**`自定义任意请求头 (如 X-Api-Key / Sec-Fetch-Dest)`**
  3. **方法协议与请求体**：`HTTP 请求方法`、`POST 请求体内容 (自动URL解码)`、`Content-Length 字节长度`、`访问协议 (http/https)`、`HTTP 协议版本 (如 HTTP/1.0)`
  4. **IP 归属与机房属性**：`客户端真实 IP / CIDR 网段`、`国内外大区 (中国/海外)`、`细分国家地区`、`国内省份`、`是否云服务器/IDC机房/代理IP (1=是, 0=否)`、`是否已过真机验证`
- 仓库 [`examples/custom_rules_templates.json`](examples/custom_rules_templates.json) 内已附赠 **支付异步回调放行、苹果CMS防盗采、弹幕接口防空Referer、屏蔽AI训练爬虫** 等 8 套实战模板！

---

## 🎁 免费体验与商业授权版本对比

- **30 天免费全功能企业专业版试用（免绑卡、零门槛）**：安装完成后，点击控制台右上角 **【🎁 免费试用 30 天】**（或前往官网一键领取），秒级自动签发 **30 天企业专业版** RSA-2048 授权证书。
- **试用到期后可永久免费继续使用（不锁站、不中断业务）**：30 天企业专业版试用到期后，系统不会停机或阻断正常网站，**自动平滑降级为永久免费版继续使用**，持续免费保留：**基础 OWASP 防黑（SQLi/XSS/扫描/上传/恶意 UA）+ 常规 CC 防御 + 基础无头拦截 + 黑白名单管理 + 概览基础统计与防护事件日志**；如需地域/IDC 封锁、轻量监控报表、内核 `ipset` 丢包、抗 DDoS、防篡改或集群协同，随时按需升级即可。
- 🌐 **官方授权商城与自助换绑中心**：[https://auth.srzxkj.com](https://auth.srzxkj.com)（支持支付宝 / 微信扫码及 USDT-TRC20 全自动秒发卡与自助换绑 IP）

| 功能模块 | 🟢 单机基础版 (`¥9.9/月 · ¥79/年`) | 🔵 企业专业版 (`¥29/月 · ¥229/年`，推荐) | 🟣 集群旗舰版 (`¥99/月 · ¥799/年`) |
| :--- | :---: | :---: | :---: |
| **授权节点 / 自助换绑** | 1 台（不限站点）· 3 次换绑 | 1 台（不限站点）· 6 次换绑 | **最多 10 台**（不限站点）· 20 次换绑 |
| **OWASP 防黑 + 常规 CC + 防恶意解析一键加固** | ✅ | ✅ | ✅ |
| **省市精细地域 + 禁 IDC 机房库 + 三大 IP 库自动更新** | ✅ | ✅ | ✅ |
| **代理攻击一键应急模式 + 紧急五秒盾** | ✅ | ✅（含内核 ipset 丢包） | ✅（全集群联动应急） |
| **轻量网站监控报表（6大模块）+ SOC 态势大屏** | ✅ | ✅ | ✅ |
| **后台口令安全锁 + 多渠道告警(TG/企微/飞书/钉钉) + 周月报** | ✅ | ✅ | ✅ |
| **Linux 内核级 `ipset` 网卡直丢 + 444/503 三档自动封 IP + CPU/负载深度根因诊断** | — | ✅ **企业版专属** | ✅（全集群黑名单同步） |
| **深度反爬套件（TLS 指纹 / FCrDNS 真蜘蛛验真 / 空来路深层滑块 / 防盗链 / 慢爬反制）** | — | ✅ **企业版专属** | ✅（全网真蜘蛛协同） |
| **抗 DDoS 护盾（L4/L7）+ 网页防篡改自愈中心 + 轻量级自我学习引擎** | — | ✅ **企业版专属** | ✅ |
| **多节点 Master-Agent 集群中控（策略/规则/封禁池秒级全网同步）** | — | — | ✅ **旗舰版独享** |
| **政企内网隔离免心跳永久离线证书（RSA-2048）** | — | — | ✅ **旗舰版独享** |

---

## 🔥 实战攻防专栏与核心技术详解（深层直达）

- 🛡️ [无头浏览器与硬件探针识别原理（Playwright / Puppeteer / Selenium 专杀）](https://auth.srzxkj.com/docs/anti-headless.html)
- ⚡ [自适应 CC 限流、紧急五秒盾与高负载一键应急防护](https://auth.srzxkj.com/docs/cc-shield.html) · [高负载应急与 ipset 内核丢包详解](https://auth.srzxkj.com/docs/auto-emergency-ipset.html)
- 🔥 [宝塔服务器被 CC 攻击 CPU 100% 怎么办？5 步应急止血与自动防护方案](https://auth.srzxkj.com/articles/bt-cc-attack-cpu-100.html)
- 🤖 [Nginx / OpenResty 如何精准拦截 HeadlessChrome 与高匿代理采集爬虫](https://auth.srzxkj.com/articles/nginx-block-headless-browser.html)
- 🚀 [Linux 内核 ipset 0-CPU 网卡直丢抗大并发 CC 攻击实战](https://auth.srzxkj.com/articles/ipset-kernel-drop-cc.html)
- 🕷️ [SEO 真蜘蛛 FCrDNS 双向验真放行与伪造假蜘蛛识破防误杀指南](https://auth.srzxkj.com/articles/spider-whitelist-anti-fake-bot.html)
- 📚 [查看全部实战技术专栏与排障案例](https://auth.srzxkj.com/articles/index.html)

---

## 📘 完整 15 章全功能在线图文手册

每个功能模块均配有独立详解页面与排障指南，点击直达：

| 章节 | 文档页面 | 章节 | 文档页面 |
| :--- | :--- | :--- | :--- |
| **01** | [产品总览与 20 层检测流水线](https://auth.srzxkj.com/docs/index.html) | **09** | [自适应 CC 限流与紧急五秒盾](https://auth.srzxkj.com/docs/cc-shield.html) |
| **02** | [下载与三端安装部署指南](https://auth.srzxkj.com/docs/install.html) · [🐳 Docker 完整安装与使用教程](https://auth.srzxkj.com/docs/docker-install.html) | **10** | [地区限制、禁IDC机房与真假蜘蛛](https://auth.srzxkj.com/docs/geo-idc-spider.html) |
| **03** | [30天免费试用、到期续用与商业授权](https://auth.srzxkj.com/docs/license.html) | **11** | [隐形蜜罐防采集、防盗链与脱敏](https://auth.srzxkj.com/docs/anti-scrape-hotlink.html) |
| **04** | [概览大盘与攻击报表环形图](https://auth.srzxkj.com/docs/overview-report.html) | **12** | [黑白名单、封禁池与 ipset 内核丢包](https://auth.srzxkj.com/docs/lists-banpool.html) |
| **05** | [网站防护矩阵与单站独立策略](https://auth.srzxkj.com/docs/site-protection.html) | **13** | [25维自定义规则语法与 8 大实战模板](https://auth.srzxkj.com/docs/custom-rules.html) |
| **06** | [防护事件检索与 HTTP 报文取证](https://auth.srzxkj.com/docs/events-logs.html) | **14** | [多机主从集群同步、告警与 IP 库更新](https://auth.srzxkj.com/docs/cluster-alert-ipdb.html) |
| **07** | [无头浏览器与硬件探针识别原理](https://auth.srzxkj.com/docs/anti-headless.html) | **15** | [后台路径前置密码锁与常见排障 FAQ](https://auth.srzxkj.com/docs/admin-lock-faq.html) |
| **08** | [OWASP 漏洞防护引擎详解](https://auth.srzxkj.com/docs/owasp-waf.html) | — | [📦 前往官方安装包下载中心](https://auth.srzxkj.com/#downloads) |

---

<div align="center">
  如果本项目帮您的服务器挡住了恶意采集与 CC 攻击，欢迎点亮右上角 <b>⭐ Star</b> 支持持续迭代！
</div>
