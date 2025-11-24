# Ödev 1 — Verilog Dosyaları ve Amaç

Bu klasör Ödev 1 kapsamında hazırlanmış Verilog kaynaklarını ve testbench'leri içerir. Bu ödevin amacı temel dijital bileşenleri (toplayıcılar, ALU, mux, vs.) Verilog ile gerçekleştirmek ve bu bileşenleri bir veri yolu / işaretçi (datapath) içinde birleştirerek işlemci parçalarını anlamaktır.

Öne çıkan dosyalar:

- `ALU.v` — Aritmetik ve mantık işlemlerini gerçekleştiren modül
- `ALU_TB.V` — ALU için testbench
- `datapath.v`, `datapath_tb.v` — Basit bir veri yolu örneği ve testbench
- `full_adder*.v`, `half_adder.v` — Tam/yarım toplayıcı örnekleri
- `mux_*` — Çoklayıcı modülleri
- `regfile.v` — Kayıt dosyası (register file)
- `zero_extender_*` — Sıfır uzatıcı modüller

Bu ödev, modern işlemci mimarilerinin temelini oluşturan ilkeleri deneysel olarak anlamaya yöneliktir. Akademik gereksinim olarak RISC‑V mimarisinin ilkelerine yakın bir yaklaşım izlenebilir; burada kullanılan modüller RISC‑V'in basit bir 32‑bit alt kümesini (örneğin temel RV32I benzeri kavramlar) hedefleyecek şekilde düzenlenmiştir. 

Çalıştırma (Icarus Verilog + GTKWave örneği):

```powershell
cd "c:\Users\Public\Documents\belgelerimm\üniversite\çap\2\bilgisayar organizasyonuı\ödev 1"
iverilog -o alu_sim.vvp ALU.v ALU_TB.V
vvp alu_sim.vvp
gtkwave alu_tb.vcd
```

Farklı testbench'ler için ilgili `*_tb.v` dosyalarını kullanarak aynı adımla derleme/çalıştırma yapılabilir (ör. `full_adder_tb.v`, `datapath_tb.v`).

Notlar / kontrol listesi:
- Kaynak dosyaların üst kısmında modül açıklamalarını kontrol edin (hangi bit genişliği, hangi giriş/çıkışlar).
- Testbench'lerin `initial` bloklarında hangi senaryoların test edildiğini inceleyin — bu, ödevde beklenen davranışı gösterir.
- Eğer işlemci düzeyinde birleştirme bekleniyorsa (`datapath.v` gibi), hangi kontrol işaretlerinin gerektiğini `control` veya `decoder` modüllerinde arayın.

Eğer isterseniz bu README'ye proje içindeki her modül için kısa bir açıklama (API) ve hangi RISC‑V talimatlarına karşılık geldiğine dair bir tablo ekleyebilirim.
