# Arquivo Histórico

Aplicativo em Flutter para a atividade **AED 08 – Arquivo histórico**, da disciplina CMP2304 – Tecnologia de Construção de Software I.

## Funcionalidades

- Listar registros com Documento como título e Ano e Coleção como informações complementares.
- Cadastrar um registro em uma tela de formulário.
- Selecionar e editar um registro existente sem duplicá-lo.
- Excluir o registro selecionado.
- Validar os três campos obrigatórios, rejeitando valores vazios ou compostos apenas de espaços.

O aplicativo usa `StatefulWidget`, `setState`, uma lista em memória e navegação via `Navigator`. Não utiliza banco de dados, API ou autenticação. Os dados são descartados ao encerrar o aplicativo.

## Como executar

Com Flutter instalado, abra a pasta do projeto no VS Code e execute:

```bash
flutter pub get
flutter run -d chrome
```

O projeto inclui o alvo Web. Para adicionar suporte a Android, Windows ou outras plataformas, execute `flutter create --platforms=android,windows .` na pasta do projeto, conforme necessário.

## Exemplo de teste manual

1. Clique em **Novo registro**.
2. Informe Documento: Carta, Ano: 1920 e Coleção: Municipal.
3. Salve e verifique o registro na lista.
4. Selecione Carta, altere os dados e salve; o item anterior será substituído.
5. Clique na lixeira para excluir o item.
6. Tente salvar sem preencher os campos e depois com apenas espaços; o formulário deve impedir o salvamento.

## Testes

```bash
flutter analyze
flutter test
```

O arquivo `test/widget_test.dart` contém testes de cadastro, listagem, edição sem duplicação, exclusão, rejeição de campos vazios ou com espaços e cancelamento da edição.

## Estrutura

- `lib/main.dart`: modelo de registro, tela de listagem e formulário.
- `test/widget_test.dart`: testes automatizados.
- `pubspec.yaml`: configuração e dependências do Flutter.
- Pastas de plataforma: configuração de execução do aplicativo.
