import 'package:flutter/material.dart';
import 'package:scorezone/classificacao.dart';
import 'package:scorezone/rodadas.dart';
import 'package:scorezone/loading.dart';
import 'package:scorezone/inicial.dart';
import 'package:scorezone/home_screen.dart';
import 'package:scorezone/live_scores_screen.dart';
import 'package:scorezone/meuTime.dart';
import 'package:scorezone/melhoresDaSemana.dart';
import 'package:scorezone/tabeladejogos.dart'; // Adicione esta importação

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScoreZone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        // Personalize seu tema escuro aqui
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF1B1EC6),
          secondary: const Color(0xFF0D0C57),
        ),
        scaffoldBackgroundColor: Colors.black,
      ),
      // Rota inicial vai pra tela de loading (splash)
      home: const Loading(),
      // Defina todas as rotas nomeadas do projeto
      routes: {
        '/inicial': (context) => const Inicial(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        LiveScoresScreen.routeName: (context) => const LiveScoresScreen(),
        MeuTimeScreen.routeName: (context) => const MeuTimeScreen(),
        MelhoresDaSemanaScreen.routeName:
            (context) => const MelhoresDaSemanaScreen(),
        Classificacao.routeName:
            (context) => const Classificacao(), // Adicionada
        Rodadas.routeName: (context) => const Rodadas(), // Adicionada
        Tabeladejogos.routeName:
            (context) => const Tabeladejogos(), // Adicionada
      },
      // Configuração para rotas não encontradas
      onGenerateRoute: (settings) {
        // Você pode adicionar lógica para rotas dinâmicas aqui se necessário
        return MaterialPageRoute(
          builder:
              (context) => const Scaffold(
                body: Center(child: Text('Página não encontrada')),
              ),
        );
      },
    );
  }
}
