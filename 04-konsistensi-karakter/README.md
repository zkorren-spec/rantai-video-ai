# 04 — Konsistensi karakter

Masalah paling umum video AI berseri: tokohnya berubah wajah tiap klip. Fakta kerasnya dulu: identitas paling sering pecah di batas antar klip. Di dalam satu klip 5–8 detik, model modern cukup stabil. Jadi pekerjaanmu adalah mengunci identitas di setiap awal klip.

## Tier 0 — gratis, dari HP (mulai di sini)

Dua teknik digabung:

1. **Blok Character ID**: satu paragraf deskripsi tetap yang ditempel verbatim (persis sama, kata per kata) ke setiap prompt. Jangan diubah-ubah antar klip, perubahan kecil pun menggeser wajah.
2. **Image-to-video dari referensi yang sama**: mulai tiap shot dari gambar karakter yang sama, bukan dari teks saja. Gambar awal yang sama = wajah yang sama.

Di **Kling Elements**: unggah hingga 4 gambar karakter, beri nama, lalu tag elemennya di prompt (misalnya `@Nara`). Ini cara gratis paling kuat saat ini buat menjaga karakter yang sama.

Jujur soal hasilnya: tier 0 membeli konsistensi *tipe* (karakter terasa orang yang sama), bukan identitas sempurna piksel demi piksel. Buat kebanyakan konten pendek, itu cukup.

## Tier 1 — referensi gambar tingkat lanjut

- **Gemini image (nano-banana)**: hingga 14 gambar referensi buat mengedit/menempatkan karakter yang sama di adegan baru.
- **Seedream 4.x**: hingga 10 referensi.
- **FLUX Kontext**: edit gambar berbasis referensi, multi-ref.
- **IP-Adapter** dasar bersifat subject-agnostic, jadi karakter non-manusia dan gaya stilasi bisa. Sebaliknya IP-Adapter-FaceID, InstantID, dan PuLID hanya bekerja untuk wajah manusia.

Alurnya: buat gambar adegan baru dengan karaktermu lewat referensi, lalu jadikan gambar itu awal klip image-to-video.

## Tier 2 — berbayar/GPU (ditandai)

- **LoRA karakter FLUX.1-dev**: standar emas pengunci identitas. Butuh ±30 gambar karakter, training 1.500–3.000 steps, ±20GB VRAM (atau training hosted berbayar ±$2/run).
- **Higgsfield Soul ID**: kunci identitas dari ±10–20 foto, layanan berbayar.

Peringatan: Midjourney `--oref` hanya ada di V7 dan tidak tersedia di V8/V8.1 (default sejak 10 Jun 2026). Jangan bangun alur di atasnya.

## Template Character Bible (siap salin)

Satu file per karakter. Agen Muse membaca file ini sebelum setiap generate (skill `character-bible` di bab 07).

```markdown
# Character Bible — [Nama Karakter]

## Blok Character ID (tempel verbatim ke setiap prompt)
[Deskripsi tetap: usia tampilan, wajah, rambut, pakaian khas, warna dominan, gaya render. Contoh: "Nara, gadis 20 tahun, rambut hitam sebahu dengan jepit bintang kuning, hoodie hijau sage, gaya animasi 3D lembut, kulit sawo matang."]

## Gambar referensi
- referensi-depan.png (wajah jelas, cahaya rata)
- referensi-samping.png
- referensi-ekspresi.png (senyum, kaget, sedih)

## Larangan visual
- Jangan ganti warna hoodie
- Jangan tambah aksesori yang tidak ada di referensi
- Jangan ubah gaya rambut

## Suara
- Voice: id-ID-GadisNeural, nada ceria, tempo sedang

## Catatan adegan yang berhasil
- [tanggal] Shot dapur pagi: identitas stabil. Prompt tersimpan di galeri.
```

Karakter contoh di atas fiktif dan generik, silakan ganti dengan karaktermu sendiri.

## Urutan kerja yang benar

1. Buat 1 gambar karakter terbaikmu (generate gambar dulu, pilih yang paling "dia").
2. Tulis Character Bible dari gambar itu.
3. Semua klip dimulai dari gambar referensi + blok ID yang sama.
4. Catat prompt yang berhasil di Character Bible. Yang gagal, catat juga penyebabnya.

Terakhir dicek: 5 Des 2026.
