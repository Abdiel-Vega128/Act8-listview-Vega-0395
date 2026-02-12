import 'package:flutter/material.dart';

void main() => runApp(const AppRestaurante());

class AppRestaurante extends StatelessWidget {
  const AppRestaurante({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Restaurante",
        home: Platillos());
  }
}

class Platillos extends StatelessWidget {
  const Platillos({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Restaurante Vega 6-J',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF6D9973),
        leading: IconButton(
          icon: const Icon(Icons.camera_alt, color: Colors.white),
          onPressed: () {
            // Acción para la cámara
          },
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.restaurant, color: Colors.white),
            onPressed: () {
              // Acción para el platillo
            },
          ),
          IconButton(
            icon: const Icon(Icons.fastfood, color: Colors.white),
            onPressed: () {
              // Acción para la comida
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // Elemento 1: Rendimiento
          _buildModernCard(
            icon: Icons.soup_kitchen_sharp,
            color: const Color.fromARGB(255, 0, 0, 0),
            title: 'Espagueti',
            subtitle: 'Espagueti con salsa de tomate',
            onTap: () => print('Clic en Espagueti'),
          ),

          const SizedBox(height: 12),

          // Elemento 2: Ecológico
          _buildModernCard(
            icon: Icons.food_bank,
            color: const Color.fromARGB(255, 0, 0, 0),
            title: 'Albondigas',
            subtitle: 'Albondigas de res',
            onTap: () => print('Clic en Albondigas'),
          ),

          const SizedBox(height: 12),

          // Elemento 3: Notificaciones
          _buildModernCard(
            icon: Icons.water,
            color: const Color.fromARGB(255, 0, 0, 0),
            title: 'Chocolate',
            subtitle: 'chocolate caliente',
            onTap: () => print('Clic en Chocolate'),
          ),

          const SizedBox(height: 12),

          // Elemento 4: Favoritos
          _buildModernCard(
            icon: Icons.soup_kitchen,
            color: const Color.fromARGB(255, 0, 0, 0),
            title: 'Sopa',
            subtitle: 'Sopa de verduras',
            onTap: () => print('Clic en Sopa'),
          ),
        ],
      ),
    );
  }

  Widget _buildModernCard({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4.0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, color: color, size: 40.0),
              const SizedBox(width: 16.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14.0,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}