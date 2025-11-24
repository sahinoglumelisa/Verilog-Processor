# Verilog Processor — Ödevler

Kısa açıklama

Bu depo, üniversite ödevleri kapsamında Verilog ile hazırlanmış dijital devreler ve basit bir işlemci tasarımını içerir. Proje boyunca temel bileşenler (yarım/tam toplayıcılar, ALU, mux'lar, register file, hafıza) ve bunların birleştirilmesiyle elde edilen basit bir işlemci/datatpath gösterilmiştir.

Hedef ve bağlam

- **Amaç:** Öğrencinin işlemci yapı bloklarını Verilog ile tasarlayıp simüle ederek işlemci mimarisi (RISC‑V prensiplerine yakın) kavramlarını anlaması.
- **Mimari:** Dosyalarda kullanılan yaklaşım RISC‑V'in temel kavramlarına (ör. RV32I benzeri talimat kümesi altkümesi) yakın olacak şekilde düzenlenmiştir; her ödevin README'sinde ilgili notlar mevcuttur.

Klasör yapısı (özet)

- `ödev 1/` : Temel bileşenler (ALU, full/half adders, mux, zero extenders, vb.)
- `ödev 2/` : Kontrol birimi, decoder, datapath ve `processor.v` içeren işlemci entegrasyonu + testbench'ler
- `ödev 3/` :  Bir dizi (`ARR`) içindeki yirmi (20) adet 32‑bit farklı pozitif tamsayıyı RISC‑V assembly kullanarak azalan (descending) sırada `RESULT` dizisine sıralayan bir program yazmaktır. Algoritmanın zaman karmaşıklığı O(n) olmalıdır.

Gereksinimler

- `iverilog` (Icarus Verilog) — Verilog derleme ve simülasyon
- `vvp` — Icarus tarafından üretilen simülasyonu çalıştırmak için
- `gtkwave` — VCD dalgaformlarını görüntülemek için (isteğe bağlı)
