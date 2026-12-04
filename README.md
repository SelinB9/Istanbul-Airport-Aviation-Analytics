# 🛫 İstanbul Havalimanı(IST) — ATM, Havacılık ve Rakip Hub Veri Analitiği
> [!IMPORTANT]
[![Dashboard Görsellerini Gör](https://img.shields.io/badge/📊_Dashboard_Görselleri-Aşağıda-D32F2F?style=for-the-badge)](#-dashboard-sayfaları-ve-temel-bulgular)
[![Power BI Dosyasını İncele](https://img.shields.io/badge/📂_Power_BI_(.pbix)-İncele-F2C811?style=for-the-badge)](powerbi/Ist_Aviation_Analysis.pbix)
> 
Bu proje, **İGA İstanbul Havalimanı'nın (IST)** uçuş trafiğini **(ATM)**, direkt rota ve filo koltuk kapasitesini, yolcu doluluk oranını **(Load Factor)** ve Avrupa hub rakip kıyaslamasını **(Competitor Benchmarking)** uçtan uca analiz etmek amacıyla geliştirilmiş bir **SQL Server & Power BI** iş zekâsı çalışmasıdır.

---

## 📊 Dashboard Sayfaları ve Temel Bulgular

### 1. Yönetici Özeti: ATM ve Trafik Dağılımı
![Sayfa 1 - ATM ve Trafik Özeti](images/dashboard.page1.ATM&TrafficSummary.png)
* **IST Toplam ATM (Ocak–Ekim 2026):** **451.464** uçuş (2025'e kıyasla **+%0,93 YoY** büyüme) ile **Türkiye genelinde 1. sırada**.
* **Dış Hat Ağırlığı:** Toplam uçuşların **%77,67**'si dış hat (international) operasyonlarından oluşmaktadır.

### 2. Rota Ağı ve Filo Koltuk Kapasitesi Analizi

<img src="images/dashboard.page2.Route%26Capacity%20Analysis.png" alt="Sayfa 2 - Rota ve Kapasite Analizi" width="100%">

* **Ağ Erişimi:** **70** havayolu işletmecisi ile **233** destinasyona bağlanan **719** direkt rota.
* **Dinamik Filtreleme:** Türk Hava Yolları (TK) ve yabancı taşıyıcılar ile iç/dış hat segmentleri arasında etkileşimli analiz sağlar.
* **Geliştirici Notu:** Bu sayfadaki rota ve koltuk kapasitesi dağılımı, **OpenFlights** referans ağ veri seti baz alınarak modellenmiştir; Ocak–Ekim 2025/2026 güncel tarife verilerini kapsamaz.
* 
![Sayfa 2 - Etkileşimli Filtre Görünümü](images/dashboard.page2.Route&CapacityAnalysis.filter.png)

### 3. Yolcu Verimliliği ve Tahmini Doluluk Oranı (Load Factor)
![Sayfa 3 - Yolcu Verimliliği ve Load Factor](images/dashboard.page3.LoadFactor.png)
* **Uçuş Başına Yolcu (Pax per ATM):** **159,4** yolcu.
* **Tahmini Doluluk Oranı (Estimated Load Factor):** Uçak tipi koltuk kapasitesi modellemesi ile hesaplanan **%86,9** ortalama kabin doluluğu
* (**%79,15** Istanbul havalimanı dış hat yolcu payı: Türkiye genelinde 2026'nın ilk 10 ayında gerçekleştirilen uçuşların **yüzde 79.15'i** İstanbul havalimanında gerçekleşti).

### 4. Avrupa Hub Rakip Kıyaslaması (Competitor Benchmarking)
![Sayfa 4 - Rakip Hub Kıyaslaması](images/dahboard.page4.CompetitorBenchmarking.png)
* **Avrupa Liderliği:** İstanbul Havalimanı'nda 2026 Ocak–Ekim (10 aylık) günlük ortalama uçuş sayısı **1.501** olup, incelenen 6 büyük Avrupa hub'ı arasında **1.** sırada yer almaktadır.
* **Rekabet Farkı:** En yakın Avrupalı rakibine karşı **+%13,0** günlük trafik üstünlüğü korumaktadır.

---
## 📁 Veri Seti ve Dönem Bilgisi

* **Veri Seti Kaynakları:**
  * **DHMI (Devlet Hava Meydanları İşletmesi):** Türkiye havalimanları iç/dış hat ATM ve yolcu istatistikleri (`DHMI_10M_Jan_Oct_Traffic`)
  * **EUROCONTROL:** Avrupa'nın önde gelen 6 hub havalimanı (`LTFM`, `EHAM`, `EGLL`, `LFPG`, `EDDF`, `LEMD`) günlük/aylık uçuş trafiği (`Eurocontrol_Traffic`)
  * **OpenFlights:** Küresel rota, havayolu, havalimanı ve uçak ekipmanı referans verileri (`routes`, `airports`, `airlines`, `planes`)
* **Veri Seti Dönemi ve Kapsam Notu:**
  * **DHMI ve EUROCONTROL** verileri **Ocak–Ekim 2025 ve Ocak–Ekim 2026** dönemlerinin birebir (apples-to-apples) karşılaştırmasını kapsamaktadır.
  * **OpenFlights** veri seti güncel (2025–2026) canlı uçuş tarifelerini değil, statik ağ referans verilerini temsil etmekte olup rota çeşitliliği, taşıyıcı dağılımı ve uçak tipi koltuk kapasitesi modellemesi amacıyla kullanılmıştır.
  * 
 **Mimari:**
 * **SQL-First (Veritabanı Odaklı)** bir mimari izlenmiştir:
 * **SQL Server (`IST_Aviation_Analytics`):** Veri temizliği, havalimanı sıralamaları, pazar payı hesaplamaları ve çift yönlü rota eşleştirmeleri `VIEW` katmanında hazırlandı.
* **Power Query (M):** Grafik kırılımları için iç/dış hat uçuş sütunlarına Unpivot dönüşümü uygulandı.
* **Power BI (DAX):** Uçak tipi koltuk kapasitesi, tahmini doluluk oranı ve rakip hub farkı gibi dinamik ölçümler modellendi.
---

## 🗂️ Depo Yapısı (Repository Structure)

* `data/` — DHMI, EUROCONTROL ve OpenFlights ham ve temizlenmiş veri dosyaları
* `sql/01_schema_and_views.sql` — 6 tablo şeması ve 4 analitik SQL Server görünümü (`vwATMReportSummary`, `vwRouteCapacitySummary`, `vwPassengerEfficiencySummary`, `vwCompetitorBenchmarkSummary`)
* `powerquery/powerquery_vwATMChartBreakdown.m` — Grafik kırılımları için Power Query (M) unpivot betiği
* `dax/dax_measures.dax` — Koltuk kapasitesi, load factor, YoY ve hub sıralaması için 13 DAX ölçüsü
* `powerbi/Ist_Aviation_Analysis.pbix` — 4 sayfalık etkileşimli Power BI raporu (veriler gömülüdür, doğrudan Power BI Desktop ile açılıp incelenebilir)
* `images/` — Dashboard ekran görüntüleri
