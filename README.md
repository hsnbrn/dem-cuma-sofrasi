# DEM – Cuma Sofrası

Dört alanlı sipariş formu. Kendi adına veya başka biri adına sipariş verilebilir. Yemek kutusundaki her satır ayrı sipariş kalemidir. Yönetici ekranı dört saniyede bir yenilenir.

## Yayın
GitHub Settings → Pages → Deploy from a branch → main / (root) → Save.

## Veri tabanı
1. Ayrı bir Supabase projesi oluştur. Authentication → Users altında doğrulanmış yönetici hesabı oluştur ve açık kullanıcı kaydını devre dışı bırak.
2. setup.sql içindeki ADMIN_EMAIL_BURAYA değerini yönetici e-postasıyla değiştir ve SQL Editor'da çalıştır.
3. config.js içine proje URL'si ve publishable key gir. Secret veya service_role anahtarı kullanma.
4. Yönetici ekranı için URL sonuna ?yonetici=1 ekle.

Siparişler İstanbul saatine göre yaklaşan cuma için kaydedilir. Üyeler hesap açmaz; yalnız yönetici kayıtları okuyabilir. Sipariş bağlantısını yalnız grupla paylaş. Canlı veri tabanı ve dağıtım testi bekleniyor.