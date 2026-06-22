// Crear un sistema de listas de mapas que permita agregar, eliminar y modificar contactos
// mediante funciones
void main() {
  List<Map<String, String>> contactos = [];

  agregarContacto(contactos, "001", "Juan", "Centro", "3001111111");
  agregarContacto(contactos, "002", "Ana", "La Pola", "3002222222");
  agregarContacto(contactos, "003", "Carlos", "Las Victorias", "3003333333");

  print("=== LISTA INICIAL ===");
  mostrarContactos(contactos);

  modificarContacto(contactos, "002", "Ana María", "La Pola", "3111111111");

  print("\n=== DESPUÉS DE MODIFICAR ===");
  mostrarContactos(contactos);

  eliminarContacto(contactos, "001");

  print("\n=== DESPUÉS DE ELIMINAR ===");
  mostrarContactos(contactos);
}

void agregarContacto(
  List<Map<String, String>> contactos,
  String id,
  String nombre,
  String direccion,
  String celular,
) {
  contactos.add({
    "id": id,
    "nombre": nombre,
    "direccion": direccion,
    "celular": celular,
  });
}

void eliminarContacto(List<Map<String, String>> contactos, String id) {
  contactos.removeWhere((contacto) => contacto["id"] == id);
}

void modificarContacto(
  List<Map<String, String>> contactos,
  String id,
  String nuevoNombre,
  String nuevaDireccion,
  String nuevoCelular,
) {
  for (var contacto in contactos) {
    if (contacto["id"] == id) {
      contacto["nombre"] = nuevoNombre;
      contacto["direccion"] = nuevaDireccion;
      contacto["celular"] = nuevoCelular;
      break;
    }
  }
}

void mostrarContactos(List<Map<String, String>> contactos) {
  for (var contacto in contactos) {
    contacto.forEach((key, value) {
      print("$key: $value");
    });
    print("--------------------");
  }
}