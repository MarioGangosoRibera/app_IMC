import 'package:flutter/material.dart';

class PantallaAjustes extends StatefulWidget {
  const PantallaAjustes({super.key});

  @override
  State<PantallaAjustes> createState() => _PantallaAjustesState();
}

class _PantallaAjustesState extends State<PantallaAjustes> {
  String _idioma = 'Español';
  bool _modoOscuro = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ajustes')),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menú', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Formulario'),
              onTap: () => Navigator.pushNamed(context, '/'),
            ),
            ListTile(
              leading: Icon(Icons.calculate),
              title: Text('Cálculo IMC'),
              onTap: () => Navigator.pushNamed(context, '/imc'),
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Ajustes'),
              onTap: () => Navigator.pushNamed(context, '/ajustes'),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _idioma,
              items: const [
                DropdownMenuItem(value: 'Español', child: Text('Español')),
                DropdownMenuItem(value: 'Inglés', child: Text('Inglés')),
              ],
              onChanged: (valor) => setState(() => _idioma = valor!),
              decoration: InputDecoration(labelText: 'Idioma'),
            ),
            SwitchListTile(
              title: Text('Modo oscuro (visual)'),
              value: _modoOscuro,
              onChanged: (valor) => setState(() => _modoOscuro = valor),
            ),
          ],
        ),
      ),
    );
  }
}
