# اختيار نظام تشغيل خفيف بايثون
FROM python:3.10-slim

# تحديد مجلد العمل داخل السيرفر
WORKDIR /app

# نسخ جميع ملفاتك (بما فيها app.py) إلى السيرفر
COPY . .

# تثبيت المكتبات اللازمة لتجنب أخطاء الاستيراد
RUN pip install --no-cache-dir python-telegram-bot requests

# الأمر النهائي لتشغيل البوت
CMD ["python", "app.py"]
