#!/usr/bin/env bash
# caption-termux.sh — caption Bahasa Indonesia offline di Termux
# Alur: video -> audio -> whisper.cpp -> SRT -> ffmpeg burn caption + reframe 9:16
# Pakai: bash caption-termux.sh video.mp4
# Prasyarat: pkg install ffmpeg git cmake clang ; model whisper small terunduh
set -euo pipefail

VIDEO="${1:?Pakai: bash caption-termux.sh video.mp4}"
BASE="${VIDEO%.*}"
MODEL="${WHISPER_MODEL:-$HOME/whisper.cpp/models/ggml-small.bin}"
WHISPER_BIN="${WHISPER_BIN:-$HOME/whisper.cpp/build/bin/whisper-cli}"

if [ ! -f "$MODEL" ]; then
  echo "Model tidak ditemukan: $MODEL"
  echo "Unduh model small dulu:"
  echo "  cd ~/whisper.cpp && bash ./models/download-ggml-model.sh small"
  exit 1
fi

echo "[1/4] Ekstrak audio 16kHz mono..."
ffmpeg -y -i "$VIDEO" -vn -ar 16000 -ac 1 "$BASE.wav" >/dev/null 2>&1

echo "[2/4] Transkripsi Bahasa Indonesia (offline)..."
"$WHISPER_BIN" -m "$MODEL" -l id -osrt -of "$BASE-caption" "$BASE.wav" >/dev/null 2>&1

echo "[3/4] Bakar caption + reframe 9:16..."
ffmpeg -y -i "$VIDEO" \
  -vf "scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,subtitles=$BASE-caption.srt:force_style='FontSize=22,PrimaryColour=&HFFFFFF,OutlineColour=&H000000,Outline=2,Alignment=2,MarginV=60'" \
  -c:a copy "$BASE-final.mp4" >/dev/null 2>&1

echo "[4/4] Selesai."
echo "SRT    : $BASE-caption.srt"
echo "Video  : $BASE-final.mp4"
echo "Periksa SRT-nya dulu (nama/angka sering meleset), edit bila perlu, lalu jalankan lagi."
