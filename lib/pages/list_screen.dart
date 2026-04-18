import 'package:flutter/material.dart'; 
import '../pages/detail_screen.dart'; // Detail ekranı
import '../data/dummy_data.dart'; // Data setimiz

class ListScreen extends StatelessWidget {
  // Dışarıdan hangi kategorinin seçildiği bilgisini alır
  final String categoryName;

  const ListScreen({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    // Tüm yemeklerin olduğu listeden sadece seçilen kategoriye ait olanları ayıklar
    // Bu işlem sayesinde ekranda sadece ilgili gruba ait yemekler görünür
    final filteredRecipes = dummyRecipes
        .where((recipe) => recipe.category == categoryName)
        .toList();

    return Scaffold(
      // Sayfanın en üstünde seçilen kategorinin adını yazan başlık çubuğu
      appBar: AppBar(title: Text("$categoryName Tarifleri")),
      
      // Listeyi ekrana basan ana yapı sadece ekranda görünen öğeleri oluşturur
      body: ListView.builder(
        // Listenin kaç elemandan oluşacağını belirler
        itemCount: filteredRecipes.length,
        // Listedeki her bir eleman için bir kart tasarımı üretir
        itemBuilder: (context, index) {
          // O anki sıradaki yemeğin bilgisini değişkene atar
          final recipe = filteredRecipes[index];
          
          return Card(
            // Kartın kenar boşluklarını ve köşelerinin ne kadar yuvarlak olacağını ayarlar
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              // En soldaki küçük resim alanı
              leading: ClipRRect(
                // Resmin köşelerini kartla uyumlu olması için yuvarlatır
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  recipe.imageUrl,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                ),
              ),
              // Yemeğin kalın yazılan ana başlığı
              title: Text(
                recipe.title,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              // Başlığın hemen altındaki küçük bilgilendirme yazısı
              subtitle: const Text("Tarifi görmek için tıkla"),
              // En sağdaki ileri ok simgesi; sayfanın tıklanabilir olduğunu hissettirir
              trailing: const Icon(Icons.chevron_right),
              // Satıra tıklandığında ne olacağını belirleyen bölüm
              onTap: () {
                // Kullanıcıyı detay sayfasına yönlendirir
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // Detay sayfasına giderken o yemeğin tüm bilgilerini yanına alır
                    builder: (context) => DetailScreen(recipe: recipe),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}