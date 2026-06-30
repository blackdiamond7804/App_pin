class AppLocalizations {
  static const Map<String, Map<String, String>> translations = {
    'es': {
      'crud_contactos': 'CRUD Contactos',
      'nombre': 'Nombre',
      'telefono': 'Teléfono',
      'correo': 'Correo',
      'crear': 'Crear',
      'actualizar': 'Actualizar',
      'contactos': 'Contactos',
      'no_contactos': 'No existen contactos',
      'contacto_creado': 'Contacto creado',
      'contacto_actualizado': 'Contacto actualizado',
      'contacto_eliminado': 'Contacto eliminado',
      'campos_requeridos': 'Complete todos los campos',
      'tema_claro': 'Tema Claro',
      'tema_oscuro': 'Tema Oscuro',
      'espanol': 'Español',
      'ingles': 'Inglés',
      'editar': 'Editar',
      'eliminar': 'Eliminar',
    },
    'en': {
      'crud_contactos': 'CRUD Contacts',
      'nombre': 'Name',
      'telefono': 'Phone',
      'correo': 'Email',
      'crear': 'Create',
      'actualizar': 'Update',
      'contactos': 'Contacts',
      'no_contactos': 'No contacts found',
      'contacto_creado': 'Contact created',
      'contacto_actualizado': 'Contact updated',
      'contacto_eliminado': 'Contact deleted',
      'campos_requeridos': 'Complete all fields',
      'tema_claro': 'Light Theme',
      'tema_oscuro': 'Dark Theme',
      'espanol': 'Spanish',
      'ingles': 'English',
      'editar': 'Edit',
      'eliminar': 'Delete',
    },
  };

  static String translate(String key, String languageCode) {
    return translations[languageCode]?[key] ?? translations['es']?[key] ?? key;
  }
}
