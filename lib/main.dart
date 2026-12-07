import 'package:flutter/material.dart';

void main() => runApp(const ArquivoHistoricoApp());

class ArquivoHistoricoApp extends StatelessWidget {
  const ArquivoHistoricoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arquivo Histórico',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const ArquivoHistorico(),
    );
  }
}

class Registro {
  final String documento;
  final String ano;
  final String colecao;

  const Registro({
    required this.documento,
    required this.ano,
    required this.colecao,
  });
}

class ArquivoHistorico extends StatefulWidget {
  const ArquivoHistorico({super.key});

  @override
  State<ArquivoHistorico> createState() => _ArquivoHistoricoState();
}

class _ArquivoHistoricoState extends State<ArquivoHistorico> {
  // Os registros ficam somente em memória, durante a execução do aplicativo.
  final List<Registro> _registros = [];

  Future<void> _abrirFormulario({int? index}) async {
    final registro = await Navigator.of(context).push<Registro>(
      MaterialPageRoute(
        builder: (_) => FormularioRegistro(
          registro: index == null ? null : _registros[index],
        ),
      ),
    );

    // Voltar sem salvar não altera a lista.
    if (!mounted || registro == null) return;

    setState(() {
      if (index == null) {
        _registros.add(registro);
      } else {
        _registros[index] = registro;
      }
    });
  }

  void _excluirRegistro(int index) {
    setState(() => _registros.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Arquivo Histórico'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: _registros.isEmpty
          ? const Center(child: Text('Nenhum registro cadastrado'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _registros.length,
              itemBuilder: (context, index) {
                final registro = _registros[index];
                return Card(
                  child: ListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: Text(registro.documento),
                    subtitle: Text(
                      'Ano: ${registro.ano}\nColeção: ${registro.colecao}',
                    ),
                    isThreeLine: true,
                    onTap: () => _abrirFormulario(index: index),
                    trailing: IconButton(
                      tooltip: 'Excluir registro',
                      icon: const Icon(Icons.delete_outline),
                      color: Theme.of(context).colorScheme.error,
                      onPressed: () => _excluirRegistro(index),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _abrirFormulario(),
        icon: const Icon(Icons.add),
        label: const Text('Novo registro'),
      ),
    );
  }
}

class FormularioRegistro extends StatefulWidget {
  const FormularioRegistro({super.key, this.registro});

  final Registro? registro;

  @override
  State<FormularioRegistro> createState() => _FormularioRegistroState();
}

class _FormularioRegistroState extends State<FormularioRegistro> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _documento;
  late final TextEditingController _ano;
  late final TextEditingController _colecao;

  @override
  void initState() {
    super.initState();
    _documento = TextEditingController(text: widget.registro?.documento ?? '');
    _ano = TextEditingController(text: widget.registro?.ano ?? '');
    _colecao = TextEditingController(text: widget.registro?.colecao ?? '');
  }

  String? _validar(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatório';
    }
    return null;
  }

  void _salvar() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).pop(
      Registro(
        documento: _documento.text.trim(),
        ano: _ano.text.trim(),
        colecao: _colecao.text.trim(),
      ),
    );
  }

  @override
  void dispose() {
    _documento.dispose();
    _ano.dispose();
    _colecao.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.registro == null ? 'Novo Registro' : 'Editar Registro',
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  TextFormField(
                    key: const Key('documento'),
                    controller: _documento,
                    decoration: const InputDecoration(
                      labelText: 'Documento',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validar,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const Key('ano'),
                    controller: _ano,
                    decoration: const InputDecoration(
                      labelText: 'Ano',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validar,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    key: const Key('colecao'),
                    controller: _colecao,
                    decoration: const InputDecoration(
                      labelText: 'Coleção',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validar,
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: _salvar,
                    icon: const Icon(Icons.save_outlined),
                    label: const Text('Salvar'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
