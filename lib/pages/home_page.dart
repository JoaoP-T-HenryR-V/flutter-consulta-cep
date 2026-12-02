import 'package:flutter/material.dart';

import '../models/cep.dart';
import '../services/viacep_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = TextEditingController();

  final ViaCepService service = ViaCepService();

  Endereco? endereco;

  bool carregando = false;

  Future<void> pesquisar() async {
    setState(() {
      carregando = true;
      endereco = null;
    });

    endereco = await service.buscarEndereco(controller.text);

    setState(() {
      carregando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar CEP')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Digite o CEP (ex: 01001000)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: pesquisar,
                ),
              ),
            ),
            const SizedBox(height: 15),
            if (carregando) const CircularProgressIndicator(),
            if (endereco != null)
              Expanded(
                child: SingleChildScrollView(
                  child: Card(
                    elevation: 4,
                    margin: const EdgeInsets.only(bottom: 12),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              endereco!.cep,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text('Logradouro: ${endereco!.logradouro}'),
                            const SizedBox(height: 4),
                            Text('Complemento: ${endereco!.complemento}'),
                            const SizedBox(height: 4),
                            Text('Unidade: ${endereco!.unidade}'),
                            const SizedBox(height: 4),
                            Text('Bairro: ${endereco!.bairro}'),
                            const SizedBox(height: 4),
                            Text('Localidade: ${endereco!.localidade}'),
                            const SizedBox(height: 4),
                            Text('UF: ${endereco!.uf}'),
                            const SizedBox(height: 4),
                            Text('Estado: ${endereco!.estado}'),
                            const SizedBox(height: 4),
                            Text('Região: ${endereco!.regiao}'),
                            const SizedBox(height: 4),
                            Text('IBGE: ${endereco!.ibge}'),
                            const SizedBox(height: 4),
                            Text('GIA: ${endereco!.gia}'),
                            const SizedBox(height: 4),
                            Text('DDD: ${endereco!.ddd}'),
                            const SizedBox(height: 4),
                            Text('SIAFI: ${endereco!.siafi}'),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}