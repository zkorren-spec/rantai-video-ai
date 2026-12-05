---
name: caption-id
description: Buat caption Bahasa Indonesia dari video (transkripsi whisper, perbaiki kata meleset, bakar caption 9:16). Pakai saat user minta caption/subtitle video, terutama Bahasa Indonesia.
---

# Caption ID

Tujuan: video final 9:16 dengan caption Bahasa Indonesia yang akurat dan enak ditonton tanpa suara.

## Langkah

1. Ekstrak audio 16kHz mono dari video (ffmpeg).
2. Transkripsi dengan whisper (whisper.cpp model small untuk offline/Termux; model lebih besar bila mesin sanggup). Bahasa: `id`.
3. Perbaiki hasil transkripsi dari konteks: nama produk, angka, istilah asing, dan kata serapan adalah titik salah paling sering. Jangan ubah isi omongan, hanya betulkan salah dengar.
4. Bentuk caption kata-per-kata (word-synced) bila memungkinkan; maksimal 2 baris, font besar, kontras tinggi.
5. Bakar caption ke video dan reframe ke 1080x1920 dengan ffmpeg. Skrip siap jalan: `05-edit-caption/caption-termux.sh` di repo rantai-video-ai.
6. Serahkan SRT dan video final. Sebutkan kata yang kamu ragukan agar user memeriksa.

## Aturan

- Caption CapCut mobile tidak bisa import SRT; membakar caption lewat ffmpeg adalah jalur yang benar untuk HP.
- Jangan mengarang kata yang tidak terdengar. Tandai bagian tidak jelas dengan [tidak jelas].
