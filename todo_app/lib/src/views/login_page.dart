import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/src/shared/utils.dart';
import 'package:todo_app/src/widgets/custom_textfield.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final correoController = TextEditingController();
  final contrasenaController = TextEditingController();

  void _handleLogin(BuildContext context) {


    // validaciones

    if (correoController.text.isEmpty) {
      Utils.showSnackBar(
        context: context,
        title: "El correo electrónico es obligatorio",
        color: Colors.red,
      );
      return;
    }

    if (!correoController.text.contains('@')) {
      Utils.showSnackBar(
        context: context,
        title: "Ingresa un correo electrónico válido",
        color: Colors.red,
      );
      return;
    }

    if (contrasenaController.text.isEmpty) {
      Utils.showSnackBar(
        context: context,
        title: "La contraseña es obligatoria",
        color: Colors.red,
      );
      return;
    }

    
    //correo y contrasena cuenta
    if (correoController.text != "jorge.moya@unah.hn" || contrasenaController.text != "20212030868") {
      Utils.showSnackBar(
        context: context,
        title: "correo o contraseña incorrectos",
        color: Colors.red,
      );
      return;
    }

    // login exitoso
    Utils.showSnackBar(
      context: context,
      title: "Inicio de sesión exitoso",
      color: Colors.green,
    );

    
    context.go('/todos');
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 192, 236, 255),
      resizeToAvoidBottomInset: false,
      body: Stack(
        
        children: [
          // container de fondo
          Container(
            height: size.height * 0.45,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50),
                bottomRight: Radius.circular(50),
              ),
              image: DecorationImage(
                
                image: AssetImage('lib/src/imagenes/fondoLogin.jpg'),
                
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          // mitad inferior fondo
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: size.height * 0.55,
              color: Color.fromARGB(255, 206, 240, 255),
            ),
          ),

          // Contenido principal
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    SizedBox(height: size.height * 0.12),

                    // Titulo
                    Text(
                      'ToDo App',
                      style: TextStyle(
                        fontSize: 60,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        
                        shadows: [
                          Shadow(
                            blurRadius: 10,
                            color: Colors.black.withOpacity(0.5),
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Inicia sesión para continuar',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 8,
                            color: Colors.black,
                            offset: Offset(1, 1),
                          ),
                        ],
                      ),
                    ),


                    SizedBox(height: size.height * 0.06),



                    // card de inputs
                    Container(
                      padding: EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),


                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          
                          CustomTextField(
                            controller: correoController,
                            label: 'Correo electrónico',
                            hint: 'ejemplo@correo.com',
                            prefixIcon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                          ),

                          SizedBox(height: 24),

                          CustomTextField(
                            controller: contrasenaController,
                            label: 'Contraseña',
                            hint: '••••••••',
                            prefixIcon: Icons.lock_outline,
                            esContrasena: true,
                          ),

                          SizedBox(height: 12),

                          // reestablecer contrasena
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {
                                Utils.showSnackBar(
                                  context: context,
                                  title: "Contacta al admin",
                                  color: Colors.orange,
                                );
                              },
                              child: Text(
                                '¿Olvidaste tu contraseña?',
                                style: TextStyle(
                                  color: Color(0xFFB8956A),
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),


                          SizedBox(height: 24),

                          // iniciar sesion
                          ElevatedButton(
                            onPressed: () => _handleLogin(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFB8956A),
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 3,
                            ),
                            child: Text(
                              'Iniciar Sesión',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          SizedBox(height: 16),

                          // linea de division
                          Row(
                            children: [
                              Expanded(child: Divider(color: Color(0xFFD4C4B0))),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  '¿No tienes una cuenta?',
                                  style: TextStyle(color: Color(0xFFB8956A)),
                                ),
                              ),
                              Expanded(child: Divider(color: Color(0xFFD4C4B0))),
                            ],
                          ),

                          SizedBox(height: 16),

                          // boton de crear
                          OutlinedButton(
                            onPressed: () {
                              context.push('/registro');
                            },
                            style: OutlinedButton.styleFrom(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              side: BorderSide(color: Color(0xFFB8956A), width: 2),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: Text(
                              'Registrarse',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFB8956A),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),

          
        ],
      ),
    );
  }
}