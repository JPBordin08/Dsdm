import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: PortfolioApp(),
  ));
}

class PortfolioApp extends StatefulWidget {
  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  final String nome = "João Pedro Stein Bordin";
  final String descricao =
      "17 anos • Estudante de Informática para Internet no IFC - Concórdia";

  final String imagemPerfil =
      "https://i.pinimg.com/originals/ff/77/96/ff77967aebeead18e6810477e0b694fc.jpg";
      
  List<String> escolaridade = [
    "Ensino Médio Técnico em Informática",
  ];
  List<String> projetos = [
    "Campo Minado",
    "Jogo da Velha Triangular",
    "Jogo da Velha em Python",
  ];
  List<String> tecnologias = [
    "Flutter",
    "Dart",
    "Python",
    "HTML/CSS",
  ];

  String secaoAtual = "";

  void abrirFormulario(String secao) {
    secaoAtual = secao;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormularioAdicionar(titulo: secao),
      ),
    ).then((valor) {
      if (valor != null && valor is String && valor.isNotEmpty) {
        setState(() {
          switch (secaoAtual) {
            case "Escolaridade":
              escolaridade.add(valor);
              break;
            case "Projetos":
              projetos.add(valor);
              break;
            case "Tecnologias":
              tecnologias.add(valor);
              break;
          }
        });
      }
    });
  }

  void removerItem(String secao, int index) {
    setState(() {
      switch (secao) {
        case "Escolaridade":
          escolaridade.removeAt(index);
          break;
        case "Projetos":
          projetos.removeAt(index);
          break;
        case "Tecnologias":
          tecnologias.removeAt(index);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlue[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.blue[300],
        title: Text("Meu Portfólio", style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              // FOTO CENTRALIZADA COM BORDA AZUL
              CircleAvatar(
                radius: 62,
                backgroundColor: Colors.blue[600],
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(imagemPerfil),
                ),
              ),

              SizedBox(height: 15),

              // NOME
              Text(
                nome,
                style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900]),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 8),

              // DESCRIÇÃO
              Text(
                descricao,
                style: TextStyle(color: Colors.blueGrey[800], fontSize: 14),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 30),

              // BOTOES DE ADICIONAR INFO
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  botaoSecao("Escolaridade", Icons.school),
                  botaoSecao("Projetos", Icons.code),
                  botaoSecao("Tecnologias", Icons.devices),
                ],
              ),

              SizedBox(height: 30),

              // EXIBIR SEÇÕES COM BOTÃO DE REMOVER
              secaoExibir("Escolaridade", Icons.school, escolaridade),
              Divider(color: Colors.blue[200]),
              secaoExibir("Projetos", Icons.code, projetos),
              Divider(color: Colors.blue[200]),
              secaoExibir("Tecnologias", Icons.devices, tecnologias),
            ],
          ),
        ),
      ),
    );
  }

  Widget botaoSecao(String titulo, IconData icon) {
    return InkWell(
      onTap: () => abrirFormulario(titulo),
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          color: Colors.blue[600],
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: Colors.white),
            SizedBox(height: 8),
            Text(
              titulo,
              style: TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget secaoExibir(String titulo, IconData icon, List<String> lista) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 22, color: Colors.blue[800]),
            SizedBox(width: 8),
            Text(
              titulo,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue[900]),
            ),
          ],
        ),
        SizedBox(height: 8),
        ...lista.asMap().entries.map(
          (entry) {
            int idx = entry.key;
            String item = entry.value;
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 2),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                      child: Text(
                    "• $item",
                    style: TextStyle(fontSize: 15),
                  )),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.blue[600]!),
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 2,
                          offset: Offset(1, 1),
                        )
                      ],
                    ),
                    child: IconButton(
                      onPressed: () => removerItem(titulo, idx),
                      icon: Icon(Icons.delete, color: Colors.blue[700]),
                      splashRadius: 20,
                      tooltip: "Remover",
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        SizedBox(height: 20),
      ],
    );
  }
}

class FormularioAdicionar extends StatelessWidget {
  final String titulo;
  FormularioAdicionar({required this.titulo});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[600],
        title: Text("Adicionar $titulo",
            style: TextStyle(color: Colors.white)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                labelText: "Digite nova informação",
                border: OutlineInputBorder(),
              ),
              maxLines: null,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              style: ButtonStyle(
                  backgroundColor:
                      MaterialStateProperty.all(Colors.blue[600])),
              onPressed: () {
                if (_controller.text.trim().isNotEmpty) {
                  Navigator.pop(context, _controller.text.trim());
                }
              },
              child: Text("Salvar", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }
}