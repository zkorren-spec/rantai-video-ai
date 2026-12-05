# 02 — Membuat prompt

Prompt video yang bagus itu resep shot, bukan karangan bebas. Hampir semua panduan resmi tool video (Veo, Kling, Runway, Pika, Sora) memakai struktur yang sama.

## Anatomi prompt

```
[Subjek] + [aksi] + [gerakan kamera] + [cahaya/gaya] + [isyarat audio]
```

Contoh:

> Seorang barista muda menuang susu ke cangkir kopi, uap tipis naik, kamera bergerak perlahan mendekat (slow push-in), cahaya pagi hangat dari jendela samping, gaya sinematik realistis, suara tuangan lembut dan denting cangkir.

Aturan praktis:

- **Satu aksi per klip.** Klip 5–8 detik tidak muat tiga kejadian. Pecah cerita jadi shot list: satu prompt = satu adegan.
- **Sebut gerakan kamera.** Diam (static), mendekat (push-in), menjauh (pull-out), mengikuti subjek (tracking), memutar (orbit). Tanpa ini, kamera bergerak acak.
- **Sebut cahaya dan gaya.** "Cahaya pagi hangat", "neon malam", "gaya anime 3D", "dokumenter handheld". Gaya yang disebut = gaya yang keluar.
- **Audio disebut bila tool mendukungnya** (Veo mendukung suara). Tulis suara yang diinginkan secara spesifik.
- **Negative prompt** bila didukung tool: sebut yang tidak boleh muncul (teks acak, jari berlebih, watermark).

## Beda dialek antar tool

- **Veo (Google Flow)**: kuat di realisme dan audio. Prompt naratif panjang bekerja baik. Sebut dialog dalam tanda kutip bila ingin tokoh bicara.
- **Kling**: kuat di gerakan manusia dan konsistensi lewat Elements (bab 04). Prompt lebih ringkas, fokus aksi + kamera.
- **Wan (lokal)**: prompt deskriptif gaya caption bekerja baik; negative prompt berpengaruh besar.

Satu ide biasanya perlu ditulis ulang per tool. Skill `prompt-builder` di bab 07 melakukan penulisan ulang ini untukmu.

## Perpustakaan prompt siap salin

Ganti bagian dalam kurung siku dengan topikmu.

**Kuliner — shot produk**
> Close-up [makanan] di atas meja kayu, uap mengepul, kamera orbit perlahan 180 derajat, cahaya jendela lembut, gaya iklan makanan sinematik, suara sizzle pelan.

**Kuliner — proses**
> Tangan menuang [bahan cair] ke [wadah], gerakan slow motion, kamera static dari samping, cahaya dapur hangat, gaya dokumenter bersih.

**Edukasi — penjelasan visual**
> Animasi 3D sederhana: [objek] berputar perlahan di latar bersih, label muncul satu per satu, kamera static, gaya infografis modern, tanpa teks acak.

**Cerita karakter — pembuka episode**
> [Deskripsi karakter tetap dari Character Bible] berjalan masuk ke [tempat], menoleh ke kamera dengan ekspresi [emosi], kamera tracking mengikuti dari depan, cahaya [waktu], gaya animasi 3D lembut.

**Promo UMKM — behind the scenes**
> Pengrajin membuat [produk] dengan tangan, detail tekstur terlihat jelas, kamera push-in perlahan ke hasil akhir, cahaya alami siang, gaya hangat dan jujur.

**Hook 2 detik — pola kejutan**
> [Subjek] melakukan [aksi tak terduga] dalam 2 detik pertama, kamera zoom cepat (snap zoom) ke wajah/ekspresi, cahaya terang, gaya video pendek energik.

## Shot list: dari ide ke banyak klip

Contoh ide "menu 15 ribu yang kelihatan 50 ribu":

1. Shot 1 (hook): bahan sederhana di meja, teks visual "modal 15 ribu", kamera static.
2. Shot 2: tangan meracik, slow motion tuangan.
3. Shot 3: hasil akhir diplating rapi, orbit perlahan.
4. Shot 4: gigitan/suapan pertama, ekspresi puas, push-in.

Empat prompt, empat klip, satu video. Struktur yang sama berlaku buat niche apa pun.

Terakhir dicek: 5 Des 2026.
