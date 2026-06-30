import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/pin_model.dart';

class PinViewModel extends ChangeNotifier {
  static const String _pinclave = 'usuario_pin';
  static const String _pinPorDefecto = '1234';

  PinModel _pinModel = PinModel.empty();
  String _entradaPin = '';
  String _mensaje = '';
  bool _esCorrecto = false;

  String get entradaPin => _entradaPin;
  String get mensaje => _mensaje;
  bool get esCorrecto => _esCorrecto;
  int get pinLength => _entradaPin.length;

  Future<void> loadPin() async {
    final prefs = await SharedPreferences.getInstance();

    String savedPin = prefs.getString(_pinclave) ?? '';

    if (savedPin.isEmpty) {
      savedPin = _pinPorDefecto;
      await prefs.setString(_pinclave, savedPin);
    }

    _pinModel = PinModel(pin: savedPin);
    _mensaje = '';
    _esCorrecto = false;
    notifyListeners();
  }

  bool addNumber(String number) {
    if (_entradaPin.length < 4) {
      _entradaPin += number;
      _mensaje = '';
      _esCorrecto = false;
      notifyListeners();
    }

    if (_entradaPin.length == 4) {
      return validatePin();
    }

    return false;
  }

  bool validatePin() {
    if (_entradaPin.length < 4) {
      _mensaje = '';
      _esCorrecto = false;
      notifyListeners();
      return false;
    }

    if (_entradaPin == _pinModel.pin) {
      _mensaje = 'El pin es correcto';
      _esCorrecto = true;
      notifyListeners();
      return true;
    }

    _mensaje = 'PIN incorrecto';
    _esCorrecto = false;
    notifyListeners();
    return false;
  }

  Future<bool> changePin(String newPin) async {
    if (newPin.length != 4) {
      _mensaje = 'El PIN debe tener 4 dígitos';
      notifyListeners();
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_pinclave, newPin);

    _pinModel = PinModel(pin: newPin);
    _entradaPin = '';
    _mensaje = 'PIN actualizado';
    _esCorrecto = false;
    notifyListeners();
    return true;
  }

  Future<bool> forgotPin() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_pinclave, _pinPorDefecto);

    _pinModel = PinModel(pin: _pinPorDefecto);
    _entradaPin = '';
    _mensaje = 'PIN recuperado: $_pinPorDefecto';
    _esCorrecto = false;
    notifyListeners();
    return true;
  }

  Future<bool> deletePin() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_pinclave);

    _pinModel = PinModel.empty();
    _entradaPin = '';
    _mensaje = 'PIN eliminado';
    _esCorrecto = false;
    notifyListeners();
    return true;
  }
}