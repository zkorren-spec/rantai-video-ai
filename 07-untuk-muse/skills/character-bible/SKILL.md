---
name: character-bible
description: Jaga konsistensi karakter video AI antar klip memakai Character Bible. Pakai sebelum generate apa pun yang melibatkan tokoh tetap, atau saat user minta membuat/memperbarui Character Bible.
---

# Character Bible

Tujuan: karakter yang sama tetap terasa orang yang sama di semua klip dan episode.

## Langkah

1. Cari file Character Bible karakter terkait. Bila belum ada, buat dari template di bab 04 panduan rantai-video-ai: blok Character ID, gambar referensi, larangan visual, suara, catatan adegan.
2. Sebelum generate: tempel blok Character ID verbatim (kata per kata) ke setiap prompt. Perubahan sekecil apa pun menggeser wajah, jadi jangan parafrase, jangan ringkas.
3. Mulai tiap shot dari gambar referensi yang sama (image-to-video), bukan dari teks saja.
4. Di Kling, pakai Elements: unggah hingga 4 gambar referensi, tag elemennya di prompt.
5. Sesudah generate: catat di Character Bible prompt mana yang identitasnya stabil dan mana yang pecah, beserta penyebabnya.

## Aturan

- Identitas paling sering pecah antar klip; periksa frame pertama tiap klip terhadap referensi.
- Tier gratis memberi konsistensi tipe, bukan identitas sempurna. Katakan apa adanya ke user.
- Jangan ubah larangan visual tanpa persetujuan user; itu keputusan karakter, bukan keputusan teknis.
