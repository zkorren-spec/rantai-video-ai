# 06 — Posting (draft-first)

Bab ini jujur soal satu hal: auto-post penuh ke semua platform tidak bisa dijanjikan secara sah oleh tool kecil. Desain panduan ini adalah **draft-first**: semua disiapkan sampai paket posting lengkap, tap posting terakhir tetap tanganmu. Itu bukan kekurangan, itu cara yang sesuai aturan platform.

## Batas resmi TikTok (yang wajib kamu tahu)

Dari Content Sharing Guidelines resmi TikTok (developers.tiktok.com):

- Klien Direct Post yang belum diaudit TikTok hanya boleh posting `SELF_ONLY` (privat), maksimal 5 pengguna posting per 24 jam, dan akun harus privat saat posting.
- Membuka batas itu butuh audit kepatuhan TikTok.
- Mode Upload menjatuhkan video sebagai draft ke inbox kreator, lalu kreator mengetuk posting sendiri. Inilah jalur yang sah buat tool kecil.
- Plafon kasar ±15 posting per hari per kreator.

Tool scheduler besar seperti Postiz (43.082★) memang lengkap, tapi self-host-nya berat (Postgres/Redis/Temporal) dan approval developer app per platform bisa berminggu-minggu. Buat kreator HP, jalur resmi di bawah lebih masuk akal.

## Jalur posting gratis dari HP

**Facebook + Instagram — Meta Business Suite**
Jadwal posting resmi dan gratis dari Meta. Siapkan video + caption, jadwalkan, selesai. Ini satu-satunya auto-post terjadwal yang benar-benar resmi dan gratis.

**YouTube Shorts**
Unggah dari aplikasi YouTube di HP. Judul Shorts maksimal 100 karakter, taruh kata kunci di depan.

**TikTok — draft 1-tap**
Unggah video sebagai draft (atau simpan dari editor), buka draft-nya, periksa caption dan cover, tap posting. Tiga tap, tetap sah.

## Paket posting (siapkan sebelum tap)

Satu video = satu paket:

- [ ] Video final 9:16, caption sudah terbakar atau siap ditempel
- [ ] Caption teks: hook di kalimat pertama, ajakan komentar di akhir
- [ ] 5–8 hashtag: campuran niche spesifik + umum (jangan 30 hashtag acak)
- [ ] Cover/thumbnail: frame paling jelas dari video, teks besar maksimal 4 kata
- [ ] Jam usulan: sesuaikan dengan jam aktif penontonmu (lihat analitik akunmu sendiri, bukan tebakan umum)
- [ ] Balasan komentar pertama disiapkan (pertanyaan pemancing diskusi)

## Ritme yang realistis

Kredit generate gratis memberi ±5 klip/hari (Flow). Itu cukup buat 1 video rapi per hari, atau 3–4 video per minggu dengan kualitas lebih terjaga. Konsistensi format mengalahkan kuantitas acak: satu format yang berulang lebih gampang diingat penonton dan algoritme.

## Pakai agen Muse

Skill `paket-posting` di bab 07 menyusun paket posting lengkap dari video finalmu: caption, hashtag, cover, jam usulan, plus pengingat terjadwal. Tap posting tetap kamu, sesuai aturan platform di atas.

Terakhir dicek: 5 Des 2026.
