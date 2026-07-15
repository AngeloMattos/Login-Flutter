import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

final Key = GlobalKey<FormState>();


class Cadastro extends StatefulWidget {
  State<Cadastro> createState() => CadastroState();
}

TextEditingController nomeController = TextEditingController();

TextEditingController emailController = TextEditingController();

TextEditingController senhaController = TextEditingController();

class CadastroState extends State<Cadastro> {
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('Tela', style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: CircleBorder(),
              ),
              child: Icon(CupertinoIcons.arrow_left, color: Colors.white),
            ),

            SizedBox(height: 30),

            Text(
              'Complete os campos abaixo',
              style: TextStyle(
                color: Colors.black,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            Form(
              key: Key,
              child: Column(
                children: [
                  TextFormField(
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return 'Digite o nome';
                      }
                      return null;
                    },
                    controller: nomeController,
                    decoration: InputDecoration(
                      labelText: 'Nome',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  SizedBox(height: 5),

                  TextFormField(
                    validator: (valor){
                      if(valor == null || valor.isEmpty){
                        return 'Digite o Email';
                      }
                    },
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                  ),

                  SizedBox(height: 5),

                  TextFormField(
                    validator: (valor){
                      if(valor == null || valor.length < 6){
                        return 'Senha tem que ter mais de 6 caracteres';
                      }
                    },
                    controller: senhaController,
                    decoration: InputDecoration(
                      labelText: 'Senha',
                      border: OutlineInputBorder(),
                    ),
                    obscureText: true,
                  ),
                ],
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                if(Key.currentState!.validate()) {
                  print('cadastro completo');
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: Size(200, 50),
              ),
              child: Text('Cadastrar', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
