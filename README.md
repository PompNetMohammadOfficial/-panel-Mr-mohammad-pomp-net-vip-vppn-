<div align="center">

<img src="./banner.svg" alt="POMP NET MOHAMMAD" width="100%"/>

<img src="./emblem.svg" alt="POMP NET MOHAMMAD heartbeat emblem" width="150"/>

# POMP NET MOHAMMAD

**NETWORK · AUTOMATION · DIGITAL ENGINEERING**

فراتر از اتصال؛ مهندسیِ تجربه‌های دیجیتال

[![Telegram](https://img.shields.io/badge/Telegram-@pompnet-229ED9?style=for-the-badge&logo=telegram)](https://t.me/pompnet)
[![License](https://img.shields.io/badge/License-GPL--3.0-8057ff?style=for-the-badge)](./LICENSE)

</div>

## معرفی

نسخهٔ POMP NET MOHAMMAD از پنل چندپروتکلی Xray با رابط اختصاصی، صفحهٔ ورود برندشده، داشبورد و صفحهٔ اشتراک فارسی/RTL و استقرار Docker ساخته شده است.

## امکانات اصلی

- مدیریت کاربران و Inboundها و آمار مصرف
- پشتیبانی هسته از VLESS، VMess، Trojan، Shadowsocks و ترنسپورت‌های پشتیبانی‌شده در نسخهٔ هسته
- QR و لینک‌های اشتراک از قابلیت‌های خود پنل
- خروجی‌های Subscription، JSON و Clash
- مسیرهای جدید ارتباطی: `/pomp-ws` و `/pomp-xhttp`
- مسیرهای قدیمی `/jinx` و `/jinx-x` به‌عنوان alias سازگاری حفظ شده‌اند تا کانفیگ‌های قبلی بی‌دلیل از کار نیفتند
- رابط تیرهٔ مشکی، آبی و بنفش با نشان ضربان قلب POMP NET
- ذخیره‌سازی SQLite در مسیر `/etc/x-ui`

## اجرای Docker / Railway

1. مخزن را از GitHub متصل کن و Dockerfile را به‌عنوان روش Build نگه دار.
2. یک Volume دائمی به مسیر `/etc/x-ui` متصل کن؛ بدون Volume دائمی، حفظ دیتابیس بین استقرارها تضمین نمی‌شود.
3. پورت عمومی سرویس باید از متغیر `PORT` به برنامه برسد.
4. برای نصب تازه، متغیرهای `XUI_USERNAME` و `XUI_PASSWORD` را تنظیم کن. اگر رمز تعیین نشود، رمز تصادفی برای اولین راه‌اندازی ساخته و فقط همان بار در لاگ چاپ می‌شود.
5. برای ورود از آدرس ریشه استفاده کن؛ مسیر ریشه به صفحهٔ ورود اختصاصی پنل هدایت می‌شود.

## حفاظت از داده‌ها

- پیش از اجرای migration، از دیتابیس موجود نسخهٔ پشتیبان SQLite ساخته می‌شود.
- سلامت نسخهٔ پشتیبان و دیتابیس پس از migration بررسی می‌شود.
- در صورت شکست backup، integrity check یا migration، فرایند راه‌اندازی متوقف می‌شود؛ دیتابیس خراب به‌صورت خودکار جایگزین یا پاک نمی‌شود.
- تنظیمات و کاربران قبلی نباید با ساخت Inboundهای پیش‌فرض دوباره‌نویسی شوند؛ seed فقط وقتی انجام می‌شود که هیچ‌یک از تگ‌های قبلی یا جدید وجود نداشته باشند.
- نسخهٔ پشتیبان و حفظ داده فقط پس از تست واقعی با Volume قبلی قابل تأیید نهایی است.

## نسخهٔ هسته و مجوز

Dockerfile در زمان Build نسخهٔ `v2.9.4` از هستهٔ upstream را دریافت می‌کند؛ کد هسته در این مخزن vendored نشده است. فایل‌های مجوز و اعلان‌های حقوقی همراه پروژه نگه داشته شده‌اند.

این توزیع تحت GPL-3.0 است. فایل‌های `LICENSE` و `NOTICE` باید همراه نسخه‌های بازنشرشده حفظ شوند. انتساب قانونیِ مبدأ در NOTICE نگه داشته شده و جزو برند نمایشی پنل نیست.

## ارتباط

کانال رسمی POMP NET: [@pompnet](https://t.me/pompnet)

---

**کدنویسی و توسعه توسط تیم POMP NET MOHAMMAD**
