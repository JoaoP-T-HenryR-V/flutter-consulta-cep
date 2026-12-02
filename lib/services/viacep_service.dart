import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/cep.dart';

class ViaCepService {
  Future<Endereco?> buscarEndereco(String cep) async {
    final cepLimpo = cep.replaceAll(RegExp(r'[^0-9]'), '');
    if (cepLimpo.length != 8) return null;

    final url = 'https://viacep.com.br/ws/$cepLimpo/json/';
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final dados = json.decode(response.body);
      if (dados['erro'] == true) return null;
      return Endereco.fromJson(dados);
    }

    return null;
  }
}