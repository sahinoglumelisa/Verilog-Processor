# Ödev 2 — İşlemci Entegrasyonu ve Testler

Bu klasör Ödev 2 kapsamında daha ileri seviye bileşenler ve bunların birleştirilmesi (basit bir işlemci/prosessor) ile ilgili kaynakları içerir. Ödevin temel amacı: kontrol birimi (decoder/main decoder), ALU ve veri yolu (datapath) bileşenlerini bir araya getirip bir testbench altında çalıştırmaktır.

Öne çıkan dosyalar:

- `processor.v`, `processor_tb.v` — Birleştirilmiş işlemci ve testbench
- `control_unit.v`, `main_decoder.v` — Kontrol sinyallerini üreten birimler
- `ALU.v`, `alu_decoder.v` — ALU ve ona özgü decoder
- `regfile.v` — Register file
- `data_memory.v`, `instruction_memory.v` — Veri ve komut hafızaları

Bu ödev açıkça bir "işlemci kurma" (processor building) görevidir. Tasarım RISC‑V mimarisinin temel ilkelerine uygun olacak şekilde organize edilmiştir; genellikle RV32I benzeri temel talimatlar (load/store, arithmetic, branch, vs.) için alt kümeler uygulanır. Hangi talimatların desteklendiğini tam olarak belirlemek için `processor.v`, `control_unit.v` ve `main_decoder.v` dosyalarını inceleyin.

Çalıştırma (örnek):

```powershell
cd "c:\Users\Public\Documents\belgelerimm\üniversite\çap\2\bilgisayar organizasyonuı\ödev 2"
iverilog -o proc_sim.vvp processor.v processor_tb.v regfile.v data_memory.v instruction_memory.v control_unit.v main_decoder.v
vvp proc_sim.vvp
gtkwave processor_tb.vcd
```

Notlar / kontrol listesi:
- `processor_tb.v` içindeki test senaryosu hangi talimat dizilerini çalıştırıyor kontrol edin — bu, ödevin beklediği ISA davranışını gösterir.
- `instruction_memory.v` içindeki örnek program/örnek komutların RISC‑V formatına uygunluğu önemlidir; hex veya binary formatlarının nasıl yüklendiğine dikkat edin.
- Eğer simülasyon çıktıları (`*.vcd`, `*.vvp`) varsa bunlar beklenen zamanlama/davranış hakkında fikir verir.

Ek kaynaklar / belgeler: proje içinde yer alan PDF veya ödev metinlerini okuyup hangi teslim kriterlerinin istendiğini doğrulayın (aşağıdaki README'de bulunan PDF listesine bakın).
