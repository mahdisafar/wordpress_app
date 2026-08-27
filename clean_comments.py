import os
import re

# الگوی کامنت‌های تک‌خطی و چندخطی دارای حروف فارسی
pattern = re.compile(r'//.*[\u0600-\u06FF].*|\/\*[\s\S]*?[\u0600-\u06FF][\s\S]*?\*\/')

for root, _, files in os.walk('lib'):
    for file in files:
        if file.endswith('.dart'):
            path = os.path.join(root, file)
            with open(path, 'r', encoding='utf-8') as f:
                content = f.read()
            
            cleaned = pattern.sub('', content)
            
            with open(path, 'w', encoding='utf-8') as f:
                f.write(cleaned)

print("تمام کامنت‌های فارسی از پوشه lib پاک شدند!")