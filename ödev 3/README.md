# Ödev 3 — Homework 3 (BLM2022) — RISC‑V Assembly Sorting


Ödevin amacı

Bir dizi (array) içindeki yirmi adet 32‑bit farklı pozitif tamsayıyı (`ARR`) RISC‑V assembly ile azalan (descending) sırada `RESULT` dizisine sıralayan bir program yazmaktır. Programın zaman karmaşıklığı O(n) olmalıdır ve yalnızca önceki ödevde (HW2) implement edilmiş assembly talimatları kullanılmalıdır.

Gereksinimler / çalışma akışı

- Girdi/veri düzeni: `ARR` (20 adet 32‑bit), `COUNT` (her hücrede ARR'deki ilgili elemandan daha büyük olan hücrelerin sayısı) ve `RESULT` dizilerini uygun şekilde başlatın. `COUNT` örnek değerleri ödev bildirgesinde verilmiştir.
- Yazdığınız RISC‑V assembly kodunun makine kodunu HW2'deki mimariye yükleyin, çalıştırın ve `RESULT` çıktısını gösterin.

Örnek test (bildirgeden)

ARR: 3, 7, 2, 6, 5, 4, 1, 1000, 999, 25, 90, 100, 30, 20, 10, 200, 3300, 250, 12, 75

COUNT (örnek): 17, 13, 18, 14, 15, 16, 19, 1, 2, 9, 6, 5, 8, 10, 11, 4, 0, 3, 11, 7

Beklenen RESULT (azalan): 3300, 1000, 999, 250, 200, 100, 90, 75, 30, 25, 20, 12, 10, 7, 6, 5, 4, 3, 2, 1

