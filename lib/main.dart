import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brandon Alfredo Hernandez',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ============ ENCABEZADO ============
            _buildHeader(),

            const SizedBox(height: 24),

            // ============ TRES TARJETAS COLORIDAS ============
            _buildColorfulCards(),

            const SizedBox(height: 24),

            // ============ DOS SECCIONES GRANDES ============
            Expanded(child: _buildDataSections()),
          ],
        ),
      ),
    );
  }

  // ENCABEZADO: Logo + Nombre + Ícono
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.deepPurple, Colors.purpleAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Logo
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.flutter_dash,
              color: Colors.deepPurple,
              size: 32,
            ),
          ),

          // Nombre de la App
          const Text(
            'Brandon Alfredo Hernandez',
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),

          // Ícono de menú
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.menu, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }

  // TRES TARJETAS COLORIDAS
  Widget _buildColorfulCards() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: _buildCard(
            color: Colors.blue,
            icon: Icons.star,
            title: 'Premium',
            value: '150',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildCard(
            color: Colors.orange,
            icon: Icons.trending_up,
            title: 'Ventas',
            value: '2.5K',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildCard(
            color: Colors.green,
            icon: Icons.people,
            title: 'Usuarios',
            value: '890',
          ),
        ),
      ],
    );
  }

  // TARJETA INDIVIDUAL
  Widget _buildCard({
    required Color color,
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 36),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // DOS SECCIONES GRANDES DE DATOS
  Widget _buildDataSections() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: _buildDataSection(
            title: 'Estadísticas Mensuales',
            icon: Icons.bar_chart,
            gradientColors: [Colors.pink, Colors.pinkAccent],
            content: _buildStatsList(),
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: _buildDataSection(
            title: 'Actividad Reciente',
            icon: Icons.notifications_active,
            gradientColors: [Colors.teal, Colors.tealAccent],
            content: _buildActivityList(),
          ),
        ),
      ],
    );
  }

  // SECCIÓN DE DATOS INDIVIDUAL
  Widget _buildDataSection({
    required String title,
    required IconData icon,
    required List<Color> gradientColors,
    required Widget content,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: gradientColors[0].withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Expanded(child: content),
        ],
      ),
    );
  }

  // LISTA DE ESTADÍSTICAS
  Widget _buildStatsList() {
    return ListView(
      children: [
        _buildStatItem('Ingresos', '\$12,450', Icons.attach_money),
        _buildStatItem('Nuevos Clientes', '45', Icons.person_add),
        _buildStatItem('Productos Vendidos', '328', Icons.shopping_cart),
        _buildStatItem('Calificación', '4.8 ⭐', Icons.star_rate),
      ],
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 12),
              Text(
                label,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // LISTA DE ACTIVIDADES
  Widget _buildActivityList() {
    return ListView(
      children: [
        _buildActivityItem('Nuevo pedido recibido', 'Hace 5 min'),
        _buildActivityItem('Usuario registrado', 'Hace 15 min'),
        _buildActivityItem('Pago procesado', 'Hace 1 hora'),
        _buildActivityItem('Reseña recibida', 'Hace 2 horas'),
      ],
    );
  }

  Widget _buildActivityItem(String activity, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              activity,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          Text(
            time,
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
