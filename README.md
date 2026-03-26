# Search Devs

Um aplicativo Flutter para busca de desenvolvedores no GitHub, exibindo perfis detalhados e repositórios com suporte a paginação e histórico de buscas.

## 🚀 Arquitetura e Padrões

O projeto utiliza o padrão **Clean Architecture**, visando a separação de responsabilidades e facilitando a manutenção e testes. O gerenciamento de estado é feito através do **BLoC (Business Logic Component)**.

### Divisão de Camadas:
1.  **Domain (Domínio):** Contém as regras de negócio puras (Entities) e as interfaces dos repositórios. Não depende de nenhuma outra camada.
2.  **Data (Dados):** Implementação dos repositórios, Models (que estendem Entities para conversão JSON) e Data Sources (comunicação com a API do GitHub).
3.  **Presentation (Apresentação):** Widgets de UI (Pages) e a lógica de estado (Blocs).
4.  **Core:** Funcionalidades compartilhadas como cliente HTTP customizado, persistência local e utilitários.

## 📂 Estrutura de Pastas

```text
lib/
├── core/                   # Funcionalidades transversais
│   ├── network/            # Cliente HTTP e tratamento de requisições
│   └── storage/            # Persistência local (SharedPreferences)
├── features/               # Funcionalidades do app separadas por domínio
│   └── github/
│       ├── data/           # Models, Repositories Impl e Data Sources
│       ├── domain/         # Entities e Interfaces de Repositories
│       └── presentation/   # Blocs e UI (Pages/Widgets)
└── main.dart               # Ponto de entrada e Injeção de Dependências
```

## 🛠 Tecnologias Utilizadas

-   **Flutter & Dart**
-   **Flutter BLoC:** Gerenciamento de estado reativo.
-   **HTTP:** Consumo da API REST do GitHub.
-   **Shared Preferences:** Armazenamento das últimas 5 buscas locais.
-   **Url Launcher:** Para abrir links externos de perfis e repositórios.

## ⚙️ Como executar

1. Clone o repositório.
2. Certifique-se de ter o Flutter instalado (`flutter doctor`).
3. Execute `flutter pub get` para baixar as dependências.
4. Execute o projeto com `flutter run`.

---
*Projeto desenvolvido para fins de estudo de arquitetura e boas práticas em Flutter.*
