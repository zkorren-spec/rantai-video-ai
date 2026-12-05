# 07 — Untuk agen Muse

Bab ini buat kamu yang memakai Muse (atau agen sejenis yang membaca format skill yang sama). Lima skill siap pasang ada di folder [`skills/`](skills/). Tiap skill adalah satu folder berisi `SKILL.md` dengan frontmatter `name` dan `description`, pola yang sama dengan skill Muse pada umumnya.

## Lima skill

| Skill | Tahap | Yang dilakukan agen |
|---|---|---|
| [`cari-ide`](skills/cari-ide/SKILL.md) | 01 | Meriset tren (Creative Center, Google Trends, pencarian) lalu menyusun daftar ide + hook 2 detik |
| [`prompt-builder`](skills/prompt-builder/SKILL.md) | 02 | Mengubah ide 1 kalimat jadi prompt siap tempel per tool (Veo, Kling, Wan) + shot list |
| [`character-bible`](skills/character-bible/SKILL.md) | 04 | Membaca Character Bible sebelum generate, menjaga blok ID verbatim, mencatat prompt yang berhasil |
| [`caption-id`](skills/caption-id/SKILL.md) | 05 | Transkripsi Bahasa Indonesia (whisper), perbaiki kata meleset, bakar caption 9:16 |
| [`paket-posting`](skills/paket-posting/SKILL.md) | 06 | Menyusun paket posting: caption, hashtag, cover, jam usulan, pengingat |

## Cara pasang

Salin folder skill yang kamu mau ke folder skill agenmu, misalnya:

```bash
cp -r 07-untuk-muse/skills/prompt-builder ~/workspace/custom-skills/
```

Lalu panggil skill-nya dalam instruksi ke agen, atau biarkan agen memilihnya dari deskripsi skill.

## Contoh instruksi per tahap (siap tempel)

**Cari ide**
> Riset 10 ide video kuliner minggu ini dari tren TikTok Indonesia. Tiap ide beri hook 2 detik dan formatnya. Simpan ke bank ide.

**Prompt**
> Ubah ide nomor 3 jadi shot list 4 adegan. Tulis prompt Veo dan prompt Kling untuk tiap adegan.

**Karakter**
> Pakai Character Bible Nara. Buat shot list 6 adegan buat episode "hari pertama kerja". Blok Character ID jangan diubah satu kata pun.

**Caption**
> Buat caption kata-per-kata Bahasa Indonesia dari video ini. Periksa nama dan angka secara khusus. Bakar caption-nya, rasio 9:16.

**Posting**
> Siapkan paket posting buat video final ini: caption dengan hook di kalimat pertama, 8 hashtag, cover dari frame terbaik, dan jam usulan berdasarkan analitik akun saya.

## Workflow end-to-end

1. Agen menjalankan `cari-ide`, kamu memilih 1 ide.
2. Agen menjalankan `prompt-builder`, kamu memeriksa shot list.
3. Generate: agen menyiapkan prompt final; generate cloud (Flow/Kling) memakai sesi browser kamu karena kreditnya menempel di akunmu. Agen tidak bisa menggantikan loginmu, dan panduan ini tidak menyuruhnya mengakali itu.
4. Agen menjalankan `caption-id` dan menyerahkan video final.
5. Agen menjalankan `paket-posting`; tap posting TikTok tetap kamu (aturan platform di bab 06), jadwal FB/IG bisa disiapkan agen sampai langkah terakhir Meta Business Suite.

Batas jujurnya: agen menyiapkan semuanya sampai paket posting. Dua hal tetap milikmu, yaitu sesi generate cloud dan tap posting terakhir. Keduanya memang dirancang platform untuk tangan manusia.

Terakhir dicek: 5 Des 2026.
