import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class MeuTimeScreen extends StatefulWidget {
  static const String routeName = 
'/meuTime';
  const MeuTimeScreen({super.key});

  @override
  State<MeuTimeScreen> createState() => _MeuTimeScreenState();
}

class _MeuTimeScreenState extends State<MeuTimeScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> timesEsquerda = [
    {'nome': 'Flamengo', 'img': 'assets/images/flamengo.png'},
    {'nome': 'Corinthians', 'img': 'assets/images/corinthians.png'},
    {'nome': 'Internacional', 'img': 'assets/images/internacional.png'},
    {'nome': 'Grêmio', 'img': 'assets/images/grêmio.png'},
    {'nome': 'Fortaleza', 'img': 'assets/images/fortaleza.png'},
    {'nome': 'Cruzeiro', 'img': 'assets/images/cruzeiro.png'},
    {'nome': 'São Paulo', 'img': 'assets/images/são paulo.png'},
    {'nome': 'Sport Recife', 'img': 'assets/images/sport.png'},
    {'nome': 'Bahia', 'img': 'assets/images/bahia.png'},
    {'nome': 'Botafogo', 'img': 'assets/images/botafogo.png'},
    {'nome': 'Ceará SC', 'img': 'assets/images/ceará.png'},
    {'nome': 'Juventude', 'img': 'assets/images/juventude.png'},
    {'nome': 'EC Vitória', 'img': 'assets/images/vitória.png'},
    {'nome': 'Bragantino', 'img': 'assets/images/red bull bragantino.png'},
    {'nome': 'Santos', 'img': 'assets/images/santos.png'},
  ];

  final List<Map<String, String>> timesDireita = [
    {'nome': 'Vasco', 'img': 'assets/images/vasco.png'},
    {'nome': 'Atlético-MG', 'img': 'assets/images/atlético mineiro.png'},
    {'nome': 'Mirassol', 'img': 'assets/images/mirassol.png'},
    {'nome': 'Palmeiras', 'img': 'assets/images/palmeiras.png'},
    {'nome': 'Fluminense', 'img': 'assets/images/fluminense.png'},
  ];

  List<Map<String, String>> timesEsquerdaFiltrados = [];
  List<Map<String, String>> timesDireitaFiltrados = [];

  @override
  void initState() {
    super.initState(); 
    timesEsquerdaFiltrados = List.from(timesEsquerda);
    timesDireitaFiltrados = List.from(timesDireita);

    _searchController.addListener(() {
      final query = _searchController.text.toLowerCase();
      setState(() {
        timesEsquerdaFiltrados = timesEsquerda
            .where((time) => time['nome']!.toLowerCase().contains(query))
            .toList();
        timesDireitaFiltrados = timesDireita
            .where((time) => time['nome']!.toLowerCase().contains(query))
            .toList();
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000000), Color(0xFF0D0C57)],
            stops: [0.0, 0.6],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: size.width * 0.06,
              vertical: size.height * 0.02,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Image.asset(
                        'assets/images/LogoApp.png',
                        width: size.width * 0.075,
                        height: size.width * 0.075,
                      ),
                    ),
                    Text(
                      'Meu Time',
                      style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                          fontSize: size.width * 0.06,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: size.width * 0.075),
                  ],
                ),
                SizedBox(height: size.height * 0.025),

                
                Container(
                  padding: EdgeInsets.symmetric(horizontal: size.width * 0.04),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(size.width * 0.075),
                  ),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Pesquisar',
                      icon: Icon(Icons.search, color: Colors.black54, size: size.width * 0.05),
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.black54, fontSize: size.width * 0.04),
                    ),
                    style: TextStyle(color: Colors.black, fontSize: size.width * 0.04),
                  ),
                ),
                SizedBox(height: size.height * 0.025),

                Text(
                  'Escolha o seu time do Coração!!!',
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: size.width * 0.045,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: size.height * 0.025),

                
                Expanded(
                  child: (timesEsquerdaFiltrados.isEmpty && timesDireitaFiltrados.isEmpty)
                      ? Center(
                          child: Text(
                            'Nenhum time encontrado.',
                            style: TextStyle(color: Colors.white, fontSize: size.width * 0.05),
                          ),
                        )
                      : SingleChildScrollView(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  children: timesEsquerdaFiltrados.map(
                                    (time) => TimeItem(
                                      nome: time['nome']!,
                                      imagePath: time['img']!,
                                      screenWidth: size.width,
                                    ),
                                  ).toList(),
                                ),
                              ),
                              SizedBox(width: size.width * 0.04),
                              Expanded(
                                child: Column(
                                  children: timesDireitaFiltrados.map(
                                    (time) => TimeItem(
                                      nome: time['nome']!,
                                      imagePath: time['img']!,
                                      screenWidth: size.width,
                                    ),
                                  ).toList(),
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TimeItem extends StatefulWidget {
  final String nome;
  final String imagePath;
  final double screenWidth;

  const TimeItem({
    super.key,
    required this.nome,
    required this.imagePath,
    required this.screenWidth,
  });

  @override
  State<TimeItem> createState() => _TimeItemState();
}

class _TimeItemState extends State<TimeItem> {
  bool isFavorito = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: widget.screenWidth * 0.02),
      child: Row(
        children: [
          Image.asset(
            widget.imagePath,
            width: widget.screenWidth * 0.075,
            height: widget.screenWidth * 0.075,
          ),
          SizedBox(width: widget.screenWidth * 0.02),
          Expanded(
            child: Text(
              widget.nome,
              style: TextStyle(color: Colors.white, fontSize: widget.screenWidth * 0.04),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: Icon(
              isFavorito ? Icons.favorite : Icons.favorite_border,
              color: isFavorito ? Colors.red : Colors.white,
              size: widget.screenWidth * 0.05,
            ),
            onPressed: () {
              setState(() {
                isFavorito = !isFavorito;
              });
            },
          ),
        ],
      ),
    );
  }
}
