import 'package:flutter/material.dart';

void main() => runApp(const AeroBryanApp());

class AeroBryanApp extends StatelessWidget {
  const AeroBryanApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos los colores base para mantener la armonía
    const Color primaryBlue = Color(0xFF003580); // Azul Marino Profundo
    const Color accentBlue = Color(0xFF00A1E4);  // Azul Cielo Brillante
    const Color lightGrey = Color(0xFFF2F2F2);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        backgroundColor: Colors.white,
        
        // --- Barra Superior ---
        appBar: AppBar(
          backgroundColor: primaryBlue,
          elevation: 4,
          title: const Text(
            'AERO-BRYAN', 
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2, color: Colors.white)
          ),
          centerTitle: true,
          actions: const [
            Icon(Icons.shopping_cart_outlined, color: Colors.white),
            SizedBox(width: 20),
          ],
        ),

        body: Column(
          children: [
            // --- Pestañas: Vuelos, Reservas, Ciudades ---
            Container(
              color: primaryBlue.withOpacity(0.05),
              child: Row(
                children: [
                  _buildTab('VUELOS', primaryBlue, true),
                  _buildTab('RESERVAS', primaryBlue, false),
                  _buildTab('CIUDADES', primaryBlue, false),
                ],
              ),
            ),

            // --- Banner: 10% EN TODOS LOS VUELOS ---
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [primaryBlue, accentBlue],
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text('10%', style: TextStyle(fontSize: 70, fontWeight: FontWeight.bold, color: Colors.white)),
                    Text(
                      'EN TODOS LOS VUELOS', 
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500, color: Colors.white, letterSpacing: 1.5)
                    ),
                  ],
                ),
              ),
            ),

            // --- Sección: IMAGEN (Simulada con un degradado suave) ---
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: lightGrey,
                  border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.flight_takeoff, size: 80, color: primaryBlue.withOpacity(0.3)),
                      const Text('DESTINOS TOP', style: TextStyle(fontSize: 20, color: Colors.grey, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ),

            // --- Sección: INFORMACIÓN ---
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'PRÓXIMAS SALIDAS', 
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: primaryBlue)
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Consulta disponibilidad en tiempo real.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 16, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),

            // --- Barra de Navegación Inferior ---
            Container(
              height: 70,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  Icon(Icons.home, size: 30, color: primaryBlue),
                  Icon(Icons.search, size: 30, color: Colors.grey),
                  Icon(Icons.favorite_border, size: 30, color: Colors.grey),
                  Icon(Icons.person_outline, size: 30, color: Colors.grey),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar mejorado para las pestañas
  Widget _buildTab(String text, Color color, bool isActive) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? color : Colors.transparent, 
              width: 3
            ),
          ),
        ),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.bold, 
            fontSize: 14,
            color: isActive ? color : Colors.grey,
          ),
        ),
      ),
    );
  }
}