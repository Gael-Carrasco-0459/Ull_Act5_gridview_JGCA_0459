import 'package:flutter/material.dart';

void main() => runApp(const SpideySaurusApp());

class SpideySaurusApp extends StatelessWidget {
  const SpideySaurusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const SpideySaurusPage(),
    );
  }
}

// Modelo de datos para personalizar cada tarjeta de forma independiente
class SpideyCardData {
  final String title;
  final String subtitle;
  final String imageUrl;
  final int rating;

  SpideyCardData({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.rating,
  });
}

class SpideySaurusPage extends StatelessWidget {
  const SpideySaurusPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Definición manual de las 14 tarjetas independientes
    final List<SpideyCardData> cardsInfo = [
      SpideyCardData(title: "Gorra", subtitle: "Líder del Jurásico", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/gorra.PNG", rating: 5),
      SpideyCardData(title: "Brachiosaurus", subtitle: "Agilidad extrema", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/512iiy13bvL._AC_UF350%2C350_QL80_.jpg", rating: 4),
      SpideyCardData(title: "Raptor", subtitle: "Escudo de red", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/Breakout-Raptor-Jurassic-Park-de-CC.jpg", rating: 4),
      SpideyCardData(title: "T rex", subtitle: "Vuelo arácnido", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/T-Rex-Art-Escala.jpg", rating: 3),
      SpideyCardData(title: "Ticeratops", subtitle: "Cola de impacto", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/Triceratops-Diorama-Art-Escala.jpg", rating: 5),
      SpideyCardData(title: "Calcetas", subtitle: "Cuello largo tejido", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/calcetas.PNG", rating: 2),
      SpideyCardData(title: "Dr pepper", subtitle: "Placas de telaraña", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/dr_pepper.jpg", rating: 4),
      SpideyCardData(title: "Indominus rex", subtitle: "Corredor carmesí", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/indo.PNG", rating: 5),
      SpideyCardData(title: "Palomera 3D", subtitle: "Nandador de redes", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/palomera%20rebirth.jpg", rating: 3),
      SpideyCardData(title: "Palomera", subtitle: "Veneno paralizante", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/palomera.jpg", rating: 4),
      SpideyCardData(title: "T rex", subtitle: "Eco-localizador", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/rex.PNG", rating: 3),
      SpideyCardData(title: "Hoodie", subtitle: "Salto mejorado", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/sudadera.PNG", rating: 2),
      SpideyCardData(title: "Triceratops", subtitle: "Redes submarinas", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/trice.PNG", rating: 5),
      SpideyCardData(title: "Vaso 3D", subtitle: "Fuerza colosal", imageUrl: "https://raw.githubusercontent.com/Gael-Carrasco-0459/imagenes_trabajos/refs/heads/main/vaso%203d.jpg", rating: 5),
    ];

    return Scaffold(
      backgroundColor: Colors.black, // Fondo negro solicitado
      appBar: AppBar(
        backgroundColor: Colors.red, // Header rojo solicitado
        elevation: 4,
        title: const Text(
          "spidey-saurus",
          style: TextStyle(
            color: Colors.white, // Título blanco
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: false, // Alineado a la izquierda
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: cardsInfo.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 columnas
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85, // Ajusta el tamaño vertical
          ),
          itemBuilder: (context, index) {
            return IndependentCard(data: cardsInfo[index]);
          },
        ),
      ),
    );
  }
}

class IndependentCard extends StatelessWidget {
  final SpideyCardData data;

  const IndependentCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, // Tarjeta blanca solicitada
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Imagen desde red
            Image.network(
              data.imageUrl, 
              height: 100, 
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 50),
            ),
            
            // Textos
            Column(
              children: [
                Text(
                  data.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  data.subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                ),
              ],
            ),

            // Estrellitas de calificación
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (starIndex) {
                return Icon(
                  starIndex < data.rating ? Icons.star : Icons.star_border,
                  color: Colors.amber,
                  size: 18,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}