import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:scorezone/classificacao.dart';
import 'package:scorezone/melhoresDaSemana.dart';
import 'package:scorezone/meuTime.dart';
import 'package:scorezone/tabeladejogos.dart';
import 'package:scorezone/live_scores_screen.dart';
import 'package:scorezone/meuperfil.dart';
import 'package:scorezone/inicial.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = '/home';

  const HomeScreen({super.key});

  Widget _buildActionButton(
    BuildContext context,
    String text,
    IconData icon,
    double iconSize, {
    Color? iconColor,
  }) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          switch (text) {
            case 'Placar Ao Vivo':
              Navigator.pushNamed(context, LiveScoresScreen.routeName);
              break;
            case 'Tabela de Jogos':
              Navigator.pushNamed(context, Tabeladejogos.routeName);
              break;
            case 'Classificação':
              Navigator.pushNamed(context, Classificacao.routeName);
              break;
            case 'Meu Time':
              Navigator.pushNamed(context, MeuTimeScreen.routeName);
              break;
            case 'Melhores da Semana':
              Navigator.pushNamed(context, MelhoresDaSemanaScreen.routeName);
              break;
            case 'Meu Perfil':
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MeuPerfil()),
              );
              break;
            case 'Sair':
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const Inicial()),
                (route) => false,
              );
              break;
            default:
              print('Botão $text pressionado!');
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF0D0C57),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        icon: Icon(icon, color: iconColor ?? Colors.white, size: iconSize),
        label: Text(
          text,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            textStyle: TextStyle(
              fontSize: MediaQuery.of(context).size.width * 0.04,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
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
        clipBehavior: Clip.antiAlias,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black, Color(0xFF1B1EC6)],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + 20),

            // Cabeçalho
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'ScoreZone',
                        style: GoogleFonts.protestGuerrilla(
                          textStyle: TextStyle(
                            fontSize: size.width * 0.065,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Image.asset(
                        "assets/images/LogoApp.png",
                        height: size.height * 0.05,
                        width: size.width * 0.05,
                      ),
                    ],
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Moacir Júnior',
                        style: GoogleFonts.poppins(
                          textStyle: TextStyle(
                            color: Colors.white,
                            fontSize: size.width * 0.045,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Icon(
                        Icons.person,
                        color: Colors.white,
                        size: size.width * 0.07,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Barra de pesquisa
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: TextField(
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      color: Colors.black,
                      fontSize: size.width * 0.05,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  decoration: InputDecoration(
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.black,
                      size: size.width * 0.06,
                    ),
                    hintText: 'Pesquisar',
                    hintStyle: GoogleFonts.poppins(
                      textStyle: TextStyle(
                        color: Colors.black.withOpacity(0.7),
                        fontSize: size.width * 0.05,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 15,
                      horizontal: 20,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Lista de botões principais
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    _buildActionButton(
                      context,
                      'Placar Ao Vivo',
                      Icons.circle,
                      size.width * 0.075,
                      iconColor: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    _buildActionButton(
                      context,
                      'Tabela de Jogos',
                      Icons.calendar_month,
                      size.width * 0.05,
                    ),
                    const SizedBox(height: 16),
                    _buildActionButton(
                      context,
                      'Classificação',
                      Icons.settings,
                      size.width * 0.05,
                    ),
                    const SizedBox(height: 16),
                    _buildActionButton(
                      context,
                      'Meu Time',
                      Icons.people_alt,
                      size.width * 0.075,
                    ),
                    const SizedBox(height: 16),
                    _buildActionButton(
                      context,
                      'Melhores da Semana',
                      Icons.flash_on,
                      size.width * 0.05,
                    ),
                    const SizedBox(height: 16),
                    _buildActionButton(
                      context,
                      'Meu Perfil',
                      Icons.person,
                      size.width * 0.05,
                    ),
                    const SizedBox(height: 16),
                    _buildActionButton(
                      context,
                      'Sair',
                      Icons.logout,
                      size.width * 0.05,
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Barra de Navegação Inferior
            Container(
              width: size.width,
              height: size.height * 0.08,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: const Color(0x72171AAC),
                borderRadius: BorderRadius.circular(20),
              ),
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  IconButton(
                    icon: Icon(
                      Icons.home,
                      color: Colors.white,
                      size: size.width * 0.1,
                    ),
                    onPressed: () {
                      Navigator.popUntil(
                        context,
                        ModalRoute.withName(HomeScreen.routeName),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.sensors_rounded,
                      color: Colors.white,
                      size: size.width * 0.1,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LiveScoresScreen(),
                          settings: const RouteSettings(
                            name: LiveScoresScreen.routeName,
                          ),
                        ),
                      );
                    },
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.person,
                      color: Colors.white,
                      size: size.width * 0.075,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MeuPerfil(),
                        ),
                      );
                      print('Perfil clicado');
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
