import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Inicial extends StatelessWidget {
  const Inicial({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScoreZone',
      debugShowCheckedModeBanner: false,
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  botao(String texto) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0D0C57),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(texto, style: TextStyle(color: Colors.white)),
      ),
    );
  }

  meucard({
    String texto = "Padrão",
    String imagepath = "assets/images/LogoApp.png",
  }) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(10),
      decoration: ShapeDecoration(
        color: Colors.black.withValues(alpha: 128),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        spacing: 10,
        children: [
          Text(
            texto,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w400,
            ),
          ),
          SizedBox(width: 30, height: 30, child: Image.asset(imagepath)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000000), Color(0xFF0D0C57)],
            stops: [0.0, 0.4],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'ScoreZone',
              style: GoogleFonts.protestGuerrilla(
                textStyle: const TextStyle(fontSize: 70, color: Colors.white),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Bem Vindo ao\nScoreZone',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Image.asset("assets/images/LogoApp.png"),
            SizedBox(height: 15),
            const SizedBox(height: 40),
            meucard(
              texto: "Ao Vivo",
              imagepath: "assets/images/transmissao-ao-vivo.png",
            ),
            meucard(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Column(
                children: [
                  botao('Entrar'),
                  const SizedBox(height: 16),
                  botao('Criar Conta'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
