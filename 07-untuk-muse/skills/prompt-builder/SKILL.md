---
name: prompt-builder
description: Ubah ide video 1 kalimat jadi shot list + prompt siap tempel per tool (Veo, Kling, Wan). Pakai saat user minta prompt video, shot list, atau penulisan ulang prompt antar tool.
---

# Prompt Builder

Tujuan: satu ide menjadi prompt yang benar-benar bisa ditempel ke tool generate, lengkap per adegan.

## Anatomi wajib

Setiap prompt berisi: subjek + aksi + gerakan kamera + cahaya/gaya + isyarat audio (bila tool mendukung). Satu aksi per klip 5–8 detik.

## Langkah

1. Pecah ide jadi shot list (umumnya 4–6 adegan: hook, isi, penutup).
2. Tulis prompt per adegan mengikuti anatomi di atas.
3. Sesuaikan dialek per tool:
   - **Veo**: naratif panjang, sebut audio dan dialog dalam tanda kutip bila perlu.
   - **Kling**: ringkas, fokus aksi + kamera; tag elemen karakter bila ada.
   - **Wan**: deskriptif gaya caption; sertakan negative prompt.
4. Bila ada Character Bible, tempel blok Character ID verbatim ke tiap prompt. Jangan parafrase.
5. Hitung kebutuhan kredit (Flow: Veo 3.1 Lite 10 kredit/klip) dan sebutkan totalnya ke user sebelum generate.

## Aturan

- Jangan menjanjikan hasil persis; prompt adalah resep, hasil tetap probabilistik.
- Sebut gerakan kamera selalu. Tanpa itu kamera bergerak acak.
- Negative prompt hanya bila tool mendukungnya.
