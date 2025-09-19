import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Debroi Eventos Buffet',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const BuffetManagerHomePage(),
    );
  }
}

class BuffetManagerHomePage extends StatefulWidget {
  const BuffetManagerHomePage({super.key});

  @override
  State<BuffetManagerHomePage> createState() => _BuffetManagerHomePageState();
}

class _BuffetManagerHomePageState extends State<BuffetManagerHomePage> {
  final List<String> _itensBuffet = [
    'Mini Sanduíches',
    'Canapés Variados',
    'Salgadinhos Finos',
    'Tábua de Frios',
    'Bolo de Chocolate',
  ];
  final TextEditingController _textController = TextEditingController();

  void _adicionarItem(String item) {
    if (item.isNotEmpty) {
      setState(() {
        _itensBuffet.add(item);
      });
      _textController.clear();
      Navigator.of(context).pop();
    }
  }

  void _editarItem(int index, String novoNome) {
    if (novoNome.isNotEmpty) {
      setState(() {
        _itensBuffet[index] = novoNome;
      });
      _textController.clear();
      Navigator.of(context).pop();
    }
  }

  void _removerItem(int index) {
    setState(() {
      _itensBuffet.removeAt(index);
    });
  }

  Future<void> _mostrarDialogoConfirmarExclusao(int index) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirmar Exclusão'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Você tem certeza que deseja excluir o item "${_itensBuffet[index]}"?'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Excluir'),
              onPressed: () {
                _removerItem(index);
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _mostrarDialogoAdicionarEditar({int? index}) async {
    String titulo = 'Adicionar Novo Item';
    String? itemExistente;

    if (index != null) {
      titulo = 'Editar Item';
      itemExistente = _itensBuffet[index];
      _textController.text = itemExistente;
    } else {
      _textController.clear();
    }

    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(titulo),
          content: TextField(
            controller: _textController,
            autofocus: true,
            decoration: const InputDecoration(hintText: 'Nome do item'),
            onSubmitted: (value) {
              if (index == null) {
                _adicionarItem(value);
              } else {
                _editarItem(index, value);
              }
            },
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancelar'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('Salvar'),
              onPressed: () {
                if (index == null) {
                  _adicionarItem(_textController.text);
                } else {
                  _editarItem(index, _textController.text);
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Debroi Eventos - Gerente de Buffet'),
      ),
      body: ListView.builder(
        itemCount: _itensBuffet.length,
        itemBuilder: (context, index) {
          final item = _itensBuffet[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: ListTile(
              title: Text(item),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _mostrarDialogoAdicionarEditar(index: index),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _mostrarDialogoConfirmarExclusao(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _mostrarDialogoAdicionarEditar(),
        tooltip: 'Adicionar Item',
        child: const Icon(Icons.add),
      ),
    );
  }
}