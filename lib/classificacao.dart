import 'package:flutter/material.dart';
import 'package:scorezone/home_screen.dart';
import 'package:scorezone/live_scores_screen.dart';
import 'meuperfil.dart';

class Classificacao extends StatelessWidget {
  static const String routeName = '/classificacao';
  const Classificacao({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> times = [
      {
        "clubes": "Flamengo.png",
        "pts": 3,
        "pj": 1,
        "v": 1,
        "e": 0,
        "d": 0,
        "gm": 4,
        "gc": 1,
        "sg": 3,
      },
      {
        "clubes": "corinthians.png",
        "pts": 3,
        "pj": 1,
        "v": 1,
        "e": 0,
        "d": 0,
        "gm": 1,
        "gc": 0,
        "sg": 1,
      },
      {
        "clubes": "internacional.png",
        "pts": 1,
        "pj": 1,
        "v": 0,
        "e": 1,
        "d": 0,
        "gm": 1,
        "gc": 1,
        "sg": 0,
      },
      {
        "clubes": "Grêmio.png",
        "pts": 1,
        "pj": 1,
        "v": 0,
        "e": 1,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Fortaleza.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "São Paulo.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Sport.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Bahia.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Botafogo.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Ceará.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Juventude.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Vitória.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Red Bull Bragantino.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Santos.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Vasco.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Atlético Mineiro.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Mirassol.png",
        "pts": 0,
        "pj": 0,
        "v": 0,
        "e": 0,
        "d": 0,
        "gm": 0,
        "gc": 0,
        "sg": 0,
      },
      {
        "clubes": "Palmeiras.png",
        "pts": 1,
        "pj": 1,
        "v": 0,
        "e": 0,
        "d": 1,
        "gm": 0,
        "gc": 1,
        "sg": -1,
      },
      {
        "clubes": "Fluminense.png",
        "pts": 1,
        "pj": 1,
        "v": 0,
        "e": 0,
        "d": 1,
        "gm": 1,
        "gc": 4,
        "sg": -3,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF181AAD),
      body: SafeArea(
        child: Column(
          children: [
            // Cabeçalho
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF000000),
                    Color(0xFF0E0F65),
                    Color(0xFF1B1EC6),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Image.asset(
                          'assets/images/LogoApp.png',
                          width: 32,
                          height: 32,
                        ),
                        const SizedBox(width: 135),
                        const Text(
                          'Classificação',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    _buildHeaderRow(),
                  ],
                ),
              ),
            ),

            // Lista de times
            Expanded(
              child: Container(
                color: const Color.fromARGB(61, 00, 00, 00),
                child: ListView.builder(
                  padding: const EdgeInsets.only(top: 8),
                  itemCount: times.length,
                  itemBuilder: (context, index) {
                    final time = times[index];
                    return _buildDataRow(
                      position: index + 1,
                      image: time['clubes'],
                      stats: [
                        time['pts'],
                        time['pj'],
                        time['v'],
                        time['e'],
                        time['d'],
                        time['gm'],
                        time['gc'],
                        time['sg'],
                      ],
                    );
                  },
                ),
              ),
            ),

            // Barra de navegação
            _buildBottomBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderRow() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.7),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: const [
          SizedBox(width: 36),
          Expanded(
            flex: 3,
            child: Text(
              "Clubes",
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          // Colunas de estatísticas com cores alternadas
          _StatHeader(
            text: "Pts",
            color: Color.fromARGB(61, 0, 0, 0),
          ), // Preto transparente mais escuro
          _StatHeader(
            text: "PJ",
            color: Color.fromARGB(61, 0, 0, 0),
          ), // Azul claro
          _StatHeader(text: "VIT", color: Color.fromARGB(61, 0, 0, 0)), // Preto
          _StatHeader(text: "E", color: Color.fromARGB(61, 0, 0, 0)), // Azul
          _StatHeader(text: "DER", color: Color.fromARGB(61, 0, 0, 0)), // Preto
          _StatHeader(text: "GM", color: Color.fromARGB(61, 0, 0, 0)), // Azul
          _StatHeader(text: "GC", color: Color.fromARGB(61, 0, 0, 0)), // Preto
          _StatHeader(text: "SG", color: Color.fromARGB(61, 0, 0, 0)), // Azul
        ],
      ),
    );
  }

  Widget _buildDataRow({
    required int position,
    required String image,
    required List<dynamic> stats,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF181AAD).withOpacity(0.3),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            // Número da posição
            SizedBox(
              width: 28,
              child: Text(
                "$position",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            // Ícone e nome do time (preto transparente)
            Expanded(
              flex: 3,
              child: Container(
                color: const Color.fromARGB(91, 0, 0, 0), // Preto transparente
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const SizedBox(width: 4),
                    Image.asset(
                      'assets/images/$image',
                      width: 24,
                      height: 24,
                      errorBuilder:
                          (_, __, ___) =>
                              const Icon(Icons.error, color: Colors.red),
                    ),
                    const SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        image.replaceAll('.png', '').replaceAll('_', ' '),
                        style: const TextStyle(color: Colors.white),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Estatísticas com cores alternadas
            _StatCell(
              value: stats[0],
              color: const Color.fromARGB(91, 0, 0, 0),
            ), // Pts - Preto mais escuro
            _StatCell(
              value: stats[1],
              color: const Color(0x803B48FF),
            ), // PJ - Azul
            _StatCell(
              value: stats[2],
              color: const Color.fromARGB(91, 0, 0, 0),
            ), // VIT - Preto
            _StatCell(
              value: stats[3],
              color: const Color(0x803B48FF),
            ), // E - Azul
            _StatCell(
              value: stats[4],
              color: const Color.fromARGB(91, 0, 0, 0),
            ), // DER - Preto
            _StatCell(
              value: stats[5],
              color: const Color(0x803B48FF),
            ), // GM - Azul
            _StatCell(
              value: stats[6],
              color: const Color.fromARGB(91, 0, 0, 0),
            ), // GC - Preto
            _StatCell(
              value: stats[7],
              color: const Color(0x803B48FF),
            ), // SG - Azul
          ],
        ),
      ),
    );
  }

  Widget _buildBottomBar(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: const Color(0xFF181AAD).withOpacity(0.7),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Botão Home - Retorna para HomeScreen
          _buildNavButton(
            'assets/images/home.png',
            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
                (route) => false,
              );
            },
          ),

          // Botão Ao Vivo
          _buildNavButton(
            'assets/images/transmissao-ao-vivo.png',
            size: 30,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const LiveScoresScreen(),
                ),
              );
            },
          ),

          // Botão Perfil
          _buildNavButton(
            'assets/images/perfil.png',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MeuPerfil()),
              );
              // Adicione a navegação para a tela de perfil aqui
              print('Navegar para Perfil');
            },
          ),
        ],
      ),
    );
  }

  // Atualize a função _buildNavButton para aceitar onTap
  Widget _buildNavButton(
    String assetPath, {
    double size = 24,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: onTap ?? () {}, // Usa a função onTap se for fornecida
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Image.asset(assetPath, width: size, height: size),
        ),
      ),
    );
  }
}

// Widget para células de estatísticas no cabeçalho
class _StatHeader extends StatelessWidget {
  final String text;
  final Color color;

  const _StatHeader({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: color,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          text,
          style: const TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

// Widget para células de estatísticas nos dados
class _StatCell extends StatelessWidget {
  final dynamic value;
  final Color color;

  const _StatCell({required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        color: color,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          "$value",
          style: const TextStyle(color: Colors.white, fontSize: 14),
        ),
      ),
    );
  }
}
