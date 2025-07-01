import 'package:flutter/material.dart';
import 'package:scorezone/live_scores_screen.dart';
import 'package:scorezone/meuperfil.dart';
import 'package:scorezone/rodadas.dart';
import 'package:scorezone/tabeladejogossecond.dart';

class Tabeladejogos extends StatelessWidget {
  static const String routeName = '/tabeladejogos';

  const Tabeladejogos({super.key});

  final List<Map<String, dynamic>> jogos = const [
    {
      'timeCasa': 'Corinthians',
      'logoCasa': 'assets/images/corinthians.png',
      'scoreCasa': 1,
      'timeFora': 'Palmeiras',
      'logoFora': 'assets/images/palmeiras.png',
      'scoreFora': 0,
      'status': 'Ao Vivo',
    },
    {
      'timeCasa': 'Flamengo',
      'logoCasa': 'assets/images/flamengo.png',
      'scoreCasa': 4,
      'timeFora': 'Fluminense',
      'logoFora': 'assets/images/fluminense.png',
      'scoreFora': 1,
      'status': 'Ao Vivo',
    },
    {
      'timeCasa': 'Internacional',
      'logoCasa': 'assets/images/internacional.png',
      'scoreCasa': 1,
      'timeFora': 'Grêmio',
      'logoFora': 'assets/images/grêmio.png',
      'scoreFora': 1,
      'status': 'Ao Vivo',
    },
    {
      'timeCasa': 'Fortaleza',
      'logoCasa': 'assets/images/fortaleza.png',
      'timeFora': 'Atlético-MG',
      'logoFora': 'assets/images/atlético mineiro.png',
      'status': 'Hoje',
      'horario': '21:00',
    },
    {
      'timeCasa': 'São Paulo',
      'logoCasa': 'assets/images/são paulo.png',
      'timeFora': 'Sport Recife',
      'logoFora': 'assets/images/sport.png',
      'status': 'Hoje',
      'horario': '21:00',
    },
    {
      'timeCasa': 'Cruzeiro',
      'logoCasa': 'assets/images/cruzeiro.png',
      'timeFora': 'Mirassol',
      'logoFora': 'assets/images/mirassol.png',
      'status': 'Hoje',
      'horario': '21:00',
    },
    {
      'timeCasa': 'Bahia',
      'logoCasa': 'assets/images/bahia.png',
      'timeFora': 'Botafogo',
      'logoFora': 'assets/images/botafogo.png',
      'status': 'Amanhã',
      'horario': '16:00',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: _buildBottomBar(context),
      body: SafeArea(
        child: Stack(
          children: [
            // Fundo com gradiente azul
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF000000), Color(0xFF1B1EC6)],
                ),
              ),
            ),

            // Logo do App
            Positioned(
              top: 20,
              left: 20,
              child: Image.asset(
                'assets/images/LogoApp.png',
                width: 40,
                height: 40,
              ),
            ),

            // Título "Tabela de Jogos"
            // No Stack, substitua o Positioned do título por:
            Positioned(
              top: 75,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(width: 30),
                  const Text(
                    'Tabela de Jogos',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.calendar_today, color: Colors.white),
                    onPressed:
                        () => Navigator.pushNamed(context, Rodadas.routeName),
                  ),
                ],
              ),
            ),

            // Conteúdo principal
            Padding(
              padding: const EdgeInsets.only(top: 180),
              child: Column(
                children: [
                  // Barra de pesquisa
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15),
                        child: Row(
                          children: [
                            Icon(Icons.search, color: Colors.white),
                            SizedBox(width: 10),
                            Text(
                              'Pesquisar',
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Rodada com seta para próxima tela
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Rodada 1 de 38',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => const Tabeladejogossecond(),
                              ),
                            );
                          },
                          child: Image.asset(
                            'assets/images/seta.png',
                            width: 20,
                            height: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Lista de jogos
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: jogos.length,
                      itemBuilder: (context, index) {
                        return _buildGameItem(jogos[index]);
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameItem(Map<String, dynamic> jogo) {
    final isLiveGame = jogo['status'] == 'Ao Vivo';

    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              // Time de cima (Casa)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(jogo['logoCasa']!, width: 25, height: 25),
                      const SizedBox(width: 10),
                      Text(
                        jogo['timeCasa']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      if (isLiveGame) ...[
                        const SizedBox(width: 10),
                        Text(
                          '${jogo['scoreCasa']}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  ),
                  Text(
                    jogo['status']!,
                    style: TextStyle(
                      color: isLiveGame ? Colors.red : Colors.white,
                      fontSize: 14,
                      fontWeight:
                          isLiveGame ? FontWeight.bold : FontWeight.normal,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Time de baixo (Fora)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(jogo['logoFora']!, width: 25, height: 25),
                      const SizedBox(width: 10),
                      Text(
                        jogo['timeFora']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                      if (isLiveGame) ...[
                        const SizedBox(width: 10),
                        Text(
                          '${jogo['scoreFora']}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (!isLiveGame)
                    Text(
                      jogo['horario']!,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                ],
              ),
            ],
          ),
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
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: Image.asset('assets/images/home.png', width: 20),
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/home', // Substitua pela sua rota da HomeScreen
                (route) => false,
              );
            },
          ),
          IconButton(
            icon: Image.asset(
              'assets/images/transmissao-ao-vivo.png',
              width: 30,
            ),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LiveScoresScreen(),
                ),
                (route) => false,
              );
            },
          ),
          IconButton(
            icon: Image.asset('assets/images/perfil.png', width: 20),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const MeuPerfil()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
