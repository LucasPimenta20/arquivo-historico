import 'package:arquivo_historico/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> abrirCadastro(WidgetTester tester) async {
  await tester.tap(find.text('Novo registro'));
  await tester.pumpAndSettle();
}

Future<void> preencher(
  WidgetTester tester,
  String doc,
  String ano,
  String col,
) async {
  await tester.enterText(find.byKey(const Key('documento')), doc);
  await tester.enterText(find.byKey(const Key('ano')), ano);
  await tester.enterText(find.byKey(const Key('colecao')), col);
}

Future<void> salvar(WidgetTester tester) async {
  await tester.tap(find.text('Salvar'));
  await tester.pumpAndSettle();
}

Future<void> cadastrar(WidgetTester tester) async {
  await abrirCadastro(tester);
  await preencher(tester, 'Carta', '1920', 'Municipal');
  await salvar(tester);
}

void main() {
  testWidgets('Lista vazia e cadastro de registro', (tester) async {
    await tester.pumpWidget(const ArquivoHistoricoApp());
    expect(find.text('Nenhum registro cadastrado'), findsOneWidget);
    await cadastrar(tester);
    expect(find.text('Carta'), findsOneWidget);
    expect(find.text('Ano: 1920\nColeção: Municipal'), findsOneWidget);
    expect(find.byType(ListTile), findsOneWidget);
  });

  testWidgets('Edição preenche os dados e substitui sem duplicar', (
    tester,
  ) async {
    await tester.pumpWidget(const ArquivoHistoricoApp());
    await cadastrar(tester);
    await tester.tap(find.text('Carta'));
    await tester.pumpAndSettle();
    expect(find.text('Editar Registro'), findsOneWidget);
    expect(
      tester
          .widget<TextFormField>(find.byKey(const Key('documento')))
          .controller!
          .text,
      'Carta',
    );
    expect(
      tester
          .widget<TextFormField>(find.byKey(const Key('ano')))
          .controller!
          .text,
      '1920',
    );
    expect(
      tester
          .widget<TextFormField>(find.byKey(const Key('colecao')))
          .controller!
          .text,
      'Municipal',
    );
    await preencher(tester, 'Mapa', '1930', 'Estadual');
    await salvar(tester);
    expect(find.text('Carta'), findsNothing);
    expect(find.text('Mapa'), findsOneWidget);
    expect(find.text('Ano: 1930\nColeção: Estadual'), findsOneWidget);
    expect(find.byType(ListTile), findsOneWidget);
  });

  testWidgets('Exclusão remove somente o registro escolhido', (tester) async {
    await tester.pumpWidget(const ArquivoHistoricoApp());
    await cadastrar(tester);
    await abrirCadastro(tester);
    await preencher(tester, 'Mapa', '1930', 'Estadual');
    await salvar(tester);
    await tester.tap(
      find.descendant(
        of: find.widgetWithText(ListTile, 'Carta'),
        matching: find.byTooltip('Excluir registro'),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Carta'), findsNothing);
    expect(find.text('Mapa'), findsOneWidget);
    expect(find.byType(ListTile), findsOneWidget);
    await tester.tap(find.byTooltip('Excluir registro'));
    await tester.pumpAndSettle();
    expect(find.text('Nenhum registro cadastrado'), findsOneWidget);
  });

  testWidgets('Validação rejeita vazios e espaços', (tester) async {
    await tester.pumpWidget(const ArquivoHistoricoApp());
    await abrirCadastro(tester);
    await salvar(tester);
    expect(find.text('Campo obrigatório'), findsNWidgets(3));
    await preencher(tester, '   ', '   ', '   ');
    await salvar(tester);
    expect(find.text('Campo obrigatório'), findsNWidgets(3));
    await preencher(tester, ' Carta ', ' 1920 ', ' Municipal ');
    await salvar(tester);
    expect(find.text('Carta'), findsOneWidget);
    expect(find.text('Ano: 1920\nColeção: Municipal'), findsOneWidget);
  });

  testWidgets('Cancelar edição preserva registro', (tester) async {
    await tester.pumpWidget(const ArquivoHistoricoApp());
    await cadastrar(tester);
    await tester.tap(find.text('Carta'));
    await tester.pumpAndSettle();
    await preencher(tester, 'Mapa', '1930', 'Estadual');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Carta'), findsOneWidget);
    expect(find.text('Mapa'), findsNothing);
  });
}
