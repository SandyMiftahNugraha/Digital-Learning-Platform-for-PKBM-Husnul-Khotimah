import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar dengan warna biru dan teks putih yang lebih estetik
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          'Profil Sekolah',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 20,
            letterSpacing: 1,
          ),
        ),
      ),

      // Body dengan padding dan scrollable
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo sekolah di tengah
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/logopkbm.png'),
              ),
            ),
            SizedBox(height: 20),

            // Nama sekolah
            Center(
              child: Text(
                'PKBM Khusnul Khotimah',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[700],
                ),
              ),
            ),
            SizedBox(height: 30),

            // Tentang Kami
            Text(
              'Tentang Kami',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Divider(color: Colors.blue, thickness: 2),
            SizedBox(height: 10),
            Text(
              'PKBM Khusnul Khotimah adalah lembaga pendidikan nonformal yang berfokus pada pendidikan kesetaraan dan pengembangan keterampilan masyarakat. Kami berkomitmen untuk memberikan akses pendidikan yang fleksibel dan berkualitas bagi semua kalangan.',
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.justify,
            ),

            SizedBox(height: 25),

            // Visi & Misi
            Text(
              'Visi & Misi',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Divider(color: Colors.blue, thickness: 2),
            SizedBox(height: 10),

            Text(
              'Visi:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              'Menjadi pusat pendidikan kesetaraan yang unggul dan berdaya saing, serta berkontribusi dalam pengembangan sumber daya manusia yang mandiri dan berkarakter.',
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 15),
            Text(
              'Misi:',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Text(
              '1. Menyelenggarakan program pendidikan kesetaraan yang efektif dan efisien.\n'
              '2. Mengembangkan keterampilan peserta didik sesuai kebutuhan dunia kerja dan masyarakat.\n'
              '3. Meningkatkan kualitas sumber daya manusia melalui pembelajaran yang inovatif dan inklusif.\n'
              '4. Memanfaatkan teknologi informasi untuk mendukung proses belajar mengajar.',
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.justify,
            ),

            SizedBox(height: 25),

            // Tentang Aplikasi
            Text(
              'Tentang Aplikasi Smart Education Hub',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Divider(color: Colors.blue, thickness: 2),
            SizedBox(height: 10),
            Text(
              'Smart Education Hub adalah platform pembelajaran digital yang dikembangkan untuk mendukung kegiatan belajar mengajar di PKBM Khusnul Khotimah. Aplikasi ini menyediakan berbagai fitur seperti modul pembelajaran digital, latihan soal interaktif, forum diskusi, dan evaluasi hasil belajar yang dapat diakses secara fleksibel oleh peserta didik.',
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.justify,
            ),
            SizedBox(height: 10),
            Text(
              'Dengan aplikasi ini, peserta didik dapat belajar mandiri kapan saja dan di mana saja, sehingga meningkatkan efektivitas dan kualitas pembelajaran. Selain itu, aplikasi juga memudahkan pengelolaan materi dan komunikasi antara pengajar dan peserta didik.',
              style: TextStyle(fontSize: 16, height: 1.5),
              textAlign: TextAlign.justify,
            ),

            SizedBox(height: 30),

            // Tombol Hubungi Kami
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: tambahkan navigasi kontak jika diperlukan
                },
                icon: Icon(Icons.info_outline),
                label: Text('Hubungi Kami'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                  textStyle: TextStyle(fontSize: 16),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
