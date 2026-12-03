# ScoreZone

Aplicativo mobile de acompanhamento do Campeonato Brasileiro (Série A), desenvolvido em **Flutter**. Reúne placar ao vivo, tabela de jogos por rodada, classificação, estatísticas de partida, narração minuto a minuto e a seleção da rodada, com um tema escuro e identidade visual própria.

> **Status:** protótipo de interface. As telas funcionam e navegam entre si, mas os dados (jogos, placares, classificação, jogadores) são fixos no código e ainda não vêm de uma API.

## Funcionalidades

- **Telas de entrada:** splash de carregamento, boas-vindas, login, criação de conta e recuperação de senha (fluxo de envio de código e redefinição)
- **Home:** menu principal com acesso a todas as seções
- **Placar ao vivo:** lista de partidas em andamento
- **Tabela de jogos:** partidas por rodada (de 1 a 38) com horário, status (Hoje, Amanhã, Ao Vivo) e placar
- **Detalhes da partida:** posse de bola, chutes, chutes a gol, passes, precisão dos passes, escanteios, faltas, impedimentos, cartões e chance de vitória
- **Minuto a minuto:** lances da partida e escalações
- **Classificação:** tabela de pontos corridos com estatísticas dos clubes
- **Meu Time:** busca e escolha do time do coração entre os 20 clubes
- **Melhores da Semana:** "Dream Team" em formação 4-3-3, desenhado sobre o campo
- **Meu Perfil:** dados do usuário e time favorito

## Tecnologias

| Item | Tecnologia |
| --- | --- |
| Framework | Flutter |
| Linguagem | Dart (SDK ^3.7.0) |
| Design | Material Design, tema escuro |
| Fontes | [google_fonts](https://pub.dev/packages/google_fonts) (Poppins e Protest Guerrilla) |
| Plataformas configuradas | Android, iOS, Web, Windows, macOS e Linux |

## Como executar

### Pré-requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install) compatível com Dart 3.7 ou superior
- Um emulador, dispositivo físico ou navegador configurado (`flutter doctor` ajuda a conferir)

### Passos

```bash
# 1. Clone o repositório
git clone https://github.com/<seu-usuario>/ScoreZone.git
cd ScoreZone

# 2. Instale as dependências
flutter pub get

# 3. Execute o app
flutter run
```

Para escolher a plataforma, use `flutter run -d <dispositivo>` (veja a lista com `flutter devices`). Para gerar o APK de release:

```bash
flutter build apk --release
```

## Estrutura do projeto

```
lib/
├── main.dart                 # Ponto de entrada, tema e rotas
├── loading.dart              # Splash inicial
├── inicial.dart              # Tela de boas-vindas
├── entrar.dart               # Login
├── criarconta.dart           # Cadastro
├── enviarcodigo.dart         # Recuperação de senha (envio de código)
├── redefinirsenha.dart       # Recuperação de senha (nova senha)
├── home_screen.dart          # Menu principal
├── live_scores_screen.dart   # Placar ao vivo
├── tabeladejogos.dart        # Tabela de jogos
├── rodadas.dart              # Seleção de rodada
├── match_details_screen.dart # Estatísticas da partida
├── minute_by_minute_screen.dart # Minuto a minuto e escalações
├── classificacao.dart        # Classificação
├── meuTime.dart              # Escolha do time favorito
├── melhoresDaSemana.dart     # Seleção da rodada
└── meuperfil.dart            # Perfil do usuário
assets/images/                # Escudos dos clubes, logo e ícones
```

## Capturas de tela

_Adicione aqui prints das principais telas (por exemplo, em uma pasta `docs/screenshots/`)._

## Próximos passos

- [ ] Integrar uma API de futebol para dados reais e atualização ao vivo
- [ ] Implementar autenticação de verdade (por exemplo, com Firebase Auth)
- [ ] Salvar o time favorito e os dados do usuário
- [ ] Separar dados e regras da interface (models, services e gerenciamento de estado)
- [ ] Reduzir código repetido entre as telas e extrair widgets reutilizáveis
- [ ] Escrever testes de widget para as telas principais

## Licença

Defina a licença do projeto (por exemplo, MIT) e adicione o arquivo `LICENSE`.
