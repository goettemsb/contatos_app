import 'dart:io';
import 'package:flutter/material.dart';
import '../models/contact.dart';
import '../services/database_helper.dart';
import 'add_contact_screen.dart';
import 'edit_contact_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Contact> _contacts = [];

  Future<void> _loadContacts() async {
    final data = await DatabaseHelper.instance.getContacts();
    setState(() => _contacts = data);
  }

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  void _deleteContact(int id) async {
    await DatabaseHelper.instance.deleteContact(id);
    _loadContacts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Agenda de Contatos")),
      body: _contacts.isEmpty
          ? Center(child: Text("Nenhum contato cadastrado"))
          : ListView.builder(
              itemCount: _contacts.length,
              itemBuilder: (context, index) {
                final c = _contacts[index];
                return ListTile(
                  leading: CircleAvatar(backgroundImage: FileImage(File(c.imagePath))),
                  title: Text(c.name),
                  subtitle: Text(c.phone),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) async {
                      if (value == "edit") {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => EditContactScreen(contact: c)),
                        );
                        if (result == true) _loadContacts();
                      } else if (value == "delete") {
                        _deleteContact(c.id!);
                      }
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(value: "edit", child: Text("Editar")),
                      PopupMenuItem(value: "delete", child: Text("Excluir")),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddContactScreen()),
          );
          if (result == true) _loadContacts();
        },
        child: Icon(Icons.add),
      ),
    );
  }
}