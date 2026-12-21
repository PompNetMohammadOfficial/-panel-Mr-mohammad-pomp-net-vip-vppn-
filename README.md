<div align="center">

<img src="./pompnet-mohammad-banner.svg" alt="POMP NET MOHAMMAD" width="100%"/>

<img src="./pompnet-mohammad-emblem.svg" alt="POMP NET emblem" width="160"/>

<a href="https://t.me/pompnet"><img src="https://readme-typing-svg.demolab.com?font=Vazirmatn&weight=700&size=26&duration=2800&pause=700&color=00F0FF&center=true&vCenter=true&width=800&height=50&lines=%E2%9A%A1+POMP+NET+MOHAMMAD+%E2%80%94+Fast.+Free.+Secure.;POMP NET+never+sleeps.+Your+connection+never+drops.;POMP+NET+MOHAMMAD+%C2%B7+One-click+deployment;VLESS+WS+%2Fpomp-ws+%C2%B7+XHTTP+%2Fpomp-xhttp;Join+%40pompnet+on+Telegram+%F0%9F%9A%80" alt="Typing SVG"/></a>

<a href="https://t.me/pompnet"><img src="https://readme-typing-svg.demolab.com?font=Vazirmatn&weight=700&size=26&duration=2800&pause=700&color=FF00E0&center=true&vCenter=true&width=800&height=50&lines=POMP+NET+MOHAMMAD+%E2%80%94+%D8%B3%D8%B1%DB%8C%D8%B9%D8%8C+%D8%B1%D8%A7%DB%8C%DA%AF%D8%A7%D9%86%D8%8C+%D8%A7%D9%85%D9%86;%D9%BE%D9%86%D9%84+%D9%88+%DA%A9%D8%A7%D9%86%D9%81%DB%8C%DA%AF+%D8%B1%D8%A7%DB%8C%DA%AF%D8%A7%D9%86+%D8%AF%D8%B1+%40pompnet" alt="Typing SVG FA"/></a>

[![Telegram](https://img.shields.io/badge/JOIN_TELEGRAM-@pompnet-26A5E4?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/pompnet)
[![Railway](https://img.shields.io/badge/Deploy-Railway-0B0D0E?style=for-the-badge&logo=railway&logoColor=white)](https://railway.com/new)
[![Xray](https://img.shields.io/badge/Xray-VLESS_WS_%7C_XHTTP-7C3AED?style=for-the-badge)](https://github.com/XTLS/Xray-core)
[![Caddy](https://img.shields.io/badge/Caddy-reverse_proxy-1F88C0?style=for-the-badge&logo=caddy&logoColor=white)](https://caddyserver.com)
[![License](https://img.shields.io/badge/License-GPL--3.0-00F0FF?style=for-the-badge)](LICENSE)

<br/>

<a href="https://t.me/pompnet"><img src="https://readme-typing-svg.demolab.com?font=Vazirmatn&weight=700&size=26&duration=2800&pause=700&color=FFD400&center=true&vCenter=true&width=900&height=60&size=24&lines=%F0%9F%91%89+For+more+panels%2C+free+panels+%26+configs+%E2%80%94+join+%40pompnet;%D8%A8%D8%B1%D8%A7%DB%8C+%D9%BE%D9%86%D9%84%E2%80%8C%D9%87%D8%A7%DB%8C+%D8%A8%DB%8C%D8%B4%D8%AA%D8%B1+%D9%88+%DA%A9%D8%A7%D9%86%D9%81%DB%8C%DA%AF+%D8%B1%D8%A7%DB%8C%DA%AF%D8%A7%D9%86+%D8%A8%D9%BE%DB%8C%D9%88%D9%86%D8%AF%DB%8C%D8%AF+%F0%9F%91%89+%40pompnet" alt="CTA"/></a>

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/new)

<img src="./pompnet-mohammad-divider.svg" width="100%"/>

</div>

<div dir="rtl">

## 🦄 داستان POMP NET

**POMP NET MOHAMMAD** فقط یک پنل نیست؛ یک هویت است. کانالی برای اتصال **سریع، رایگان و امن** — جایی که پنل‌ها، کانفیگ‌ها و آموزش‌ها بی‌وقفه منتشر می‌شوند. پمپ نت همیشه آنلاین است ⚡ و این ریپو، همان قدرت را با یک کلیک روی Railway برای شما بالا می‌آورد: پنل اختصاصی POMP NET MOHAMMAD با رابط برندشده، پراکسی امن و اینباندهای آماده.

> 📢 **برای پنل‌های بیشتر، کانفیگ و پنل‌های رایگان، همین حالا به کانال ما بپیوندید 👉 [@pompnet](https://t.me/pompnet)**

<p align="center"><img src="./h-features.svg" width="80%"/></p>

- 🚀 دیپلوی یک‌کلیکی روی Railway (Dockerfile خودکار شناسایی می‌شود)
- 🔷 اینباند **@pompnet**: ‏VLESS + WebSocket روی مسیر `/pomp-ws` (اصلی)
- 🔶 اینباند **@pompnet XHTTP**: ‏VLESS + XHTTP روی مسیر `/pomp-xhttp`، حالت auto
- 👤 کلاینت پیش‌فرض (`pompnet` / `pompnet-x`) با UUID تصادفی و subId مشترک
- 🔗 سابسکریپشن خودکار: `https://<دامنه>/sub/<subId>`
- 🔒 TLS توسط Railway؛ sniffing ‏(http,tls,quic)، tcpFastOpen/tcpNoDelay فعال، لاگ warning
- 🎨 بنر اختصاصی کانال POMP NET MOHAMMAD داخل پنل

<p align="center"><img src="./h-routes.svg" width="80%"/></p>

همه روی یک پورت (`$PORT`):

| مسیر | مقصد |
|---|---|
| `/pomp-ws` | Xray ‏WebSocket |
| `/pomp-xhttp` | Xray ‏XHTTP |
| `/sub/` ، `/json/` ، `/clash/` | سرور سابسکریپشن |
| بقیه | پنل اختصاصی POMP NET MOHAMMAD |

<p align="center"><img src="./h-setup.svg" width="80%"/></p>

1. یک ریپازیتوری گیت‌هاب بسازید و همهٔ فایل‌های پروژه را در ریشهٔ آن قرار دهید.
2. در Railway: ‏New Project ← Deploy from GitHub repo ← همین ریپو.
3. در Settings ← Networking روی **Generate Domain** بزنید (پورت را خالی بگذارید؛ برنامه روی `$PORT` گوش می‌دهد).
4. یک **Volume** بسازید و به `/etc/x-ui` متصل کنید تا دیتابیس پاک نشود.
5. (توصیه‌شده) متغیرهای `XUI_USERNAME` و `XUI_PASSWORD` را تنظیم کنید.
6. منطقه را روی **EU West** بگذارید.
7. ورود: `https://<دامنه>.up.railway.app/`

<p align="center"><img src="./h-subscription.svg" width="80%"/></p>

- در لاگ دیپلوی Railway: `==> Panel: ... Sub: https://.../sub/xxxx`
- یا در پنل: Inbounds ← کلاینت pompnet ← آیکون QR/اطلاعات

<p align="center"><img src="./h-security.svg" width="80%"/></p>

> [!WARNING]
> در نصب تازه، رمز قوی و تصادفی ساخته می‌شود و فقط یک‌بار در لاگ راه‌اندازی نمایش داده می‌شود. برای تعیین رمز دلخواه، متغیرهای `XUI_USERNAME` و `XUI_PASSWORD` را تنظیم کنید. اطلاعات ورود دیتابیس موجود حفظ می‌شود، مگر اینکه صریحاً بازنویسی کنید.

> [!NOTE]
> Railway فقط یک پورت HTTP عمومی می‌دهد؛ اینباند جدید فقط از طریق WS/XHTTP و مسیر تعریف‌شده در Caddyfile قابل دسترسی است.

</div>

<p align="center"><img src="./pompnet-mohammad-divider.svg" width="100%"/></p>

## 🦄 The POMP NET Story

**POMP NET MOHAMMAD** isn't just a panel — it's an identity. A Telegram channel for **fast, free and secure** connections, dropping panels, configs and guides nonstop. POMP NET never sleeps ⚡ — and this repo brings that power to Railway in one click: the POMP NET MOHAMMAD branded control panel, Caddy reverse proxy and ready-made inbounds.

> 📢 **For more panels and free panels & configs, join our channel 👉 [@pompnet](https://t.me/pompnet)**

<p align="center"><img src="./h-features.svg" width="80%"/></p>

- 🚀 One-click Railway deploy (Dockerfile auto-detected)
- 🔷 **@pompnet** inbound: VLESS + WebSocket on `/pomp-ws` (primary)
- 🔶 **@pompnet XHTTP** inbound: VLESS + XHTTP on `/pomp-xhttp`, mode auto
- 👤 Default client (`pompnet` / `pompnet-x`) with random UUID and shared subId
- 🔗 Auto subscription: `https://<domain>/sub/<subId>`
- 🔒 TLS handled by Railway; sniffing (http,tls,quic), tcpFastOpen/tcpNoDelay, warning-level logs
- 🎨 POMP NET MOHAMMAD channel banner inside the panel

<p align="center"><img src="./h-routes.svg" width="80%"/></p>

Everything on a single port (`$PORT`):

| Path | Target |
|---|---|
| `/pomp-ws` | Xray WebSocket |
| `/pomp-xhttp` | Xray XHTTP |
| `/sub/`, `/json/`, `/clash/` | Subscription server |
| everything else | POMP NET MOHAMMAD panel |

<p align="center"><img src="./h-setup.svg" width="80%"/></p>

1. Create a GitHub repo and put all project files in its root.
2. Railway: **New Project → Deploy from GitHub repo →** this repo.
3. Settings → Networking → **Generate Domain** (leave port empty; app listens on `$PORT`).
4. Add a **Volume** mounted at `/etc/x-ui` so the database survives redeploys.
5. (Recommended) set `XUI_USERNAME` and `XUI_PASSWORD`.
6. Pick region **EU West**.
7. Open `https://<domain>.up.railway.app/`

<p align="center"><img src="./h-subscription.svg" width="80%"/></p>

- In the Railway deploy log: `==> Panel: ... Sub: https://.../sub/xxxx`
- Or in the panel: Inbounds → client pompnet → QR/info icon

<p align="center"><img src="./h-security.svg" width="80%"/></p>

> [!WARNING]
> On a fresh install, a random strong password is generated and printed once in the startup logs. Set `XUI_USERNAME` and `XUI_PASSWORD` to provide your own credentials. Existing database credentials are preserved unless explicitly overridden.

<p align="center"><img src="./pompnet-mohammad-divider.svg" width="100%"/></p>

<div dir="rtl">

## © POMP NET MOHAMMAD — حق نشر

این توزیع با مجوز **GPL-3.0** منتشر می‌شود. متن مجوز و انتساب‌های الزامی اجزای متن‌باز در فایل‌های [LICENSE](LICENSE) و [NOTICE](NOTICE) نگهداری شده‌اند.
- استفاده، تغییر و بازنشر آزاد است ✅
- اما در هر فورک یا کپی باید **نام POMP NET MOHAMMAD، لینک کانال [t.me/pompnet](https://t.me/pompnet) و اعتبار (credit)** حفظ شود — این یک شرط افزوده طبق بند ۷(ب) GPL-3.0 برای بخش‌های افزودهٔ POMP NET MOHAMMAD است.
- حذف اعلان‌های حق نشر/مجوز یا فایل NOTICE با شرایط مجوز مغایر است.

</div>

## © POMP NET MOHAMMAD — Copyright

This distribution is released under **GPL-3.0**. Required third-party attribution is preserved in [LICENSE](LICENSE) and [NOTICE](NOTICE).
- You are free to use, modify and redistribute ✅
- Forks/copies must keep the **POMP NET MOHAMMAD name, the channel link [t.me/pompnet](https://t.me/pompnet) and the credit** — an additional attribution term under GPL-3.0 §7(b) covering the POMP NET MOHAMMAD additions.
- Removing copyright/license notices or the NOTICE file breaks the license's notice-preservation terms.

<div align="center">

<img src="./pompnet-mohammad-divider.svg" width="100%"/>

<img src="./pompnet-mohammad-join.svg" width="80%"/>

<img src="./pompnet-mohammad-emblem.svg" width="110"/>

### برای پنل‌های بیشتر، کانفیگ و پنل‌های رایگان، همین حالا به کانال ما بپیوندید 👉 [@pompnet](https://t.me/pompnet)
### For more panels and free panels & configs, join our channel 👉 [@pompnet](https://t.me/pompnet)

<a href="https://t.me/pompnet"><img src="https://img.shields.io/badge/%F0%9F%9A%80_JOIN_POMP_NET-t.me%2FSuper__POMP NET-26A5E4?style=for-the-badge&logo=telegram&logoColor=white" height="48"/></a>

<sub>© 2026 POMP NET MOHAMMAD · GPL-3.0 · Powered by open-source components · Made with ⚡ by POMP NET MOHAMMAD</sub>

</div>


<details>
<summary>Third-party legal attribution</summary>

Required third-party attribution and license notices are preserved in `NOTICE` and `LICENSE`.

The original Railway/Caddy deployment additions incorporated into this POMP NET MOHAMMAD distribution retain their required author credit: **Super Jinx — https://t.me/Super_Jinx**. This is a legal attribution only; the active product branding and user interface remain POMP NET MOHAMMAD.

</details>
