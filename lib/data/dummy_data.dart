// Modeli import ettim 
import '../data/model.dart'; 

// Verileri ekranlarda kullanmak için 
//dataset olarak oluşturdum modele uygun tutup bir liste içinde yazdım
final List<Recipe> dummyRecipes = [
  Recipe(
    title: 'Akışkan Sufle', // Yemek adı
    category: 'Tatlı', // Kategorisi
    description: '100g bitter çikolatayı tereyağı ile benmari usulü eritin. 2 yumurta ve şekeri çırpıp çikolatayla birleştirin. 1 yemek kaşığı un ekleyip 180 derece fırında 10 dakika pişirin. Dışı pişmiş, içi tamamen akışkan harika bir kıvam elde edeceksiniz.',
    // Tarif metini
    imageUrl: 'lib/assets/images/sufleee.jpg',  // Görsel konumu
  ),
  Recipe(
    title: 'Çilekli Magnolia',
    category: 'Tatlı',
    description: 'Süt, şeker ve nişasta ile hazırlanan ipeksi muhallebiye piştikten sonra krema ekleyip çırpın. Bebe bisküvilerini ufalayın. Kup bardaklarına bisküvi, taze çilek dilimleri ve muhallebiyi kat kat dizerek servis edin.',
    imageUrl: 'lib/assets/images/cileklimangolia.jpg',
  ),
  Recipe(
    title: 'Orijinal Tiramisu',
    category: 'Tatlı',
    description: 'Kedidili bisküvilerini sert bir espresso ile ıslatın. Labne peyniri, yumurta sarısı ve şekerle hazırladığınız yoğun kremayı bisküvilerin üzerine yayın. En az 6 saat dinlendirip servis öncesi üzerine bolca kakao eleyin.',
    imageUrl: 'lib/assets/images/orginaltiramisu.jpg',
  ),
  Recipe(
    title: 'San Sebastian Cheesecake',
    category: 'Tatlı',
    description: 'Bol miktarda krem peynir, krema ve şeker içeren harcı yüksek ısıdaki fırında dışı tamamen yanana kadar pişirin. İçi sallanan ve kremsi dokuda kalan bu tatlıyı oda sıcaklığında dinlendirip servis yapın.',
    imageUrl: 'lib/assets/images/sansebastiancheesecake.jpg',
  ),
  Recipe(
    title: 'Antep Fıstıklı Baklava',
    category: 'Tatlı',
    description: 'İncecik açılmış 40 kat yufkanın arasına bolca boz fıstık ekleyin. Sade yağ ile fırınlanan baklavayı nar gibi kızardıktan sonra sıcak şerbetle buluşturun. Çıtır sesini duyduğunuzda servise hazırdır.',
    imageUrl: 'lib/assets/images/fistiklibaklava.jpg',
  ),

  Recipe(
    title: 'Süzme Mercimek Çorbası',
    category: 'Sıcak',
    description: 'Mercimek, soğan ve havuçları haşlayıp blenderdan geçirin. Tereyağında yakılmış pul biber ve nane sosu ile sıcak servis yapın. Yanına bir dilim limon eklemeyi unutmayın.',
    imageUrl: 'lib/assets/images/suzmelimercimek.jpg',
  ),
  Recipe(
    title: 'Pizza Margherita',
    category: 'Sıcak',
    description: 'İncecik açılan hamurun üzerine taze domates sosu, mozzarella peyniri ve fesleğen yapraklarını dizin. Yüksek ısılı fırında kenarları çıtırlaşana kadar yaklaşık 10-12 dakika pişirin.',
    imageUrl: 'lib/assets/images/pizzamargarita.jpg',
  ),
  Recipe(
    title: 'Classic Cheeseburger',
    category: 'Sıcak',
    description: '150 gramlık dana köftenizi döküm tavada pişirin. Köfte üzerine cheddar peynirini koyup eritin. Karamelize soğan ve marul ile sıcak hamburger ekmeği arasında birleştirerek servis edin.',
    imageUrl: 'lib/assets/images/classiccheeseburger.jpg',
  ),
  Recipe(
    title: 'Kremalı Mantarlı Tavuk',
    category: 'Sıcak',
    description: 'Jülyen doğranmış tavukları soteleyin. İçine taze mantarları ve kremayı ekleyip sos koyulaşana kadar pişirin. Taze kekik ve karabiber ile lezzetini doruğa çıkarın.',
    imageUrl: 'lib/assets/images/creamychicken.jpg',
  ),
  Recipe(
    title: 'Kıymalı Lazanya',
    category: 'Sıcak',
    description: 'Bolognese sos ve beşamel sosu lazanya yaprakları arasına kat kat dizin. En üst kata bolca kaşar peyniri serpip fırında üzeri tamamen kızarana kadar yaklaşık 30 dakika pişirin.',
    imageUrl: 'lib/assets/images/kiymalilazanya.jpg',
  ),
  Recipe(
    title: 'Naneli Buzlu Limonata',
    category: 'Soğuk',
    description: 'Limon suları, rendelenmiş limon kabukları ve şekeri özleşene kadar karıştırın. Soğuk su ekleyip süzgeçten geçirin. İçine bolca taze nane ve buz küpleri ekleyerek buz gibi servis yapın.',
    imageUrl: 'lib/assets/images/limonade.jpg',
  ),
  Recipe(
    title: 'Izgara Tavuklu Sezar Salata',
    category: 'Soğuk',
    description: 'Yedikule marullarını Sezar sos ile harmanlayın. Üzerine ızgara tavuk dilimleri, kruton ekmekler ve parmesan peyniri serpiştirerek soğuk ve doyurucu bir öğün oluşturun.',
    imageUrl: 'lib/assets/images/izgaratavuklusezarsalata.jpg',
  ),
  Recipe(
    title: 'Zeytinyağlı Yaprak Sarma',
    category: 'Soğuk',
    description: 'Kuş üzümü ve dolmalık fıstıklı iç harcı asma yapraklarına incecik sarın. Zeytinyağı ve limon dilimleri eşliğinde kısık ateşte pişirin. Soğuduktan sonra servis tabağına alın.',
    imageUrl: 'lib/assets/images/sarma.jpg',
  ),
  Recipe(
    title: 'Karamel Soslu Cold Brew',
    category: 'Soğuk',
    description: '12 saat boyunca soğuk suda demlenmiş kahveyi buz dolu bir bardağa alın. Üzerine bir miktar soğuk süt ve karamel şurubu ekleyerek serinletici kahve keyfini yaşayın.',
    imageUrl: 'lib/assets/images/caramelcoldbrew.jpg',
  ),
  Recipe(
    title: 'Yoğurtlu Haydari',
    category: 'Soğuk',
    description: 'Süzme yoğurdun içine ezilmiş beyaz peynir, sarımsak ve dereotu ekleyin. Tereyağında yakılmış naneyi üzerine gezdirip buzdolabında soğuttuktan sonra servis edin.',
    imageUrl: 'lib/assets/images/haydari.jpg',
  ),
];