import 'package:flutter/material.dart';

void main() {
  runApp(const FraganceApp());
}

class FraganceApp extends StatelessWidget {
  const FraganceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        // Colores basados en el boceto (verde oscuro/petróleo y blanco)
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF004D40),
          primary: const Color(0xFF004D40),
        ),
      ),
      home: const CarritoScreen(),
    );
  }
}

// 1. Creación de la Clase Producto
class Producto {
  final String titulo;
  final String subtitulo;
  final String imgUrl;

  Producto({
    required this.titulo,
    required this.subtitulo,
    required this.imgUrl,
  });
}

class CarritoScreen extends StatelessWidget {
  const CarritoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 2. Lista de "diccionarios" (Objetos de la clase Producto)
    final List<Producto> productos = [
      Producto(
        titulo: "Armani Code",
        subtitulo: "Fragancia Intensa - 100ml",
        imgUrl: "https://images.unsplash.com/photo-1594035910387-fea47794261f?q=80&w=200",
      ),
      Producto(
        titulo: "Stronger With You",
        subtitulo: "Eau de Toilette - 50ml",
        imgUrl: "https://images.unsplash.com/photo-1541604193435-22287d32c2c2?q=80&w=200",
      ),
      Producto(
        titulo: "YSL Myself",
        subtitulo: "Nuevo Lanzamiento - 100ml",
        imgUrl: "https://images.unsplash.com/photo-1523293182086-7651a899d37f?q=80&w=200",
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        title: const Text("FRAGANCE UK", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: const [
          Icon(Icons.person_outline, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.shopping_cart_outlined, color: Colors.white),
          SizedBox(width: 15),
          Icon(Icons.menu, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "CARRITO DE COMPRAS",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 1.2),
            ),
          ),
          const Icon(Icons.shopping_cart, size: 80, color: Colors.black87),
          const SizedBox(height: 20),
          
          // 3. Columna que inserta las 3 filas/tarjetas
          Expanded(
            child: ListView.builder(
              itemCount: productos.length,
              itemBuilder: (context, index) {
                return ItemPerfume(producto: productos[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Widget personalizado para cada Tarjeta
class ItemPerfume extends StatelessWidget {
  final Producto producto;

  const ItemPerfume({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      elevation: 5, // Sombreado solicitado
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row( // Fila principal de la tarjeta
          children: [
            // Imagen a la izquierda (Imagen desde la red)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                producto.imgUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 20),
            
            // Columna a la derecha con 2 filas de texto
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start, // Alineado a la izquierda
                children: [
                  Text(
                    producto.titulo,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    producto.subtitulo,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 10),
                  
                  // Botones como en tu dibujo
                  Row(
                    children: [
                      OutlinedButton(
                        onPressed: () {}, 
                        child: const Text("COMPRAR", style: TextStyle(fontSize: 12))
                      ),
                      const SizedBox(width: 10),
                      OutlinedButton(
                        onPressed: () {}, 
                        child: const Text("DETALLES", style: TextStyle(fontSize: 12))
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}