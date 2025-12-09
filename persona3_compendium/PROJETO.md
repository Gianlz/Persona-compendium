# Persona 3 Compendium - Documentação do Projeto

## Descrição

Aplicativo Flutter para visualizar e gerenciar Personas do jogo Persona 3, consumindo uma API externa pública e integrando com um serviço PHP local para persistência de dados.

## Requisitos Atendidos

### ✅ API Externa
- **API utilizada:** [PersonaAPI](https://persona-compendium.onrender.com)
- **Funcionalidade:** Lista completa de Personas com stats, arcanas e afinidades elementais

### ✅ Comunicação com Computador Local (PHP)
- Serviço PHP em `php_service/personas.php`
- **GET:** Lista personas salvos localmente
- **POST:** Salva novas personas
- **DELETE:** Remove personas
- Dados persistidos em `php_service/data/personas.json`

### ✅ Integração API + Persistência Local
Os dados da API externa podem ser salvos localmente, permitindo:
- Criar personas customizadas baseadas nos dados da API
- Manter uma coleção pessoal offline

### ✅ Conceitos de Layout e Widgets
- Splash Screen animada (`SplashView`)
- TabBar para navegação entre Compendium e Formulário
- Cards customizados (`PersonaCard`)
- Formulários com validação
- Bottom sheets para detalhes
- Temas customizados (Persona 3 dark theme)
- Widgets reutilizáveis em `shared/widgets/`

### ✅ NoSQL (Diferencial)
- **Sembast** para persistência local no dispositivo
- Funciona em mobile e web (`sembast_web`)
- Cache offline dos dados da API

### ✅ Gerenciamento de Estado (Framework diferente)
- **GetX** - Framework completo para:
  - State management reativo (`.obs`, `Obx`)
  - Injeção de dependências (`Get.put`, `Get.find`)
  - Navegação e rotas (`GetMaterialApp`, `Get.toNamed`)
- Diferente dos apresentados em aula (Provider/Bloc)

### ✅ Testes

| Tipo | Arquivo | Descrição |
|------|---------|-----------|
| Unitário | `test/unit/persona_model_test.dart` | Testes do modelo PersonaModel |
| Unitário | `test/unit/database_service_test.dart` | Testes do serviço de banco |
| Widget | `test/widget/persona_card_test.dart` | Teste do widget PersonaCard |
| Integração | `integration_test/app_test.dart` | Teste de fluxo completo do app |

## Estrutura do Projeto

```
lib/
├── core/
│   ├── constants/      # Constantes do app
│   ├── routes/         # Definição de rotas GetX
│   ├── services/       # DatabaseService, EnvService
│   └── theme/          # Tema visual Persona 3
├── shared/
│   └── widgets/        # Widgets reutilizáveis
└── features/
    ├── persona/
    │   ├── data/
    │   │   ├── models/       # PersonaModel
    │   │   └── repositories/ # PersonaRepository
    │   └── presentation/
    │       ├── controllers/  # PersonaController (GetX)
    │       └── views/        # Telas do app
    └── splash/               # Splash screen
```

## Como Executar

```bash
# 1. Instalar dependências
make setup

# 2. Iniciar servidor PHP (terminal separado)
make php-server

# 3. Executar app
make run-web    # Web
make run        # Mobile
```

## Comandos de Teste

```bash
make test           # Unitários + Widget
make test-all       # Todos (inclui integração)
make analyze        # Análise estática
```

## Tecnologias

| Categoria | Tecnologia |
|-----------|------------|
| Framework | Flutter 3.x |
| Linguagem | Dart 3.10+ |
| Estado | GetX |
| HTTP | http package |
| NoSQL Local | Sembast |
| Backend Local | PHP |
| Ambiente | flutter_dotenv |
| Linting | flutter_lints (strict) |
