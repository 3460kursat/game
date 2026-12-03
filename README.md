# Şule'nin Tripleri — iPhone ve web sürümü

## İçerik
- `index.html`: Oyun, oyuncu adı girişi, animasyonlu Şule karakterleri ve skor ekranı.
- `sule.jpg`: Oyuncunun yüklediği fotoğraftan hazırlanmış, oyunda kullanılan portre.
- `config.js`: Ortak skor tablosu için Supabase proje URL'si ve publishable key.
- `supabase.sql`: Ortak skor tablosunun şema ve RLS kuralları.
- `manifest.webmanifest`, `sw.js`, ikonlar: iPhone ana ekranına ekleme ve çevrimdışı oyun kabuğu.

## 1) Ortak skor tablosunu etkinleştir (bir defalık)
1. https://supabase.com adresinde ücretsiz bir proje oluştur.
2. Projenin **SQL Editor** bölümünü açıp `supabase.sql` dosyasının tamamını çalıştır.
3. Proje **Connect / API Keys** bölümünden Project URL ve **Publishable key** değerini al. `secret` key'i ASLA kullanma.
4. `config.js` dosyasını düzenle:

```js
window.SULE_CONFIG = {
  SUPABASE_URL: "https://PROJE-REF.supabase.co",
  SUPABASE_PUBLISHABLE_KEY: "sb_publishable_..."
};
```

5. Dosyayı kaydet. Bu ayar tek sefer yapılır; aynı siteyi açan herkes aynı ortak skor tablosunu kullanır.

> Publishable key tarayıcıda kullanılmak içindir; tablo erişimini RLS politikaları sınırlar. Secret/service-role key'i asla siteye koyma. Bu basit herkese açık skor tablosu kullanıcı kimliğini doğrulamaz; oyuncular takma ad seçebilir ve teknik olarak sahte skor gönderebilir. Rekabetçi/ödüllü turnuva için doğrulamalı backend ve sunucu tarafında skor kontrolü gerekir.

## 2) Herkese açık web adresi oluştur
1. GitHub'da yeni bir **Public repository** oluştur.
2. Bu klasördeki dosyaların tamamını (klasörün kendisini değil, içindekileri) repository ana dizinine yükle.
3. Repository → **Settings → Pages** → Deploy from a branch → `main` ve `/ (root)` seç → Save.
4. GitHub birkaç dakika içinde `https://KULLANICI.github.io/REPO/` biçiminde bir adres verir. Bu adresi paylaş.

## 3) iPhone'da uygulama gibi aç
1. Bağlantıyı iPhone'da **Safari** ile aç.
2. Paylaş simgesine dokun.
3. **Ana Ekrana Ekle** seçeneğini seç.
4. Ana ekrandaki simgeden aç. Oyun ekranı tam ekran uygulama görünümünde çalışır.

## Özellikler
- Mobil dokunmatik yön tuşları ve masaüstü WASD/ok tuşları.
- Şule fotoğrafları; kovalamaca sırasında ağızları açılıp kapanır.
- Her 100 puanda dalga artışı ve iki yeni Şule; düşman sayısının üst sınırı 25.
- Kalp toplama +10 puan; can paketi +1 can; maksimum 5 can.
- Oyun bitince skor otomatik yüklenir; skor tablosu ilk 20 sonucu listeler.
- Supabase ayarı olmadan oyun ve cihaz içi yerel skor tablosu çalışır; ortak skorlar için Supabase kurulumu gerekir.
