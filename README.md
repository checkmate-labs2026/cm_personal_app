# cm_personal_app

1. Estrutura de Pastas (Organização por Camadas)
lib/
├── core/              # Coisas globais (temas, constantes, rotas)
├── data/
│   ├── models/        # Suas classes de dados (JSON -> Object)
│   ├── repositories/  # Onde decidimos se pegamos dados do Mock ou da API
│   └── mocks/         # Seus arquivos JSON mocado (conforme solicitado)
├── ui/
│   ├── login/         # Tela de Login
│   ├── home/          # Tela Principal (Dashboard)
│   ├── lists/         # Tela de Listas Compartilhadas
│   ├── profile/       # Tela de Perfil
│   └── navigation/    # Onde fica a BottomNavigationBar
└── main.dart          # Ponto de entrada

2. Dependências
dependencies:
  flutter:
    sdk: flutter
  # Para gerenciar o estado da navegação
  provider: ^6.1.1






