# Persona 3 Compendium

App Flutter para visualizar e gerenciar Personas do jogo Persona 3.

## Estrutura

```
lib/
├── core/           # Configurações, tema, rotas, serviços
├── shared/         # Widgets reutilizáveis
└── features/
    ├── persona/    # Feature principal (data, presentation)
    └── splash/     # Splash screen
```

## Executar

```bash
# Instalar dependências
flutter pub get

# Rodar app
flutter run

# Rodar testes
flutter test
```

## PHP Service

```bash
cd php_service
php -S localhost:8080
```

## Configuração

Edite `.env` para configurar URLs da API e serviço PHP.
