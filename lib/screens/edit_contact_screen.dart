import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/contact.dart';
import '../services/database_helper.dart';

class EditContactScreen extends StatefulWidget {
  final Contact contact;

  const EditContactScreen({Key? key, required this.contact}) : super(key: key);

  @override
  State<EditContactScreen> createState() => _EditContactScreenState();
}

class _EditContactScreenState extends State<EditContactScreen> {
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  final ImagePicker _picker = ImagePicker();
  String? _imagePath;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.contact.name);
    _phoneController = TextEditingController(text: widget.contact.phone);
    _imagePath = widget.contact.imagePath;
  }

  Future<void> _pickImage() async {
  final pickedFile = await _picker.pickImage(source: ImageSource.camera);
  if (pickedFile != null) {
    setState(() => _imagePath = pickedFile.path);
  }
 }

  void _updateContact() async {
    if (_nameController.text.isEmpty || _phoneController.text.isEmpty || _imagePath == null) return;

    Contact updatedContact = Contact(
      id: widget.contact.id,
      name: _nameController.text,
      phone: _phoneController.text,
      imagePath: _imagePath!,
    );

    await DatabaseHelper.instance.updateContact(updatedContact);

    Navigator.pop(context, true); // volta com sinal de atualização
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Editar Contato")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: _pickImage,
              child: CircleAvatar(
                radius: 50,
                backgroundImage: _imagePath != null ? FileImage(File(_imagePath!)) : null,
              ),
            ),
            TextField(controller: _nameController, decoration: InputDecoration(labelText: "Nome")),
            TextField(controller: _phoneController, decoration: InputDecoration(labelText: "Telefone")),
            SizedBox(height: 20),
            ElevatedButton(onPressed: _updateContact, child: Text("Salvar Alterações")),
          ],
        ),
      ),
    );
  }
}