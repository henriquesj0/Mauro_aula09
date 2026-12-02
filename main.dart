import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Teste(),
  ));
}

class Teste extends StatefulWidget {
  @override
  State<Teste> createState() => _TesteState();
}

class _TesteState extends State<Teste> {
  TextEditingController controlador = TextEditingController();

  String rua = '';
  String bairro = '';
  String cidade = '';
  String estado = '';

  void buscar() async {
    var cep = controlador.text;

    var resposta = await http.get(
      Uri.parse('https://viacep.com.br/ws/$cep/json/'),
    );

    if (resposta.statusCode == 200) {
      var dados = jsonDecode(resposta.body);

      setState(() {
        rua = dados['logradouro'] ?? '';
        bairro = dados['bairro'] ?? '';
        cidade = dados['localidade'] ?? '';
        estado = dados['uf'] ?? '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Consulta CEP'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controlador,
              decoration: InputDecoration(
                labelText: 'CEP',
              ),
            ),
            TextButton(
              onPressed: buscar,
              child: Text('Buscar'),
            ),
            Text('Rua: $rua'),
            Text('Bairro: $bairro'),
            Text('Cidade: $cidade'),
            Text('Estado: $estado'),
          ],
        ),
      ),
    );
  }
}
