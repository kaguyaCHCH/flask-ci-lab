# Используем официальный Python-образ
FROM python:3.11-slim

# Рабочая директория в контейнере
WORKDIR /app

# Копируем файлы проекта
COPY . .

# Устанавливаем зависимости
RUN pip install --no-cache-dir -r requirements.txt

# Открываем порт
EXPOSE 5000

# Команда запуска Flask-приложения
CMD ["python", "app.py"]
