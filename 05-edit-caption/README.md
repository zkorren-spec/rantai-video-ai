# 05 — Edit dan caption

Klip mentah dari bab 03 digabung, diberi suara, dan diberi caption di sini. Dua jalur: CapCut (paling gampang) dan pipeline Termux (offline, gratis penuh, bisa diotomatiskan agen).

## Jalur CapCut (HP, gratis)

- Ekspor 1080p tanpa watermark bisa, **asal proyekmu hanya memakai aset gratis**. Satu aset Pro saja (efek, font, stiker) membuat ekspor kena watermark atau terkunci. Periksa tiap aset sebelum ekspor.
- Hapus ending clip template sebelum ekspor, kalau tidak videomu berakhir dengan logo template.
- Auto-caption gratis tersedia dengan batas per proyek.
- Import file SRT hanya bisa di CapCut Desktop/Web, **bukan** di aplikasi mobile. Kalau captionmu dibuat di luar CapCut, pakai jalur Termux di bawah buat membakar caption ke video.

Urutan edit sederhana:

1. Impor klip sesuai shot list, potong bagian yang goyang/aneh.
2. Tambah voiceover (Edge TTS dari bab 03) atau rekaman suaramu.
3. Auto-caption, periksa kata yang salah dengar (nama dan istilah sering meleset).
4. Ekspor 1080x1920 (9:16), 30fps.

## Jalur Termux: caption offline Bahasa Indonesia

Pipeline ini berjalan sepenuhnya di HP Android lewat Termux, tanpa internet sesudah model terunduh:

- **whisper.cpp** dengan model small (±75MB) mentranskripsi audio Bahasa Indonesia jadi SRT. RAM 4GB ke atas disarankan.
- **ffmpeg** membakar caption ke video dan mengubah rasio ke 9:16.

Skrip siap jalan ada di folder ini: [`caption-termux.sh`](caption-termux.sh).

```bash
bash caption-termux.sh video.mp4
# hasil: video-caption.srt dan video-final.mp4 (9:16, caption terbakar)
```

Isi skripnya: ekstrak audio → whisper.cpp → SRT → ffmpeg burn caption + reframe 9:16. Baca skripnya sebelum menjalankan, semua langkahnya terbuka.

## Caption yang enak ditonton

- Maksimal 2 baris, font besar, kontras tinggi. Video pendek ditonton tanpa suara oleh banyak orang.
- Caption kata-per-kata (word-synced) menahan penonton lebih lama daripada caption blok panjang.
- Periksa nama produk, angka, dan istilah asing secara manual. Transkripsi otomatis paling sering salah di situ.

## Pakai agen Muse

Skill `caption-id` di bab 07 menjalankan pipeline ini: agen mentranskripsi, memperbaiki kata yang meleset dari konteks, dan membakar caption siap pakai.

Terakhir dicek: 5 Des 2026.
