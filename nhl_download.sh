#!/bin/bash


# Конфигурация
PLAYLIST_URL="https://vk.com/video/playlist/-41593209_16"
DOWNLOAD_DIR="~/runtipi/media/downloads/torrents/movies"
COOKIES_FILE="cookies.txt"
USER_AGENT="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.36"

# Переходим в рабочую директорию
cd "$DOWNLOAD_DIR" || exit

echo "--- Запуск загрузки НХЛ за $(date +%Y-%m-%d) ---"

# Запуск yt-dlp
yt-dlp \
    --dateafter $(date +%Y%m%d) \
    --cookies "$COOKIES_FILE" \
    --user-agent "$USER_AGENT" \
    --referer "https://vk.com/" \
    --part \
    --embed-chapters \
    -f "hls-6040/bestvideo+bestaudio/best" \
    --merge-output-format mp4 \
    -o "%(title)s.%(ext)s" \
    "$PLAYLIST_URL"

echo "--- Загрузка завершена ---"
