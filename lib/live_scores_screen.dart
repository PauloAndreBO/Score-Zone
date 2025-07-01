import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_screen.dart';
import 'match_details_screen.dart';
import 'meuperfil.dart';

class LiveScoresScreen extends StatelessWidget {
  static const String routeName = '/live_scores';

  const LiveScoresScreen({super.key});

  Widget _buildMatchCard({
    required BuildContext context,
    required String homeTeamLogoPath,
    required String homeTeamName,
    required String score,
    required String awayTeamLogoPath,
    required String awayTeamName,
    required String matchStatus,
    VoidCallback? onTap,
  }) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
        decoration: BoxDecoration(
          color: const Color(0xFF0D0C57),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Time da casa
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Image.asset(homeTeamLogoPath, height: size.width * 0.15),
                      const SizedBox(height: 8),
                      Text(
                        homeTeamName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: size.width * 0.035,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                // Placar
                Expanded(
                  flex: 2,
                  child: Text(
                    score,
                    style: GoogleFonts.montserrat(
                      fontSize: size.width * 0.08,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                // Time visitante
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Image.asset(awayTeamLogoPath, height: size.width * 0.15),
                      const SizedBox(height: 8),
                      Text(
                        awayTeamName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.poppins(
                          fontSize: size.width * 0.035,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              matchStatus,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontSize: size.width * 0.03,
                color: Colors.white70,
              ),
            ),
          ],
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
            colors: [Colors.black, Color.fromRGBO(27, 30, 198, 1)],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    'assets/images/LogoApp.png',
                    height: size.height * 0.05,
                    width: size.width * 0.05,
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.sensors_rounded,
                        color: Colors.red,
                        size: size.width * 0.075,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Ao Vivo',
                        style: GoogleFonts.poppins(
                          fontSize: size.width * 0.06,
                          fontWeight: FontWeight.bold,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 55),
                ],
              ),
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: TextField(
                  style: GoogleFonts.poppins(
                    fontSize: size.width * 0.05,
                    color: Colors.black,
                  ),
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.search, color: Colors.black),
                    hintText: 'Pesquisar',
                    hintStyle: GoogleFonts.poppins(
                      fontSize: size.width * 0.05,
                      color: Colors.black.withOpacity(0.7),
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
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    _buildMatchCard(
                      context: context,
                      homeTeamLogoPath: "assets/images/corinthians.png",
                      homeTeamName: "Corinthians",
                      score: "1 X 0",
                      awayTeamLogoPath: "assets/images/palmeiras.png",
                      awayTeamName: "Palmeiras",
                      matchStatus: "90+3 - 2T",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MatchDetailsScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildMatchCard(
                      context: context,
                      homeTeamLogoPath: "assets/images/flamengo.png",
                      homeTeamName: "Flamengo",
                      score: "3 X 2",
                      awayTeamLogoPath: "assets/images/fluminense.png",
                      awayTeamName: "Fluminense",
                      matchStatus: "90+9 - 2T",
                    ),
                    const SizedBox(height: 12),
                    _buildMatchCard(
                      context: context,
                      homeTeamLogoPath: "assets/images/internacional.png",
                      homeTeamName: "Internacional",
                      score: "1 X 1",
                      awayTeamLogoPath: "assets/images/grêmio.png",
                      awayTeamName: "Grêmio",
                      matchStatus: "30 - 1T",
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Barra de navegação inferior
            Container(
              width: size.width,
              height: size.height * 0.08,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: const Color(0x72171AAC),
                borderRadius: BorderRadius.circular(20),
              ),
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
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                        (route) => false,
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
                      print('Ao Vivo clicado');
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
