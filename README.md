# RantaiVideo — Panduan Video AI Gratis dari HP: Ide → Posting

Panduan praktis bikin konten video AI dari HP, tanpa bayar, dari cari ide sampai siap posting. Ditulis buat kreator dan UMKM Indonesia yang cuma punya HP dan koneksi internet. Ada juga bab khusus buat agen Muse, jadi agen AI kamu bisa menjalankan rantai ini bersamamu.

Semua resep di panduan ini diuji jalurnya dan dicantumkan tanggal ceknya. Free tier berubah cepat, jadi kalau ada angka yang sudah tidak cocok, laporkan lewat [CONTRIBUTING](CONTRIBUTING.md) dan catatannya masuk ke [CHANGELOG-FREE-TIER](CHANGELOG-FREE-TIER.md).

## Peta rantai

```
01 Cari ide        TikTok Creative Center, search bar, Google Trends
      ↓
02 Prompt          anatomi prompt + perpustakaan siap salin
      ↓
03 Generate        Google Flow, Kling, Dreamina (gratis dari HP)
      ↓
04 Karakter        jaga wajah/karakter tetap sama antar klip
      ↓
05 Edit + caption  CapCut di HP, atau pipeline Termux offline
      ↓
06 Posting         paket posting siap, tap final tetap kamu
      ↓
07 Untuk Muse      5 skill agen siap pasang
```

## Ringkasan per tahap

| Tahap | Alat utama (gratis) | HP? | Terakhir dicek |
|---|---|---|---|
| Cari ide | TikTok Creative Center, Google Trends, AnswerThePublic | Ya, browser | 5 Des 2026 |
| Prompt | Panduan ini + agen Muse | Ya | 5 Des 2026 |
| Generate video | Google Flow (50 kredit/hari), Kling (66 kredit/hari), Dreamina | Ya, browser | 5 Des 2026 |
| Suara | Edge TTS (suara Indonesia, Jawa, Sunda) | Ya, via Termux/agen | 5 Des 2026 |
| Konsistensi karakter | Blok Character ID + gambar referensi, Kling Elements | Ya | 5 Des 2026 |
| Edit + caption | CapCut; atau whisper.cpp + ffmpeg di Termux | Ya | 5 Des 2026 |
| Posting | Meta Business Suite, YouTube Shorts, draft TikTok | Ya | 5 Des 2026 |

## Cara pakai

1. Baca [00-mulai](00-mulai/README.md) buat cek HP dan akun yang dibutuhkan.
2. Ikuti bab 01 sampai 06 berurutan untuk video pertamamu.
3. Kalau kamu pakai Muse, pasang skill di [07-untuk-muse](07-untuk-muse/README.md) dan biarkan agen menyiapkan tiap tahap.
4. Hasil videomu bisa masuk [08-galeri](08-galeri/README.md) lengkap dengan prompt persisnya.

## Kejujuran soal batas

- Jalur gratis ada batasnya: kredit harian, watermark di sebagian tool, antrean di jam sibuk. Semua ditandai apa adanya per bab.
- Auto-post penuh ke TikTok tidak bisa dijanjikan secara sah untuk tool kecil (aturan resmi TikTok di bab 06). Panduan ini memakai desain draft-first: semua disiapkan, tap posting terakhir tetap tanganmu.
- Suara Edge TTS gratis tanpa API key, tapi lisensi komersialnya tidak jelas. Ditandai di bab 03.

## Lisensi

MIT. Pakai, ubah, dan sebarkan panduan ini sebebasmu. Lihat [LICENSE](LICENSE).

Versi Inggris: [README.en.md](README.en.md)
