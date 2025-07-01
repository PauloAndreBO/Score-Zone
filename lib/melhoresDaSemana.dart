import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MelhoresDaSemanaScreen extends StatelessWidget {
  static const String routeName = '/melhoresDaSemana';
  const MelhoresDaSemanaScreen({super.key});

  Widget _buildPlayerWidget(
    String name,
    String position,
    String teamLogo, {
    required double top,
    required double left,
  }) {
    return Positioned(
      top: top,
      left: left,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                teamLogo,
                width: 30,
                height: 30,
                errorBuilder:
                    (context, error, stackTrace) => const Icon(
                      Icons.shield,
                      color: Colors.black54,
                      size: 24,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            position,
            style: GoogleFonts.poppins(fontSize: 10, color: Colors.white70),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final fieldWidth = size.width - 32;
    final fieldHeight = size.height * 0.65;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000000), Color(0xFF0D0C57)],
            stops: [0.0, 0.7],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(
                        'assets/images/LogoApp.png',
                        width: 32,
                        height: 32,
                        errorBuilder:
                            (context, error, stackTrace) => const Icon(
                              Icons.emoji_events,
                              color: Color.fromARGB(255, 4, 1, 173),
                              size: 32,
                            ),
                      ),
                    ),
                    Text(
                      'Dream Team',
                      style: GoogleFonts.poppins(
                        textStyle: const TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(width: 32),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.flash_on,
                            color: Colors.yellow,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Dream Team',
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        '4-3-3',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.white70,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E4D2B),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.5),
                        width: 1,
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(painter: FieldPainter()),
                        ),

                        // Atacantes
                        _buildPlayerWidget(
                          'Michael',
                          'PE',
                          'assets/images/flamengo.png',
                          top: fieldHeight * 0.30,
                          left: fieldWidth * 0.12,
                        ),
                        _buildPlayerWidget(
                          'Yuri Alberto',
                          'ATA',
                          'assets/images/corinthians.png',
                          top: fieldHeight * 0.20,
                          left: fieldWidth * 0.43,
                        ),
                        _buildPlayerWidget(
                          'Estevão',
                          'PD',
                          'assets/images/palmeiras.png',
                          top: fieldHeight * 0.30,
                          left: fieldWidth * 0.78,
                        ),

                        // Meio-campistas
                        _buildPlayerWidget(
                          'B. Henrique',
                          'MC',
                          'assets/images/internacional.png',
                          top: fieldHeight * 0.60,
                          left: fieldWidth * 0.22,
                        ),
                        _buildPlayerWidget(
                          'A. Patrick',
                          'MEI',
                          'assets/images/internacional.png',
                          top: fieldHeight * 0.45,
                          left: fieldWidth * 0.44,
                        ),
                        _buildPlayerWidget(
                          'A. Carrillo',
                          'MC',
                          'assets/images/corinthians.png',
                          top: fieldHeight * 0.60,
                          left: fieldWidth * 0.68,
                        ),

                        // Defensores
                        _buildPlayerWidget(
                          'F. Angileri',
                          'LE',
                          'assets/images/internacional.png',
                          top: fieldHeight * 0.85,
                          left: fieldWidth * 0.12,
                        ),
                        _buildPlayerWidget(
                          'Léo Pereira',
                          'ZAG',
                          'assets/images/flamengo.png',
                          top: fieldHeight * 0.90,
                          left: fieldWidth * 0.32,
                        ),
                        _buildPlayerWidget(
                          'T. Silva',
                          'ZAG',
                          'assets/images/fluminense.png',
                          top: fieldHeight * 0.90,
                          left: fieldWidth * 0.58,
                        ),
                        _buildPlayerWidget(
                          'Matheus',
                          'LD',
                          'assets/images/corinthians.png',
                          top: fieldHeight * 0.85,
                          left: fieldWidth * 0.78,
                        ),

                        // Goleiro
                        _buildPlayerWidget(
                          'Hugo Souza',
                          'GOL',
                          'assets/images/corinthians.png',
                          top: fieldHeight * 1.10,
                          left: fieldWidth * 0.43,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint =
        Paint()
          ..color = Colors.white.withOpacity(0.4)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.0;

    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      paint,
    );

    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width * 0.15,
      paint,
    );

    final topAreaRect = Rect.fromLTWH(
      size.width * 0.3,
      0,
      size.width * 0.4,
      size.height * 0.18,
    );
    canvas.drawRect(topAreaRect, paint);

    final bottomAreaRect = Rect.fromLTWH(
      size.width * 0.3,
      size.height * 0.82,
      size.width * 0.4,
      size.height * 0.18,
    );
    canvas.drawRect(bottomAreaRect, paint);

    final topSmallAreaRect = Rect.fromLTWH(
      size.width * 0.35,
      0,
      size.width * 0.3,
      size.height * 0.08,
    );
    canvas.drawRect(topSmallAreaRect, paint);

    final bottomSmallAreaRect = Rect.fromLTWH(
      size.width * 0.35,
      size.height * 0.91,
      size.width * 0.3,
      size.height * 0.08,
    );
    canvas.drawRect(bottomSmallAreaRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
