import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'criarconta.dart';
import 'entrar.dart';

class Inicial extends StatelessWidget {
  const Inicial({super.key});

  @override
  Widget build(BuildContext context) {
    return const WelcomeScreen();
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  Widget botao(String texto, VoidCallback onPressed) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0D0C57),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(texto, style: const TextStyle(fontSize: 16)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 0, 0, 0),
              Color.fromRGBO(27, 30, 198, 1),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'ScoreZone',
                  style: GoogleFonts.protestGuerrilla(
                    textStyle: TextStyle(
                      fontSize: size.width * 0.08,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Bem Vindo ao\nScoreZone',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                Image.asset(
                  "assets/images/LogoApp.png",
                  height: size.height * 0.2,
                ),
                const SizedBox(height: 60),
                botao('Entrar', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Entrar()),
                  );
                }),
                const SizedBox(height: 16),
                botao('Criar Conta', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Criarconta()),
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
