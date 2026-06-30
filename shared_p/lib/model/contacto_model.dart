class ContactoModel {
  final int id;
  final String nombre;
  final String telefono;
  final String correo;

  ContactoModel({
    required this.id, 
    required this.nombre, 
    required this.telefono, 
    required this.correo
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'telefono': telefono,
      'correo': correo
    };
  }

  factory ContactoModel.fromJson(Map<String, dynamic> json){
    return ContactoModel(
      id: json['id'], 
      nombre: json['nombre'], 
      telefono: json['telefono'], 
      correo: json['correo']
    );
  }
}