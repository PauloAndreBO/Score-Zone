import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_screen.dart';
import 'live_scores_screen.dart';
import 'minute_by_minute_screen.dart';
import 'meuperfil.dart';

class MatchDetailsScreen extends StatelessWidget {
  const MatchDetailsScreen({super.key});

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
            colors: [
              Color.fromARGB(255, 0, 0, 0),
              Color.fromRGBO(27, 30, 198, 1),
            ],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).padding.top + 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset(
                    "assets/images/LogoApp.png",
                    height: size.height * 0.05,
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
                          color: Colors.red,
                          fontSize: size.width * 0.06,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 55),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFF2C3891),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        'Estatísticas',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: size.width * 0.04,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MinuteByMinuteScreen(),
                          ),
                        );
                      },
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        'Minuto a min.',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: size.width * 0.04,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0D0C57),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildTeamColumn(
                            context,
                            'assets/images/corinthians.png',
                            'Corinthians',
                          ),
                          Expanded(
                            flex: 2,
                            child: Text(
                              '1 X 0',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: size.width * 0.08,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          _buildTeamColumn(
                            context,
                            'assets/images/palmeiras.png',
                            'Palmeiras',
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        '90+3 - 2T',
                        style: GoogleFonts.poppins(
                          color: Colors.white70,
                          fontSize: size.width * 0.03,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Divider(color: Colors.white24),
                      const SizedBox(height: 8),
                      Text(
                        'Chance de Vitória',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: size.width * 0.038,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      _buildChanceBar(context),
                      const SizedBox(height: 12),
                      _buildStatRow(context, 'Chutes', '3', '23'),
                      _buildStatRow(context, 'Chutes a gol', '1', '8'),
                      _buildStatRow(context, 'Posse de bola', '43%', '57%'),
                      _buildStatRow(context, 'Passes', '326', '412'),
                      _buildStatRow(
                        context,
                        'Precisão dos passes',
                        '74%',
                        '84%',
                      ),
                      _buildStatRow(context, 'Faltas', '8', '15'),
                      _buildStatRow(context, 'Cartões amarelos', '2', '1'),
                      _buildStatRow(context, 'Cartões vermelhos', '0', '0'),
                      _buildStatRow(context, 'Impedimentos', '0', '1'),
                      _buildStatRow(context, 'Escanteios', '3', '14'),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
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
                        MaterialPageRoute(builder: (_) => const HomeScreen()),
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
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LiveScoresScreen(),
                        ),
                        (route) => false,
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
                        MaterialPageRoute(builder: (_) => const MeuPerfil()),
                      );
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

  Widget _buildTeamColumn(
    BuildContext context,
    String logoPath,
    String teamName,
  ) {
    final size = MediaQuery.of(context).size;
    return Expanded(
      flex: 3,
      child: Column(
        children: [
          Image.asset(logoPath, height: size.width * 0.15),
          const SizedBox(height: 5),
          Text(
            teamName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: size.width * 0.035,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(
    BuildContext context,
    String label,
    String homeValue,
    String awayValue,
  ) {
    final size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: size.width * 0.15,
            child: Text(
              homeValue,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: size.width * 0.04,
              ),
            ),
          ),
          Expanded(
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: size.width * 0.04,
              ),
            ),
          ),
          SizedBox(
            width: size.width * 0.15,
            child: Text(
              awayValue,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: size.width * 0.04,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChanceBar(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final barTotalWidth = constraints.maxWidth;
        const double percentageTeam1 = 45.0;
        const double percentageTeam2 = 25.0;
        final double leftBarWidth =
            barTotalWidth *
            (percentageTeam1 / (percentageTeam1 + percentageTeam2));
        return Stack(
          children: [
            Container(
              height: 8,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: leftBarWidth,
                height: 8,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
