FROM python:3.12-slim

WORKDIR /app

# نسخ المكتبات أولاً (caching)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# نسخ باقي الملفات
COPY . .

# تشغيل البوت
CMD ["python", "bot.py"]
