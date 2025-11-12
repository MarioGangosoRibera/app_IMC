import 'package:flutter/material.dart';

class PantallaIMC extends StatefulWidget {
  const PantallaIMC({super.key});

  @override
  State<PantallaIMC> createState() => _PantallaIMCState();
}

class _PantallaIMCState extends State<PantallaIMC> {
  final _formKey = GlobalKey<FormState>();
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();
  final _edadController = TextEditingController();

  String _sexo = 'Masculino';
  String _resultado = '';

  void _calcularIMC() {
    if (_formKey.currentState!.validate()) {
      // Convertimos los valores
      double peso = double.parse(_pesoController.text);
      double altura = double.parse(_alturaController.text);

      double imc = peso / (altura * altura);

      // Clasificación con un Map
      final Map<String, String> clasificacion = {
        'Bajo peso': 'IMC < 18.5',
        'Normal': 'IMC entre 18.5 y 24.9',
        'Sobrepeso': 'IMC entre 25 y 29.9',
        'Obesidad': 'IMC >= 30',
      };

      String estado;
      if (imc < 18.5) {
        estado = 'Bajo peso';
      } else if (imc < 25) {
        estado = 'Normal';
      } else if (imc < 30) {
        estado = 'Sobrepeso';
      } else {
        estado = 'Obesidad';
      }

      setState(() {
        _resultado =
            'Tu IMC es ${imc.toStringAsFixed(1)}\nEstado: $estado\n(${clasificacion[estado]})';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cálculo IMC')),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Menú',
                  style: TextStyle(color: Colors.white, fontSize: 24)),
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
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // PESO
              TextFormField(
                controller: _pesoController,
                decoration: InputDecoration(labelText: 'Peso (kg)'),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Introduce tu peso';
                  } else if (double.tryParse(valor) == null) {
                    return 'Debe ser un número válido';
                  } else if (double.parse(valor) <= 0) {
                    return 'Debe ser mayor que 0';
                  }
                  return null;
                },
              ),

              // ALTURA
              TextFormField(
                controller: _alturaController,
                decoration: InputDecoration(labelText: 'Altura (m)'),
                keyboardType:
                    const TextInputType.numberWithOptions(decimal: true),
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Introduce tu altura';
                  } else if (double.tryParse(valor) == null) {
                    return 'Debe ser un número válido';
                  } else if (double.parse(valor) <= 0) {
                    return 'Debe ser mayor que 0';
                  }
                  return null;
                },
              ),

              // EDAD
              TextFormField(
                controller: _edadController,
                decoration: InputDecoration(labelText: 'Edad'),
                keyboardType: TextInputType.number,
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return 'Introduce tu edad';
                  } else if (int.tryParse(valor) == null) {
                    return 'Debe ser un número entero';
                  } else if (int.parse(valor) <= 0) {
                    return 'Debe ser mayor que 0';
                  }
                  return null;
                },
              ),

              SizedBox(height: 10),

              // SEXO
              DropdownButtonFormField<String>(
                value: _sexo,
                items: const [
                  DropdownMenuItem(value: 'Masculino', child: Text('Masculino')),
                  DropdownMenuItem(value: 'Femenino', child: Text('Femenino')),
                ],
                onChanged: (valor) => setState(() => _sexo = valor!),
                decoration: InputDecoration(labelText: 'Sexo'),
              ),

              SizedBox(height: 20),

              // BOTÓN
              ElevatedButton(
                onPressed: _calcularIMC,
                child: Text('Calcular IMC'),
              ),

              SizedBox(height: 20),

              // RESULTADO
              Text(
                _resultado,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
