import 'package:consumindoapi/app/data/http/exceptions.dart';
import 'package:consumindoapi/app/data/model/produto_model.dart';
import 'package:consumindoapi/app/data/repositories/produto_repository.dart';
import 'package:flutter/cupertino.dart';

class ProdutoStore {

  final IProdutoRepository repository;

  //variaveis reativa para o loading

  final ValueNotifier<bool> isLoading = ValueNotifier<bool>(false);

  //Variavel reativa para o state

  final ValueNotifier<List<ProdutoModel>> state = ValueNotifier<List<ProdutoModel>>([]);

  //variavel reativa para o erro

  final ValueNotifier<String> erro = ValueNotifier<String>('');

  ProdutoStore({required this.repository});

  Future getProdutos() async {
    isLoading.value = true;

    try {
       final result = await repository.getProdutos();
       state.value = result;
    } on NotFoundException catch (e) {
      erro.value = e.message;
    }
    catch (e) {
      erro.value = e.toString();
    }

    isLoading.value = false;
  }


}