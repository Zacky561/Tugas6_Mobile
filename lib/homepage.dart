import 'package:flutter/material.dart';
import 'package:tugas6mobile/detail_page.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // true = tampilan Grid, false = tampilan List
  bool isGrid = false;

  static const List<Map<String, Object>> makanan = [
    {
      'nama': 'Nasi Goreng',
      'harga': 12000,
      'img': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaewAFj9KWHPrFFMAM53z7VRoVSQpequc6hSXnQn3UNA&s=10',
      'deskripsi': 'Nasi goreng dengan telur ceplok, kerupuk, dan bumbu yang diracik oleh saya sendiri.',
    },
    {
      'nama': 'Sosis Bakar',
      'harga': 10000,
      'img': 'https://i0.wp.com/resepkoki.id/wp-content/uploads/2021/12/Resep-Sosis-Bakar.jpg?fit=944%2C1259&ssl=1',
      'deskripsi': 'Sosis yang dibakar dengan saus pedas dan mayonnaise, memberikan rasa yang lezat dan aroma yang menggugah selera.',
    },
    {
      'nama': 'Sate Taichan',
      'harga': 20000,
      'img': 'https://images.alodokter.com/dk0z4ums3/image/upload/v1770972387/attached_image/sate-taichan-nilai-gizi-dan-tips-mengonsumsinya-0-alodokter.jpg',
      'deskripsi': 'Sate Taichan yang padat dengan kelembutan potongan daging ayam nya yang populer.',
    },
    {
      'nama': 'Nasi Ayam Geprek',
      'harga': 15000,
      'img': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQHCsvNEyPBqRdpvqgAHulGs4yd5MTYqaIjBFhYF3GTww&s=10',
      'deskripsi': 'Ayam goreng tepung krispi yang dihancurkan sampai remuk dan menyatu dengan sambal, selada, tomat, dan timun.',
    },
    {
      'nama': 'Mie Goreng',
      'harga': 7000,
      'img': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTseMp8FEntX1lP2vPjvQn71pWPRHD5gQGrirhKqflQlA&s=10',
      'deskripsi': 'Indomie goreng dengan tambahan telur, sayuran, dan bumbu yang khas, memberikan cita rasa yang lezat dan memuaskan.',
    },
    {
      'nama': 'Mie Kuah',
      'harga': 7000,
      'img': 'https://i0.wp.com/i.gojekapi.com/darkroom/gofood-indonesia/v2/images/uploads/3366bd93-b074-4be8-9aa7-3c5337d7614c_Go-Biz_20220228_131814.jpeg',
      'deskripsi': 'Indomie kuah dengan tambahan telur, sayuran, dan bumbu yang khas, memberikan cita rasa yang lezat dan memuaskan.',
    },
    {
      'nama': 'Josu',
      'harga': 5000,
      'img': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbVjU8AEKXr9_VzaiycJImdmDwovT9B2IATtSWN6DdVgE35pMW8IvXBn4&s=10',
      'deskripsi': 'Extrajoss dengan tambahan susu kental manis, memberikan rasa yang menyegarkan dan energi tambahan untuk tubuh.',
    },
    {
      'nama': 'Teh Tarik',
      'harga': 5000,
      'img': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRilgS5qyBSvRBMqwb4KU-ZNFtdQk5Wvqw4UiGY3bSyJFTaU8tcZlKaUAFs&s=10',
      'deskripsi': 'Teh Tarik dengan rasa yang khas dan aroma yang menggugah selera.',
    },
    {
      'nama': 'Kentang Goreng',
      'harga': 12000,
      'img': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBj_0Go-hlYTNGo0hmY_4Lxrf_ETXuXimI26i4yomHO0HR7_jAaWeuvX1e&s=10',
      'deskripsi': 'Kentang goreng yang renyah dan gurih, cocok sebagai pelengkap makanan.',
    },
  ];

  static String formatRupiah(int harga) {
    final angka = harga.toString();
    var hasil = '';

    for (var i = 0; i < angka.length; i++) {
      hasil += angka[i];
      final sisa = angka.length - i - 1;

      if (sisa > 0 && sisa % 3 == 0) {
        hasil += '.';
      }
    }

    return 'Rp $hasil';
  }

  // Satu fungsi navigasi dipakai oleh List MAUPUN Grid
  void _bukaDetail(Map<String, Object> item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPage(
          nama: item['nama'] as String,
          harga: formatRupiah(item['harga'] as int),
          img: item['img'] as String,
          deskripsi: item['deskripsi'] as String,
        ),
      ),
    );
  }

  Widget _gambarFallback(double size, double iconSize, IconData icon) {
    return Container(
      width: size,
      height: size,
      color: const Color(0xFFFFE0B2),
      child: Icon(icon, color: const Color(0xFF795548), size: iconSize),
    );
  }

  Widget _badgeHarga(int harga, double fontSize) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE0B2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        formatRupiah(harga),
        style: TextStyle(
          color: const Color(0xFFE65100),
          fontWeight: FontWeight.bold,
          fontSize: fontSize,
        ),
      ),
    );
  }

  // ===== Item tampilan LIST =====
  Widget _itemList(Map<String, Object> item) {
    final nama = item['nama'] as String;
    final harga = item['harga'] as int;
    final img = item['img'] as String;
    final deskripsi = item['deskripsi'] as String;

    return Card(
      color: Colors.white,
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _bukaDetail(item),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  img,
                  width: 95,
                  height: 95,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _gambarFallback(95, 35, Icons.restaurant),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nama,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4E342E),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      deskripsi,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 9),
                    _badgeHarga(harga, 14),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Color(0xFF795548)),
            ],
          ),
        ),
      ),
    );
  }

  // ===== Item tampilan GRID =====
  Widget _itemGrid(Map<String, Object> item) {
    final nama = item['nama'] as String;
    final harga = item['harga'] as int;
    final img = item['img'] as String;

    return Card(
      color: Colors.white,
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _bukaDetail(item),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.network(
                img,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: const Color(0xFFFFE0B2),
                  child: const Icon(
                    Icons.restaurant,
                    color: Color(0xFF795548),
                    size: 40,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4E342E),
                    ),
                  ),
                  const SizedBox(height: 6),
                  _badgeHarga(harga, 13),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.restaurant_menu),
        title: const Text(
          'Angkringan Zacky',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: isGrid ? 'Tampilan List' : 'Tampilan Grid',
            icon: Icon(isGrid ? Icons.view_list : Icons.grid_view),
            onPressed: () => setState(() => isGrid = !isGrid),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF795548),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Selamat Datang!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Nikmati makanan dan minuman favoritmu di Angkringan Zacky.',
                          style: TextStyle(
                            color: Color(0xFFFFE0B2),
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.local_dining, color: Color(0xFFFFCA28)),
                            SizedBox(width: 8),
                            Text(
                              'Enak, Murah, dan Mengenyangkan!',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Row(
                    children: [
                      Icon(Icons.restaurant, color: Color(0xFF795548)),
                      SizedBox(width: 8),
                      Text(
                        'Daftar Menu',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4E342E),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: isGrid
                ? SliverGrid(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.82,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _itemGrid(makanan[i]),
                      childCount: makanan.length,
                    ),
                  )
                : SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, i) => _itemList(makanan[i]),
                      childCount: makanan.length,
                    ),
                  ),
          ),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: Text(
                  'Terima kasih sudah berkunjung ❤️',
                  style: TextStyle(color: Colors.brown),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
