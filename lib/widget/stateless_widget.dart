import 'package:material_ui/material_ui.dart'; //berfungsi untuk menyediakan widgets dan komponen UI yang dapat digunakan dalam aplikasi Flutter.

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Belajar Widget"),),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 128,
            color: Colors.red,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Selamat Datang", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),),
                  SizedBox(height: 8,),
                  Text("Ini adalah halaman selamat datang", style: TextStyle(fontSize: 16),),
                ],
              ),
            ),
          ),
          Icon(Icons.share),
          TextButton.icon(onPressed: () {}, label: Text("Klik Sekarang")),
          Image.network("https://images.unsplash.com/photo-1783638204102-c20f956b5663?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D")
        ],
      ),

    ); 
    }//widget kerangka dasar untuk membuat halaman aplikasi Flutter, menyediakan struktur dasar seperti AppBar, Body, dan BottomNavigationBar.
  }


//keterangan
//class = keyword penamaan kelas
//WelcomePage = nama kelas
//extends = menandakan class mewarisi dari class lain
//statelessWidget = widget utama yang digunakan membuat widget lain tanpa state internal yang dapat berubah

//keterangan constructor
//const = memungkinkan pembuatan instance konstan
//WelcomePage = nama constructor
//() = name parameter constructor
//super.key = meneruskan parameter key ke superclass (StatelessWidget) untuk mengidentifikasi widget secara unik dalam widget tree.