# 🌹 بوت خلود — Khulood Discord Bot

بوت ديسكورد تفاعلي يدلع اسم **خلود** باللهجة السعودية واللبنانية، أخلاقي ورومانسي 100% 💕

## ✨ المميزات

- 🇸🇦 دلع سعودي أصيل
- 🇱🇧 دلع لبناني رومانسي
- 💕 غزل رومانسي (سعودي + لبناني)
- 💎 مدح وثناء
- 😏 كشري خفيف (أخلاقي)
- 🤖 تفاعل تلقائي لما أحد يكتب "بوت قيرل" أو يذكر "خلود"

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

### 3️⃣ الرفع على Railway

1. ارفع كل ملفات المشروع على **GitHub**:
   - `bot.py`
   - `requirements.txt`
   - `Procfile`
   - `runtime.txt`
   - `.gitignore`
   - ❌ **لا ترفع ملف `.env`** (الأمان!)

2. ادخل على [Railway](https://railway.app/)
3. اضغط **New Project → Deploy from GitHub**
4. اختر الـ repository بتاع البوت
5. بعد ما يفتح المشروع، روح لقسم **Variables** وحط:
   - `DISCORD_TOKEN` = التوكن اللي نسخته من Discord
   - `BOT_PREFIX` = `!` (أو الرمز اللي تبيه)
6. روح لـ **Settings → Deploy**
   - تأكد إن **Start Command** فاضي أو مكتوب: `python bot.py`

### 4️⃣ تشغيل مستمر (مهم!)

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

- **Python 3.11**
- **discord.py 2.3+**
- **python-dotenv** لإدارة المتغيرات

## 📁 هيكل المشروع

```
khulood-bot/
├── bot.py              # الكود الرئيسي
├── requirements.txt    # المكتبات
├── Procfile            # إعدادات Railway
├── runtime.txt         # إصدار Python
├── .env.example        # مثال للمتغيرات
├── .gitignore          # ملفات يتجاهلها Git
└── README.md           # هذا الملف
```

## ⚖️ الرخصة

مشروع شخصي — استخدمه براحتك 💕

---

صنع بحب لخلود 🌹
