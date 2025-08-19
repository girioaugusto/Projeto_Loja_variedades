import 'package:consumindoapi/app/data/model/produto_model.dart';
import 'package:flutter/material.dart';
import 'package:consumindoapi/app/data/http/http_client.dart';
import 'package:consumindoapi/app/data/repositories/produto_repository.dart';
import 'package:consumindoapi/app/pages/home/stores/produto_store.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ProdutoStore store =
      ProdutoStore(repository: ProdutoRepository(client: HttpClient()));

  @override
  void initState() {
    super.initState();
    store.getProdutos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Consumindo APIs',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: AnimatedBuilder(
        animation: Listenable.merge([store.isLoading, store.erro, store.state]),
        builder: (context, child) {
          if (store.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final erro = store.erro.value;
          if (erro != null && erro.isNotEmpty) {
            return Center(child: Text('Erro: $erro'));
          }

          final List<ProdutoModel> produtos = store.state.value;
          if (produtos.isEmpty) {
            return const Center(child: Text('Nenhum produto encontrado.'));
          }

          return ListView.builder(
            itemCount: produtos.length,
            itemBuilder: (context, index) {
              final p = produtos[index];
              return ListTile(
                leading: Image.network(
                  p.thumbnail,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
                title: Text(p.title),
                subtitle: Text('${p.brand} • ${p.category}'),
                trailing: Text('R\$ ${p.price.toStringAsFixed(2)}'),
              );
            },
          );
        },
      ),
    );
  }
}
