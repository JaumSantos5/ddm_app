import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'produto_model.dart';

class BancoService {

  // Conectar com o banco de dados
  Future<Database> iniciarBanco() async {
    String caminho = await getDatabasesPath();

    debugPrint(caminho);

    return await openDatabase(
      join(caminho, 'cardapio.db'),

      onCreate: (db, version) async {

        // Criar tabela de produtos
        await db.execute("""
          CREATE TABLE produto (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nome TEXT,
            descricao TEXT,
            preco REAL,
            imagem TEXT
          )
        """);

        // Cadastrar primeiro produto
        await db.insert("produto", {
          "nome": "Espaguete",
          "descricao": "Molho de tomate e queijo.",
          "preco": 29.90,
          "imagem": "images/espaguete.jpg"
        });

        // Cadastrar segundo produto
        await db.insert("produto", {
          "nome": "Penne Alfredo",
          "descricao": "Molho branco e parmesao.",
          "preco": 34.90,
          "imagem": "images/panne-alfredo.jpg"
        });

        // Cadastrar terceiro produto
        await db.insert("produto", {
          "nome": "Bolonhesa",
          "descricao": "Massa com molho de carne.",
          "preco": 35.90,
          "imagem": "images/espaguete.jpg"
        });

      },

      version: 1,
    );
  }

  // Listar produtos cadastrados
  Future<List<ProdutoModel>> listaProdutos() async {
    final db = await iniciarBanco();

    final List<Map<String, dynamic>> json =
        await db.query("produto");

    return json.map((item) => ProdutoModel.fromJson(item)).toList();
  }
}