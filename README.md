# DISCERE 2.0

Aplicativo de organização de estudos: matérias, caderno digital, PDFs com grifos, flashcards com revisão espaçada, questões, Pomodoro, metas e relatórios de desempenho.

Segunda versão do DISCERE, cujo repositório é privado. As escolhas e os motivos estão em [docs/decisoes.md](docs/decisoes.md).

| Matéria (tema claro) | Matérias (tema escuro) |
|---|---|
| ![Detalhes de uma matéria no tema claro](docs/img/materia-claro.png) | ![Lista de matérias no tema escuro](docs/img/materias-escuro.png) |

## Situação

Em construção.

- [x] Cadastro de matérias: criar, editar, arquivar e restaurar
- [x] Tema claro e escuro
- [x] Banco local com migrações testadas
- [ ] Telas e navegação
- [ ] Login e sincronização entre computador e celular
- [ ] Flashcards, questões, caderno, Pomodoro e planejamento do dia

## Tecnologias

- Flutter 3.50.1 e Dart 3.14, com alvo principal na web
- Riverpod para estado e injeção de dependências
- Drift (SQLite); no navegador, SQLite em WebAssembly

## Estrutura

```
lib/
  app/        início do app, tema e providers
  core/       componentes e formatos usados em várias telas
  domain/     regras do negócio, sem Flutter nem banco
  data/       banco de dados e repositórios
  features/   telas, uma pasta por área (library = matérias)
test/         testes de domínio, dados, telas e migrações
drift_schemas/  schema de cada versão do banco
```

## Como rodar

```
flutter pub get
flutter test
flutter run -d chrome
```

Depois de mudar uma tabela: `dart run drift_dev make-migrations` e `dart run build_runner build`.
