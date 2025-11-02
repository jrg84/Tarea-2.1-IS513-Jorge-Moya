import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:todo_app/src/shared/utils.dart';
import 'package:todo_app/src/widgets/custom_textfield.dart';

class RegistroPage extends StatelessWidget {
  RegistroPage({super.key});

  final nombresController = TextEditingController();
  final apellidosController = TextEditingController();
  final correoController = TextEditingController();
  final contrasenaController = TextEditingController();
  final confirmarContrasenaController = TextEditingController();

  void _handleRegister(BuildContext context) {

    // validaciones

    if (nombresController.text.isEmpty) {
      Utils.showSnackBar(
        context: context,
        title: "Los nombres son obligatorios",
        color: Colors.red,
      );
      return;
    }

    if (apellidosController.text.isEmpty) {
      Utils.showSnackBar(
        context: context,
        title: "Los apellidos son obligatorios",
        color: Colors.red,
      );
      return;
    }



    if (correoController.text.isEmpty) {
      Utils.showSnackBar(
        context: context,
        title: "El correo es obligatorio",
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



    if (contrasenaController.text.length < 8) {
      Utils.showSnackBar(
        context: context,
        title: "La contraseña debe tener al menos 8 caracteres",
        color: Colors.red,
      );
      return;
    }

    if (confirmarContrasenaController.text.isEmpty) {
      Utils.showSnackBar(
        context: context,
        title: "Debes confirmar tu contraseña",
        color: Colors.red,
      );
      return;
    }

    if (contrasenaController.text != confirmarContrasenaController.text) {
      Utils.showSnackBar(
        context: context,
        title: "Las contraseñas no coinciden",
        color: Colors.red,
      );
      return;
    }


    //registro exitoso vuelve  alogin
    Utils.showSnackBar(
      context: context,
      title: "Cuenta creada exitosamente",
      color: Colors.green,
    );

    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 192, 236, 255),
      
      
      body: Stack(
        children: [

           //imagen superiro
          Container(
            height: size.height * 0.35,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(50),
                bottomRight: Radius.circular(50),
              ),
              image: DecorationImage(
                
                image: AssetImage('lib/src/imagenes/registroFondo.jpg'),
                
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
          ),

          // mitad de fondo
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: size.height * 0.65,
              color: Color.fromARGB(255, 192, 236, 255),
            ),
          ),

          // Contenido principal
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    SizedBox(height: size.height * 0.08),

                    // titulo de registro
                    Text(
                      'Registro',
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
                      'Ingresa tus datos para registrarte',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        shadows: [
                          Shadow(
                            blurRadius: 8,
                            color: Colors.black.withOpacity(0.5),
                            offset: Offset(1, 1),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: size.height * 0.04),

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
                            controller: nombresController,
                            label: 'Nombres',
                            hint: 'Juan Carlos',
                            prefixIcon: Icons.person_outline,
                            keyboardType: TextInputType.name,
                          ),

                          SizedBox(height: 20),

                          
                          CustomTextField(
                            controller: apellidosController,
                            label: 'Apellidos',
                            hint: 'Pérez García',
                            prefixIcon: Icons.person_outline,
                            keyboardType: TextInputType.name,
                          ),

                          SizedBox(height: 20),

                          
                          CustomTextField(
                            controller: correoController,
                            label: 'Correo electrónico',
                            hint: 'ejemplo@correo.com',
                            prefixIcon: Icons.alternate_email,
                            
                            keyboardType: TextInputType.emailAddress,
                          ),

                          SizedBox(height: 20),

                          
                          CustomTextField(
                            controller: contrasenaController,
                            label: 'Contraseña',
                            hint: '••••••••',
                            prefixIcon: Icons.lock_outline,
                            esContrasena: true,
                          ),

                          SizedBox(height: 20),

                          
                          CustomTextField(
                            controller: confirmarContrasenaController,
                            label: 'Confirmar contraseña',
                            hint: '••••••••',
                            prefixIcon: Icons.lock_outline,
                            esContrasena: true,
                          ),

                          SizedBox(height: 32),

                          // boton de registrarse
                          ElevatedButton(
                            onPressed: () => _handleRegister(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFB8956A),
                              padding: EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 3,
                            ),
                            child: Text(
                              'Registrarse',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          SizedBox(height: 16),

                          // regresar al login si ya tiene cuenta
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '¿Ya tienes cuenta? ',
                                style: TextStyle(
                                  color: Color(0xFF8B7355),
                                  fontSize: 14,
                                ),
                              ),
                              TextButton(
                                onPressed: () {
                                  context.go('/login');
                                },
                                child: Text(
                                  'Inicia sesión',
                                  style: TextStyle(
                                    color: Color(0xFFB8956A),
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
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

          // volver al login superior
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 16,
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white, size: 28),
              onPressed: () {
                context.go('/login');
              },
            ),
          ),
        ],
      ),
    );
  }
}