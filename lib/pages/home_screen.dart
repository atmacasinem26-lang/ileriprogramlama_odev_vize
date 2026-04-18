import 'package:flutter/material.dart';
import '../pages/list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Ekranın beyaz zemini ve temel iskelet yapısı
      body: SafeArea(
        // İçeriğin telefonun çentik veya durum çubuğu gibi alanlarına taşmasını engeller
        child: Padding(
          // Tüm içeriği ekran kenarlarından yirmi birim içeriye çeker
          padding: const EdgeInsets.all(20.0),
          child: Column(
            // Elemanları yukarıdan aşağıya doğru hizalar
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Kullanıcıyı karşılayan gri renkli alt başlık
              const Text(
                "Hoş Geldin!",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              // Büyük ve kalın puntolu ana soru başlığı
              const Text(
                "Bugün ne pişirmek istersin?",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              // Başlıklar ve liste arasında otuz birimlik boşluk bırakır
              const SizedBox(height: 30),

              // Listenin ekranın geri kalan tüm boş alanını kaplamasını sağlar
              Expanded(
                child: ListView(
                  // Kategori kartlarını alt alta sıralayan kaydırılabilir liste
                  children: [
                    // Tatlı kategorisi için oluşturulan özel kart
                    _buildCategoryCard(
                      context,
                      "Tatlı",
                      Icons.cake,
                      Colors.pink.shade50,
                    ),
                    // Sıcak yemekler kategorisi için oluşturulan özel kart
                    _buildCategoryCard(
                      context,
                      "Sıcak",
                      Icons.soup_kitchen,
                      Colors.orange.shade50,
                    ),
                    // Soğuk içecekler veya yiyecekler için oluşturulan özel kart
                    _buildCategoryCard(
                      context,
                      "Soğuk",
                      Icons.ac_unit,
                      Colors.blue.shade50,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Kategori kartlarının her biri için ortak tasarımı üreten yardımcı fonksiyon
  Widget _buildCategoryCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
  ) {
    return GestureDetector(
      // Karta dokunulduğunda gerçekleşecek işlemi belirler
      onTap: () {
        // Kullanıcıyı liste sayfasına taşır ve seçilen kategori ismini oraya iletir
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ListScreen(categoryName: title),
          ),
        );
      },
      child: Container(
        // Kartlar arasındaki alt boşluğu ayarlar
        margin: const EdgeInsets.only(bottom: 15),
        // Kartın içindeki simge ve metin için iç boşluk sağlar
        padding: const EdgeInsets.all(25),
        // Kartın rengini ve köşelerinin ovalliğini belirler
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          // İçerikleri yan yana (yatayda) dizer
          children: [
            // Kategoriyi temsil eden simge
            Icon(icon, size: 40, color: Colors.black87),
            // Simge ile yazı arasına yirmi birim boşluk koyar
            const SizedBox(width: 20),
            // Kategori adı
            Text(
              title,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            // Aradaki tüm boşluğu doldurarak ok simgesini en sağa iter
            const Spacer(),
            // İlerlemeyi gösteren küçük ok simgesi
            const Icon(Icons.arrow_forward_ios, size: 18),
          ],
        ),
      ),
    );
  }
}