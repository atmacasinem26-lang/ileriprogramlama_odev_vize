// Recipe adında bir sınıf oluşturuyoruz bu bizim yemek tariflerimizin taslağıdır
class Recipe {
  // Final kelimesi, bu özelliklerin yemek oluşturulduktan sonra değiştirilemeyeceğini belirtir
  
  // Yemeğin ekranda görünecek olan adı
  final String title;
  
  // Yemeğin nasıl yapıldığını anlatan detaylı metin
  final String description;
  
  // Telefonun hafızasındaki resmin dosya yolu (Örn: assets/images/sufle.jpg)
  final String imageUrl;
  
  // Yemeğin hangi gruba ait olduğu tatlı, sıcak, soğuk
  final String category; 

// Yeni bir yemek oluşturulurken bu bilgilerin verilmesini zorunlu tutar
  Recipe({
    // required ifadesi bu bilgiler olmadan bir yemek kaydı oluşturulamaz demektir
    required this.title, 
    required this.description, 
    required this.imageUrl,
    required this.category,
  });
}