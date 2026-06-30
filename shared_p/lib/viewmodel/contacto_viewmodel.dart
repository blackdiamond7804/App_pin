import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../model/contacto_model.dart';

class ContactoViewModel extends ChangeNotifier {

  static const String _storageKey = 'contactos';

  final List<ContactoModel> _contactos = [];

  List<ContactoModel> get contactos =>
    List.unmodifiable(_contactos);

  ContactoModel? _contactoSeleccionado;

  ContactoModel? get contactoSeleccionado =>
    _contactoSeleccionado;

  Future<void> cargarContactos() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(_storageKey);

    if (data == null) {
      return;
    }

    final List<dynamic> decoded = jsonDecode(data);

    _contactos.clear();

    _contactos.addAll(
      decoded.map(
        (e) => ContactoModel.fromJson(e),
      ),
    );

    notifyListeners();
  }

  Future<void> guardarContactos() async {
    final prefs = await SharedPreferences.getInstance();

    final jsonString = jsonEncode(
      _contactos.map((e) => e.toJson()).toList(),
    );

    await prefs.setString(
      _storageKey,
      jsonString,
    );
  }

  Future<void> crearContacto({
    required String nombre,
    required String telefono,
    required String correo,
  }) async {

    final nuevoContacto = ContactoModel(
      id: DateTime.now().millisecondsSinceEpoch,
      nombre: nombre,
      telefono: telefono,
      correo: correo,
    );

    _contactos.add(nuevoContacto);

    await guardarContactos();

    notifyListeners();
  }

  void seleccionarContacto(ContactoModel contacto) {

    _contactoSeleccionado = contacto;

    notifyListeners();
  }

  Future<void> actualizarContacto({
    required String nombre,
    required String telefono,
    required String correo,
  }) async {

    if (_contactoSeleccionado == null) {
      return;
    }

    final index = _contactos.indexWhere(
      (c) => c.id == _contactoSeleccionado!.id,
    );

    if (index == -1) {
      return;
    }

    _contactos[index] = ContactoModel(
      id: _contactoSeleccionado!.id,
      nombre: nombre,
      telefono: telefono,
      correo: correo,
    );

    await guardarContactos();

    _contactoSeleccionado = null;

    notifyListeners();
  }

  Future<void> eliminarContacto(int id) async {

    _contactos.removeWhere(
      (c) => c.id == id,
    );

    await guardarContactos();

    notifyListeners();
  }

  void limpiarSeleccion() {

    _contactoSeleccionado = null;

    notifyListeners();
  }
}