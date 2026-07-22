# 🌹 بوت خلود — Khulood Discord Bot

بوت ديسكورد تفاعلي يدلع اسم **خلود** باللهجة السعودية واللبنانية، أخلاقي ورومانسي 100% 💕

## ✨ المميزات

- 🇸🇦 دلع سعودي أصيل
- 🇱🇧 دلع لبناني رومانسي
- 💕 غزل رومانسي (سعودي + لبناني)
- 💎 مدح وثناء
- 😏 كشري خفيف (أخلاقي)
- 🤖 يتفاعل تلقائياً لما أحد يكتب **"بات قيرلل"** — دلع عشوائي (نوع + لهجة)

## 📋 الأوامر

| الأمر | الوظيفة |
|------|---------|
| `!دلع` | دلع عشوائي من كل بنك |
| `!سعودي` | دلع سعودي |
| `!لبناني` | دلع لبناني |
| `!غزل` | غزل رومانسي |
| `!مدح` | مدح وثناء |
| `!كشري` | كشري خفيف أخلاقي |
| `!خلود <رسالة>` | رسالة مخصصة لخلود |
| `!مساعدة` | عرض كل الأوامر |

## 🚀 طريقة الرفع على Railway

### 1️⃣ إنشاء بوت في Discord

1. روح لـ [Discord Developer Portal](https://discord.com/developers/applications)
2. اضغط **New Application** وسمّه **خلود**
3. روح لقسم **Bot** واضغط **Add Bot**
4. فعّل **Message Content Intent** ⚠️ (مهم جداً)
5. انسخ الـ **Token** (هذا اللي راح تحطه في Railway)

### 2️⃣ دعوة البوت للسيرفر

1. روح لقسم **OAuth2 → URL Generator**
2. اختار **Scopes:** `bot`
3. اختار **Bot Permissions:** `Send Messages`, `Read Messages`, `Embed Links`
4. انسخ الرابط وافتحه وادعُ البوت لسيرفرك

### 3️⃣ الرفع على GitHub

ارفع كل الملفات على **GitHub** في repo جديد (ماعدا `.env`):

```
khulood-bot/
├── bot.py              # الكود الرئيسي
├── requirements.txt    # المكتبات
├── Dockerfile          # إعدادات Docker لـ Railway
├── railway.json        # إعدادات Railway
├── .dockerignore       # ملفات يتجاهلها Docker
├── .env.example        # مثال للمتغيرات
├── .gitignore          # ملفات يتجاهلها Git
└── README.md           # هذا الملف
```

### 4️⃣ الرفع على Railway

1. ادخل على [Railway](https://railway.app/)
2. اضغط **New Project → Deploy from GitHub**
3. اختر الـ repository بتاع البوت
4. Railway راح يكتشف `Dockerfile` ويبني البوت تلقائياً ✅
5. بعد ما يفتح المشروع، روح لقسم **Variables** وحط:
   - `DISCORD_TOKEN` = التوكن اللي نسخته من Discord
   - `BOT_PREFIX` = `!` (أو الرمز اللي تبيه)

### 5️⃣ تشغيل مستمر (مهم!)

عشان بوت الديسكورد ما يوقف، لازم تضيف **UptimeRobot** (مجاني):

1. ادخل [UptimeRobot](https://uptimerobot.com/) وسجّل
2. اضغط **Add New Monitor**
3. اختار **HTTP(s)**
4. في Railway ادخل على المشروع وافتح الـ **Domain** (Generate Domain)
5. انسخ الرابط وحطه في UptimeRobot
6. حط المونيتور يفحص كل 5 دقائق

⚠️ **ملاحظة مهمة:** Railway المجاني يعطيك 500 ساعة شهرياً. لمّا تخلص الساعات، ممكن يتحول لوضع السكون. UptimeRobot يخليه شغّال.

## 💻 تشغيل محلي (للتجربة)

```bash
# استنساخ المشروع
git clone <رابط-الـ-repo>
cd khulood-bot

# إنشاء بيئة افتراضية
python -m venv venv
source venv/bin/activate  # على ويندوز: venv\Scripts\activate

# تثبيت المكتبات
pip install -r requirements.txt

# إنشاء ملف .env
cp .env.example .env
# افتح .env وحط التوكن

# تشغيل البوت
python bot.py
```

## 🛠️ التقنيات المستخدمة

- **Python 3.12**
- **discord.py 2.3+**
- **python-dotenv** لإدارة المتغيرات
- **Docker** للنشر على Railway

## 🐳 ليش Dockerfile؟

استخدمنا **Dockerfile** بدل الإعدادات التلقائية لأن:
- ✅ يضمن نسخة Python صحيحة (3.12)
- ✅ ما يعتمد على إعدادات Railway الداخلية
- ✅ أسرع في البناء
- ✅ أسهل في التصحيح

## 📁 هيكل المشروع

```
khulood-bot/
├── bot.py              # الكود الرئيسي
├── requirements.txt    # المكتبات
├── Dockerfile          # ← بدل runtime.txt و Procfile
├── railway.json        # إعدادات Railway
├── .dockerignore       # يتجاهله Docker
├── .env.example        # مثال للمتغيرات
├── .gitignore          # يتجاهله Git
└── README.md           # هذا الملف
```

## ⚖️ الرخصة

مشروع شخصي — استخدمه براحتك 💕

---

صنع بحب لخلود 🌹
