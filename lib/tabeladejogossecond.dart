import 'package:flutter/material.dart';
import 'package:scorezone/home_screen.dart';
import 'package:scorezone/live_scores_screen.dart';
import 'package:scorezone/meuperfil.dart';

class Tabeladejogossecond extends StatelessWidget {
  const Tabeladejogossecond({super.key});

  final List<Map<String, String>> jogos = const [
    {
      'timeCasa': 'Juventude',
      'logoCasa': 'assets/images/juventude.png',
      'timeFora': 'EC Vitória',
      'logoFora': 'assets/images/vitória.png',
      'status': 'Amanhã',
      'horario': '16:00',
    },
    {
      'timeCasa': 'Vasco',
      'logoCasa': 'assets/images/vasco.png',
      'timeFora': 'Santos',
      'logoFora': 'assets/images/santos.png',
      'status': 'Amanhã',
      'horario': '16:00',
    },
    {
      'timeCasa': 'Bragantino',
      'logoCasa': 'assets/images/red bull bragantino.png',
      'timeFora': 'Ceará SC',
      'logoFora': 'assets/images/ceará.png',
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
            const Positioned(
              top: 75,
              left: 155,
              child: Text(
                'Tabela de Jogos',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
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

                  // Rodada com seta para voltar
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
                            Navigator.pop(context);
                          },
                          child: Image.asset(
                            'assets/images/esquerda.png',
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
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            jogos[index]['logoCasa']!,
                                            width: 25,
                                            height: 25,
                                          ),
                                          const SizedBox(width: 10),
                                          Text(
                                            jogos[index]['timeCasa']!,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        jogos[index]['status']!,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 8),

                                  // Time de baixo (Fora)
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            jogos[index]['logoFora']!,
                                            width: 25,
                                            height: 25,
                                          ),
                                          const SizedBox(width: 10),
                                          Text(
                                            jogos[index]['timeFora']!,
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        jogos[index]['horario']!,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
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
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const HomeScreen()),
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
            icon: Image.asset('assets/images/perfil.png', width: 20),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MeuPerfil()),
              );
            },
          ),
        ],
      ),
    );
  }
}
