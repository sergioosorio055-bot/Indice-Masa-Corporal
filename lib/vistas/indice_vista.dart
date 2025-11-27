import 'package:flutter/material.dart';

class IndiceVista extends StatefulWidget {
  //creacion de pantalla interactiva
  const IndiceVista({super.key});

  @override
  State<IndiceVista> createState() => _IndiceVistaState(); //creacion del estado de la pantalla
}

class _IndiceVistaState extends State<IndiceVista> {
  //Clase con la deifinicion de estados
  final _txtPeso =
      TextEditingController(); //Variable que accede al campo de texto del peso
  final _txtAltura =
      TextEditingController(); //Variable que accede al campo de texto de la altura
  final _keyFormulario =
      GlobalKey<
        FormState
      >(); //Variable que accede al formulario y valida todos los campos a la vez
  String _resultado = "";

  String _calcularIMC(double peso, double altura) {
    //funcion que calcula el IMC y devuelve el resultado
    final imc = peso / (altura * altura);
    String categoria;

    if (imc < 18.5) {
      categoria = "Bajo peso";
    } else if (imc < 25.0) {
      categoria = "Peso normal";
    } else if (imc < 30.0) {
      categoria = "Sobrepeso";
    } else {
      categoria = "Obesidad";
    }

    return "Tu Indice de Masa Corporal es ${imc.toStringAsFixed(2)}\n Tu Categoría es: $categoria"; //Clasifica el resultado en una categoría según el rango y devuelve un texto con el valor del IMC y su categoría
  }

  void _procesar() {
    //Validacion para asegurarse de que los campos no estén vacíos y contengan valores numéricos válidos
    if (_keyFormulario.currentState!.validate()) {
      final peso = double.parse(_txtPeso.text);
      final altura = double.parse(_txtAltura.text);
      final resultado = _calcularIMC(peso, altura);

      setState(() {
        _resultado = resultado;
      });
    }
  }

  @override //Funcion que construye la interfaz de usuario
  Widget build(BuildContext context) {
    return Scaffold(
      //Contenedor base
      backgroundColor: Colors.indigoAccent, //background del scaffold
      appBar: AppBar(
        //Barra superior
        title: const Text('Calculadora de IMC'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        //Permite que el contenido se desplace verticalmente si hay mucho texto
        padding: const EdgeInsets.all(24.0),
        child: Form(
          //Agrupa los campos de entrada para poder validarlos juntos
          key: _keyFormulario,
          child: Column(
            children: [
              const Text(
                'Ingrese su peso y altura:',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                  shadows: [
                    Shadow(
                      offset: Offset(1, 1),
                      blurRadius: 2,
                      color: Colors.black26,
                    ),
                  ],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _txtPeso,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Peso (kg)',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return "<Por favor ingrese su peso>";
                  }
                  final peso = double.tryParse(valor);
                  if (peso == null || peso <= 0) {
                    return "<Peso inválido>";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              TextFormField(
                controller: _txtAltura,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Altura (m)',
                  border: OutlineInputBorder(),
                ),
                validator: (valor) {
                  if (valor == null || valor.isEmpty) {
                    return "<Por favor ingrese su altura>";
                  }
                  final altura = double.tryParse(valor);
                  if (altura == null || altura <= 0) {
                    return "<Altura inválida>";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                //Boton para calcular el IMC
                onPressed: _procesar,
                child: const Text('Calcular IMC'),
              ),
              const SizedBox(height: 32),
              Text(
                _resultado,
                textAlign: TextAlign.center,
              ), //Muestra el resultado final del cálculo
            ],
          ),
        ),
      ),
    );
  }
}
