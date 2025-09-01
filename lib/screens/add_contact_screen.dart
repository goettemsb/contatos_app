import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/contact.dart';
import '../services/database_helper.dart';

class AddContactScreen
    extends
        StatefulWidget {
  const AddContactScreen({
    Key? key,
  }) : super(
         key: key,
       );

  @override
  State<
    AddContactScreen
  >
  createState() => _AddContactScreenState();
}

class _AddContactScreenState
    extends
        State<
          AddContactScreen
        > {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _picker = ImagePicker();
  String? _imagePath;

  /// Método para tirar foto
  Future<
    void
  >
  _pickImage() async {
    final pickedFile = await _picker.pickImage(
      source: ImageSource.camera,
    ); //abre a câmera
    if (pickedFile !=
        null) {
      setState(
        () => _imagePath = pickedFile.path,
      );
    }
  }

  /// Método para salvar no banco
  void _saveContact() async {
    if (_nameController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _imagePath ==
            null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        SnackBar(
          content: Text(
            "Preencha todos os campos e selecione uma foto!",
          ),
        ),
      );
      return;
    }

    Contact newContact = Contact(
      name: _nameController.text,
      phone: _phoneController.text,
      imagePath: _imagePath!,
    );

    await DatabaseHelper.instance.insertContact(
      newContact,
    );

    Navigator.pop(
      context,
      true,
    ); // volta para a Home e avisa que tem atualização
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Novo Contato",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          16.0,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              GestureDetector(
                onTap: _pickImage,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage:
                      _imagePath !=
                          null
                      ? FileImage(
                          File(
                            _imagePath!,
                          ),
                        )
                      : null,
                  child:
                      _imagePath ==
                          null
                      ? Icon(
                          Icons.add_a_photo,
                          size: 40,
                        )
                      : null,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "Nome",
                ),
              ),
              SizedBox(
                height: 10,
              ),
              TextField(
                controller: _phoneController,
                decoration: InputDecoration(
                  labelText: "Telefone",
                ),
                keyboardType: TextInputType.phone,
              ),
              SizedBox(
                height: 20,
              ),
              ElevatedButton(
                onPressed: _saveContact,
                child: Text(
                  "Salvar",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
