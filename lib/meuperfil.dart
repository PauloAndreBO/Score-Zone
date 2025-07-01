import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'inicial.dart';
import 'home_screen.dart';
import 'live_scores_screen.dart';

class MeuPerfil extends StatelessWidget {
  const MeuPerfil({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: size.width,
        height: size.height,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black, Color(0xFF1B1EC6)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 20),

              // TOPO: Logo + título
              Column(
                children: [
                  Image.asset(
                    'assets/images/LogoApp.png',
                    height: size.height * 0.1,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'ScoreZone',
                    style: GoogleFonts.protestGuerrilla(
                      textStyle: const TextStyle(
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),

              // Avatar
              Column(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundColor: Colors.white24,
                    child: Icon(Icons.person, size: 50, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Adicionar/Alterar foto do usuário',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),

              // Informações com ícones e separadores
              Column(
                children: [
                  _infoLinha(Icons.mail, 'mjunin1010@gmail.com'),
                  _dividerLinha(),
                  _infoLinha(Icons.person, 'Moacir Júnior'),
                  _dividerLinha(),
                  _infoLinha(Icons.sports_soccer, 'Corinthians'),
                  _dividerLinha(),
                ],
              ),

              // Botão Sair
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Inicial(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text('Sair'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white24,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ),

              // Barra Inferior estilizada
              Container(
                width: size.width,
                height: size.height * 0.08,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: const BoxDecoration(color: Color(0xFF0D0C57)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _navButton(Icons.home, () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    }),
                    _navButton(Icons.sensors_rounded, () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LiveScoresScreen(),
                          settings: const RouteSettings(
                            name: LiveScoresScreen.routeName,
                          ),
                        ),
                      );
                    }),
                    _navButton(Icons.person, () {
                      // já está na tela de perfil
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dividerLinha() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Divider(color: Colors.white38, thickness: 1),
    );
  }

  Widget _infoLinha(IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(
                textStyle: const TextStyle(fontSize: 16, color: Colors.white),
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _navButton(IconData icon, VoidCallback onPressed) {
    return IconButton(
      icon: Icon(icon, color: Colors.white),
      iconSize: 28,
      onPressed: onPressed,
    );
  }
}
