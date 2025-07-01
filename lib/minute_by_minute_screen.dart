import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'home_screen.dart';
import 'live_scores_screen.dart';
import 'match_details_screen.dart';
import 'meuperfil.dart';

class MinuteByMinuteScreen extends StatelessWidget{
  const MinuteByMinuteScreen({super.key});

  Widget _buildEventRow({
    required BuildContext context,
    required int minute,
    String? homeTeamPlayerName,
    String? awayTeamPlayerName,
    IconData? homeTeamIcon,
    Color? homeTeamIconColor,
    IconData? awayTeamIcon,
    Color? awayTeamIconColor,
    Color? homeTeamTextColor,
    Color? awayTeamTextColor,
  }) {
    final size = MediaQuery.of(context).size;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          SizedBox(
            width: size.width * 0.08,
            child: Text(
              '$minute\'',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                color: Colors.white70,
                fontSize: size.width * 0.035,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (homeTeamIcon != null)
                    Icon(
                      homeTeamIcon,
                      color: homeTeamIconColor,
                      size: size.width * 0.05,
                    ),
                  if (homeTeamPlayerName != null) const SizedBox(width: 4),
                  if (homeTeamPlayerName != null)
                    Flexible(
                      child: Text(
                        homeTeamPlayerName,
                        textAlign: TextAlign.right,
                        style: GoogleFonts.poppins(
                          color: homeTeamTextColor ?? Colors.white,
                          fontSize: size.width * 0.035,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (awayTeamPlayerName != null)
                    Flexible(
                      child: Text(
                        awayTeamPlayerName,
                        textAlign: TextAlign.left,
                        style: GoogleFonts.poppins(
                          color: awayTeamTextColor ?? Colors.white,
                          fontSize: size.width * 0.035,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  if (awayTeamIcon != null) const SizedBox(width: 4),
                  if (awayTeamIcon != null)
                    Icon(
                      awayTeamIcon,
                      color: awayTeamIconColor,
                      size: size.width * 0.05,
                    ),
                ],
              ),
            ),
          ),
        ],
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
            colors: [Color(0xFF000000), Color.fromRGBO(27, 30, 198, 1)],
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
                    "assets/images/LogoApp.png",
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
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      child: Text(
                        'Estatísticas',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: size.width * 0.038,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        backgroundColor: const Color(0xFF2C3891),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                      ),
                      child: Text(
                        'Minuto a min.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: size.width * 0.038,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 20,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF0D0C57),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/corinthians.png",
                            height: size.width * 0.15,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Corinthians',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: size.width * 0.035,
                            ),
                          ),
                        ],
                      ),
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
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            "assets/images/palmeiras.png",
                            height: size.width * 0.15,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            'Palmeiras',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: size.width * 0.035,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    _buildEventRow(
                      context: context,
                      minute: 46,
                      homeTeamPlayerName: 'Ryan',
                      homeTeamIcon: Icons.arrow_downward,
                      homeTeamTextColor: Colors.red,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 46,
                      homeTeamPlayerName: 'José Andrés Martinez',
                      homeTeamIcon: Icons.arrow_upward,
                      homeTeamTextColor: Colors.green,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 58,
                      homeTeamPlayerName: 'Yuri Alberto',
                      homeTeamIcon: Icons.star,
                      homeTeamIconColor: Colors.white,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 62,
                      homeTeamPlayerName: 'Fabrizio Angileri',
                      homeTeamIcon: Icons.flag,
                      homeTeamIconColor: Colors.yellow,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 71,
                      homeTeamPlayerName: 'Talles Magno',
                      homeTeamIcon: Icons.arrow_downward,
                      homeTeamTextColor: Colors.red,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 71,
                      homeTeamPlayerName: 'Ángel Romero',
                      homeTeamIcon: Icons.arrow_upward,
                      homeTeamTextColor: Colors.green,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 74,
                      homeTeamPlayerName: 'Talles Magno',
                      homeTeamIcon: Icons.flag,
                      homeTeamIconColor: Colors.yellow,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 81,
                      homeTeamPlayerName: 'Charles Rigon Matos',
                      homeTeamIcon: Icons.arrow_downward,
                      homeTeamTextColor: Colors.red,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 81,
                      homeTeamPlayerName: 'Yuri Alberto',
                      homeTeamIcon: Icons.arrow_upward,
                      homeTeamTextColor: Colors.green,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 90,
                      homeTeamPlayerName: 'Breno Bidon',
                      homeTeamIcon: Icons.arrow_downward,
                      homeTeamTextColor: Colors.red,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 90,
                      homeTeamPlayerName: 'André Carrilho',
                      homeTeamIcon: Icons.arrow_upward,
                      homeTeamTextColor: Colors.green,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 90,
                      homeTeamPlayerName: 'Alex Paulo Menezes Santana',
                      homeTeamIcon: Icons.arrow_downward,
                      homeTeamTextColor: Colors.red,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 90,
                      homeTeamPlayerName: 'Raniele',
                      homeTeamIcon: Icons.arrow_upward,
                      homeTeamTextColor: Colors.green,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 46,
                      awayTeamPlayerName: 'Mayke',
                      awayTeamIcon: Icons.arrow_downward,
                      awayTeamTextColor: Colors.red,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 46,
                      awayTeamPlayerName: 'Marcos Rocha',
                      awayTeamIcon: Icons.arrow_upward,
                      awayTeamTextColor: Colors.green,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 57,
                      awayTeamPlayerName: 'Emiliano Martinez',
                      awayTeamIcon: Icons.flag,
                      awayTeamIconColor: Colors.yellow,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 73,
                      awayTeamPlayerName: 'Aníbal Moreno',
                      awayTeamIcon: Icons.arrow_downward,
                      awayTeamTextColor: Colors.red,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 73,
                      awayTeamPlayerName: 'Emiliano Martinez',
                      awayTeamIcon: Icons.arrow_upward,
                      awayTeamTextColor: Colors.green,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 83,
                      awayTeamPlayerName: 'Felipe Anderson',
                      awayTeamIcon: Icons.arrow_downward,
                      awayTeamTextColor: Colors.red,
                    ),
                    _buildEventRow(
                      context: context,
                      minute: 83,
                      awayTeamPlayerName: 'Facundo Torres',
                      awayTeamIcon: Icons.arrow_upward,
                      awayTeamTextColor: Colors.green,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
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
                  // Botão Home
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
                  // Botão Ao Vivo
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
                  // Botão Perfil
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
}
