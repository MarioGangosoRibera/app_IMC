import 'package:flutter/material.dart';

class PantallaFormulario extends StatefulWidget {
  const PantallaFormulario({super.key});

  @override
  State<PantallaFormulario> createState() => _PantallaFormularioState();
}

class _PantallaFormularioState extends State<PantallaFormulario> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _loginController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String _terminos = 'No aceptar términos';

  final RegExp emailRegex =
      RegExp(r'^[a-zA-Z0-9._%-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$');
  final RegExp passwordRegex = RegExp(r'^(?=.*[^A-Za-z0-9]).{8,}$');

  void _borrarCampos() {
    _emailController.clear();
    _loginController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
    setState(() {
      _terminos = 'No aceptar términos';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Formulario de Registro')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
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
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                // EMAIL
                TextFormField(
                  controller: _emailController,
                  decoration:
                      InputDecoration(labelText: 'Correo electrónico'),
                  validator: (valor) {
                    if (valor == null || valor.isEmpty) {
                      return 'Introduce un correo';
                    } else if (!emailRegex.hasMatch(valor)) {
                      return 'Correo inválido';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                // LOGIN
                TextFormField(
                  controller: _loginController,
                  decoration: InputDecoration(labelText: 'Nombre de usuario'),
                  validator: (valor) {
                    if (valor == null || valor.isEmpty) {
                      return 'Introduce un nombre';
                    } else if (valor.toLowerCase() == 'admin') {
                      return 'El usuario "admin" no está permitido';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                // CONTRASEÑA
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(labelText: 'Contraseña'),
                  validator: (valor) {
                    if (valor == null || valor.isEmpty) {
                      return 'Introduce una contraseña';
                    } else if (!passwordRegex.hasMatch(valor)) {
                      return 'Debe tener al menos 8 caracteres y un símbolo';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                // CONFIRMAR CONTRASEÑA
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: true,
                  decoration:
                      InputDecoration(labelText: 'Confirmar contraseña'),
                  validator: (valor) {
                    if (valor != _passwordController.text) {
                      return 'Las contraseñas no coinciden';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                // DROPDOWN
                DropdownButtonFormField<String>(
                  value: _terminos,
                  items: const [
                    DropdownMenuItem(
                        value: 'Aceptar términos',
                        child: Text('Aceptar términos')),
                    DropdownMenuItem(
                        value: 'No aceptar términos',
                        child: Text('No aceptar términos')),
                  ],
                  onChanged: (valor) {
                    setState(() {
                      _terminos = valor!;
                    });
                  },
                  decoration: InputDecoration(labelText: 'Términos'),
                ),
                SizedBox(height: 30),
                // BOTONES
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                                content: Text('Formulario válido ✅')));
                          }
                        },
                        child: Text('Enviar')),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.redAccent),
                      onPressed: _borrarCampos,
                      child: Text('Borrar'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
