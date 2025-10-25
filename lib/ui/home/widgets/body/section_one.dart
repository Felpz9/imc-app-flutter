import 'dart:math';

import 'package:flutter/material.dart';

class SectionOne extends StatefulWidget {
  const SectionOne({super.key});

  @override
  State<SectionOne> createState() => _SectionOneState();
}

class _SectionOneState extends State<SectionOne> {


  final _textController = List.generate(4, (index) => TextEditingController());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      width: MediaQuery.of(context).size.width,
      margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(color: Colors.grey.withValues(alpha: 0.8), spreadRadius: 5, blurRadius: 7, offset: Offset(0, 3)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                height: 50,
                margin: const EdgeInsets.fromLTRB(15, 40, 15, 20),
                child: TextFormField(
                  controller: _textController[0],
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    labelText: 'Nome',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
              Container(
                height: 50,
                margin: const EdgeInsets.fromLTRB(15, 0, 15, 20),
                child: TextFormField(
                  controller: _textController[1],
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Idade',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 50,
                  margin: const EdgeInsets.fromLTRB(15, 0, 15, 20),
                  child: TextFormField(
                    controller: _textController[2],
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Peso', border: OutlineInputBorder()),
                  ),
                ),
              ),
              Expanded(
                child: Container(
                  height: 50,
                  margin: const EdgeInsets.fromLTRB(0, 0, 15, 20),
                  child: TextFormField(
                    controller: _textController[3],
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Altura', border: OutlineInputBorder()),
                  ),
                ),
              ),
            ],
          ),
          Container(
            height: 50,
            margin: const EdgeInsets.fromLTRB(15, 0, 15, 20),
            child: ElevatedButton(
              onPressed: () {
                final peso = double.parse(_textController[2].text);
                final altura = double.parse(_textController[3].text) / 100;
                final result = calIMC(peso, altura);
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Resultado do IMC'),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Nome: ${_textController[0].text}'),
                          Text('Idade: ${_textController[1].text}'),
                          Text('Peso: ${_textController[2].text}'),
                          Text('Altura: ${_textController[3].text}'),
                          Text('IMC: ${result['imc']}'),
                          Text('Resultado: ${result['result']}'),
                        ]
                      )
                    );
                  }
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              ),
              child: const Text('Calcular'),
            ),
          ),
        ],
      ),
    );
  }

  Map <String, dynamic> calIMC(double peso, double altura) {
    String result = '';
    double imc = peso / pow(altura, 2);
    if (imc < 18.5) {
      result = 'Abaixo do peso';
    } else if (imc >= 18.5 && imc < 24.9) {
      result = 'Peso normal';
    } else if (imc >= 25 && imc < 29.9) {
      result = 'Sobrepeso';
    } else if (imc >= 30 && imc < 34.9) {
      result = 'Obesidade grau I';
    } else if (imc >= 35 && imc < 39.9) {
      result = 'Obesidade grau II';
    } else {
      result = 'Obesidade grau III';
    }
    return {
      'imc': imc.toStringAsFixed(2),
      'result': result,
    };
  }
}
