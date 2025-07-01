import 'package:flutter/material.dart';
import 'package:scorezone/rodadassecond.dart';

class Rodadas extends StatelessWidget {
  static const String routeName = '/rodadas';
  const Rodadas({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Stack(
          children: [
            // Fundo com gradiente
            Container(
              width: size.width,
              height: size.height,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF000000),
                    Color(0xFF0E0F65),
                    Color(0xFF1B1EC6),
                  ],
                  stops: [0, 0.5118, 1],
                ),
              ),
            ),

            // Logo
            Positioned(
              left: 20,
              top: 25,
              child: Image.asset(
                'assets/images/LogoApp.png',
                width: 40,
                height: 40,
              ),
            ),

            // Título
            // Substitua o Positioned do título por:
            Positioned(
              top: 100,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Ícone para voltar
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Tabela de Jogos',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontWeight: FontWeight.w900,
                      fontSize: 30,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 50), // Espaço para manter o alinhamento
                ],
              ),
            ),

            // Barra de Pesquisa
            Positioned(
              top: 170,
              left: 20,
              right: 20,
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.75),
                  borderRadius: BorderRadius.circular(50),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: const Row(
                  children: [
                    Icon(Icons.search, size: 20, color: Colors.black),
                    SizedBox(width: 10),
                    Text(
                      'Pesquisar',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontWeight: FontWeight.w400,
                        fontSize: 20,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Lista de Rodadas (até 26)
            Positioned(
              top: 240,
              left: 20,
              right: 20,
              bottom: 80,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          // Rodadas 1-13
                          _buildRodadasSection(1, 13, context),
                          const SizedBox(height: 10),

                          // Rodadas 14-26
                          _buildRodadasSection(14, 26, context),

                          // Seta para próxima tela (direita)
                          Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(top: 10, right: 10),
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const Rodadass(),
                                  ),
                                );
                              },
                              // Seta no canto direito
                              child: Image.asset(
                                'assets/images/seta.png',
                                width: 25,
                                height: 25,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Barra de navegação inferior
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                height: 74,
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
                    _buildNavButton(context, 'assets/images/home.png'),
                    _buildNavButton(
                      context,
                      'assets/images/transmissao-ao-vivo.png',
                      size: 30,
                    ),
                    _buildNavButton(context, 'assets/images/perfil.png'),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Em um arquivo compartilhado ou como método estático
  Widget _buildRodadasSection(int start, int end, BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 8,
      crossAxisSpacing: 8,
      childAspectRatio: 3.2,
      children: List.generate(end - start + 1, (index) {
        final rodadaNum = start + index;
        final isBlue = rodadaNum % 2 == 1;
        return Container(
          decoration: BoxDecoration(
            color: isBlue ? const Color(0x803B48FF) : const Color(0x80000000),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white.withOpacity(0.3)),
          ),
          alignment: Alignment.center,
          child: Text(
            'Rodada $rodadaNum de 38',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              fontSize: 14,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        );
      }),
    );
  }

  Widget _buildNavButton(
    BuildContext context,
    String assetPath, {
    double size = 24,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: () {
          if (assetPath == 'assets/images/home.png') {
            Navigator.pushNamedAndRemoveUntil(
              context,
              '/home', // Substitua pela sua rota da HomeScreen
              (route) => false,
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Image.asset(assetPath, width: size, height: size),
        ),
      ),
    );
  }
}
