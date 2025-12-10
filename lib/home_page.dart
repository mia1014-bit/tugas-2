import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, String>> bukuList = [
    {
      'judul': 'Laskar Pelangi',
      'penulis': 'Andrea Hirata',
      'harga': 'Rp 85.000',
      'gambar': 'assets/laskar_pelangi.jpeg',
      'deskripsi':
      'Novel legendaris yang menceritakan perjuangan sekelompok anak Belitung menuntut ilmu di tengah keterbatasan. Kisah ini mengajarkan semangat, harapan, dan arti pendidikan sebagai cahaya masa depan.'
    },
    {
      'judul': 'Bumi Manusia',
      'penulis': 'Pramoedya Ananta Toer',
      'harga': 'Rp 90.000',
      'gambar': 'assets/bumi_manusia.jpeg',
      'deskripsi':
      'Kisah Minke, pemuda pribumi yang berjuang melawan ketidakadilan kolonial melalui cinta, intelektualitas, dan keberanian. Sebuah karya sastra monumental yang menggugah jiwa.'
    },
    {
      'judul': 'Negeri 5 Menara',
      'penulis': 'Ahmad Fuadi',
      'harga': 'Rp 70.000',
      'gambar': 'assets/negeri_5_menara.jpeg',
      'deskripsi':
      'Perjalanan Alif dan teman-temannya di Pondok Madani mengajarkan arti tekad dan mimpi besar. Dengan semboyan “Man Jadda Wajada”, siapa pun bisa sukses dengan kesungguhan hati.'
    },
    {
      'judul': 'Ayat-Ayat Cinta',
      'penulis': 'Habiburrahman El Shirazy',
      'harga': 'Rp 75.000',
      'gambar': 'assets/ayat_ayat_cinta.jpeg',
      'deskripsi':
      'Kisah cinta Islami yang sarat nilai moral dan keimanan. Fahri, mahasiswa Indonesia di Mesir, menghadapi ujian cinta dan kejujuran dalam balutan kisah yang menyentuh.'
    },
    {
      'judul': 'Rindu',
      'penulis': 'Tere Liye',
      'harga': 'Rp 88.000',
      'gambar': 'assets/rindu.jpeg',
      'deskripsi':
      'Novel yang membawa pembaca dalam perjalanan spiritual menuju keikhlasan. Penuh hikmah, cinta, dan penantian yang menenangkan hati.'
    },
    {
      'judul': 'Sang Pemimpi',
      'penulis': 'Andrea Hirata',
      'harga': 'Rp 78.000',
      'gambar': 'assets/sang_pemimpi.jpeg',
      'deskripsi':
      'Lanjutan kisah Laskar Pelangi tentang Ikal dan Arai yang berjuang mewujudkan impian besar mereka. Kisah yang menginspirasi dan menyentuh jiwa.'
    },
    {
      'judul': 'Hujan',
      'penulis': 'Tere Liye',
      'harga': 'Rp 82.000',
      'gambar': 'assets/hujan.jpeg',
      'deskripsi':
      'Sebuah kisah cinta dan kehilangan di dunia masa depan. Lail belajar arti cinta sejati, ikhlas, dan keteguhan hati dalam menghadapi kehilangan.'
    },
    {
      'judul': 'Pulang',
      'penulis': 'Tere Liye',
      'harga': 'Rp 80.000',
      'gambar': 'assets/pulang.jpeg',
      'deskripsi':
      'Kisah Bujang, anak muda dari dunia keras yang menemukan makna rumah, keluarga, dan pengampunan. Penuh filosofi dan nilai-nilai kehidupan.'
    },
    {
      'judul': 'Laut Bercerita',
      'penulis': 'Leila S. Chudori',
      'harga': 'Rp 95.000',
      'gambar': 'assets/laut_bercerita.jpeg',
      'deskripsi':
      'Kisah menyayat tentang perjuangan dan kehilangan di masa kelam Indonesia. Dengan bahasa yang indah, novel ini menjadi bentuk penghormatan bagi keberanian.'
    },
    {
      'judul': 'Koala Kumal',
      'penulis': 'Raditya Dika',
      'harga': 'Rp 60.000',
      'gambar': 'assets/koala_kumal.jpeg',
      'deskripsi':
      'Kumpulan kisah lucu dan menyentuh tentang cinta dan patah hati dengan gaya khas Raditya Dika. Ringan, menghibur, tapi penuh makna.'
    },
  ];

  List<Map<String, String>> hasilPencarian = [];

  @override
  void initState() {
    super.initState();
    hasilPencarian = List.from(bukuList);
  }

  void _filterBuku(String query) {
    final hasil = bukuList.where((buku) {
      final input = query.toLowerCase();
      return buku['judul']!.toLowerCase().contains(input) ||
          buku['penulis']!.toLowerCase().contains(input);
    }).toList();
    setState(() => hasilPencarian = hasil);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF4A90E2),
        title: const Text(
          '📚 Katalog Buku',
          style: TextStyle(
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        elevation: 3,
        shadowColor: Colors.black26,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: _filterBuku,
              style: const TextStyle(fontFamily: 'Poppins'),
              decoration: InputDecoration(
                hintText: 'Cari buku atau penulis...',
                hintStyle: const TextStyle(fontFamily: 'Poppins'),
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: hasilPencarian.length,
              itemBuilder: (context, index) {
                final buku = hasilPencarian[index];
                return Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  child: Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5,
                    shadowColor: Colors.black26,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(10),
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          buku['gambar']!,
                          width: 65,
                          height: 95,
                          fit: BoxFit.cover,
                        ),
                      ),
                      title: Text(
                        buku['judul']!,
                        style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: Color(0xFF1E3A5F),
                        ),
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              buku['penulis']!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              buku['harga']!,
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4A90E2),
                              ),
                            ),
                          ],
                        ),
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios_rounded,
                          color: Color(0xFF4A90E2), size: 18),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPage(buku: buku),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}