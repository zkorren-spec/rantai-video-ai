# 03 — Generate video gratis

Ini bab inti jalur gratis dari HP. Semua tool di tabel pertama jalan di browser HP tanpa kartu kredit.

## Jalur HP + gratis

| Tool | Gratisnya | Batas yang harus diketahui | Terakhir dicek |
|---|---|---|---|
| Google Flow | 50 kredit/hari untuk semua akun Google | Veo 3.1 Lite = 10 kredit/klip, jadi ±5 klip/hari 720p. Kredit tidak rollover ke hari berikutnya. Generate gratis bisa macet di jam sibuk ±14:00–17:00 UTC (21:00–00:00 WIB) | 5 Des 2026 |
| Kling | 66 kredit/hari | Kredit kedaluwarsa 24 jam, hasil ada watermark, tanpa hak komersial di tier gratis. Buat komersial perlu paket berbayar (Standard $10/bln) | 5 Des 2026 |
| Dreamina | Saldo gratis harian (terbesar di kelasnya) | Cek saldo hariannya di aplikasi | 5 Des 2026 |
| Pika | Tier gratis | Satu-satunya free tanpa watermark, dengan catatan ketentuan di situsnya | 5 Des 2026 |
| PixVerse | 30 kredit/hari | 540p, watermark | 5 Des 2026 |

Berbayar (ditandai, bukan jalur utama): Google AI Plus $4,99/bln, AI Pro $19,99/bln, Ultra $99,99–199,99/bln. Kling Standard $10/bln, Pro $37/bln. Panduan ini tidak mengharuskan satu pun.

### Resep Flow: 5 klip sehari

1. Buka Google Flow di browser HP, masuk dengan akun Google.
2. Buat proyek baru, pilih model Veo 3.1 Lite (10 kredit/klip).
3. Tempel prompt dari bab 02, satu adegan per generate.
4. Lima klip = satu video utuh (hook + 3 shot isi + penutup). Rencanakan shot list sebelum generate, kredit tidak kembali.
5. Hindari jam 21:00–00:00 WIB kalau antrean macet; pagi hari biasanya lebih lancar.
6. Unduh klipnya, lanjut ke bab 05 buat digabung.

Catatan lineup: Veo 3.1 Fast/Quality pensiun dari Flow pada 5 Des 2026. Gemini Omni Flash 1.2 juga tersedia di Flow (1 kredit/detik di 360p, 3 kredit/detik di 720p) buat klip murah.

## Suara gratis: Edge TTS

Voiceover Bahasa Indonesia tanpa API key, tanpa akun, tanpa kartu:

- `id-ID-ArdiNeural` — pria Indonesia
- `id-ID-GadisNeural` — wanita Indonesia
- `jv-ID` — Jawa, `su-ID` — Sunda

Cara pakai lewat paket Python `edge-tts` (jalan di Termux maupun di agen Muse):

```bash
pip install edge-tts
edge-tts --voice id-ID-GadisNeural --text "Halo, ini contoh suara." --write-media suara.mp3
```

**Peringatan lisensi:** Edge TTS memakai layanan internal Microsoft tanpa SLA resmi, dan status lisensi komersialnya tidak jelas. Buat konten pribadi dan belajar aman dipakai; buat konten komersial berskala, pertimbangkan suara dari layanan berlisensi jelas. Panduan ini menandainya apa adanya.

## Jalur PC/VPS (bukan HP)

**MoneyPrinterTurbo** (147.578★, MIT): topik → skrip, footage stok, voiceover Edge TTS, subtitle, render HD. Jalan di mesin 4 core/4GB RAM tanpa GPU, tapi itu mesin PC/VPS, bukan HP. Cocok buat video faceless massal kalau kamu punya PC atau VPS murah. Ditandai sebagai jalur lanjutan, bukan jalur HP.

## Bab lanjutan: GPU lokal (perlu PC/GPU)

Ditandai jelas: bagian ini butuh PC dengan GPU, bukan HP.

- **Wan 2.2** (Apache-2.0): model video open-source; varian TI2V-5B jalan di GPU 8–16GB dengan kuantisasi di ComfyUI.
- **FramePack**: video 60 detik di GPU laptop Nvidia 6GB, paket 1-klik Windows.
- **ComfyUI**: antarmuka node buat menjalankan model lokal di atas.

Kalau kamu cuma punya HP, lewati bagian ini. Jalur Flow/Kling di atas sudah cukup buat mulai.

Terakhir dicek: 5 Des 2026.
