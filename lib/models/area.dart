/// Modelo de Área (Department)
class Area {
  final String id;
  final String nombre;
  final String responsable; // Nombre del responsable del área
  final int empleadosCount;
  final String? descripcion;

  Area({
    required this.id,
    required this.nombre,
    required this.responsable,
    required this.empleadosCount,
    this.descripcion,
  });

  factory Area.fromJson(Map<String, dynamic> json) {
    return Area(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      responsable: json['responsable'] as String,
      empleadosCount: json['empleadosCount'] as int,
      descripcion: json['descripcion'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'responsable': responsable,
      'empleadosCount': empleadosCount,
      'descripcion': descripcion,
    };
  }

  Area copyWith({
    String? id,
    String? nombre,
    String? responsable,
    int? empleadosCount,
    String? descripcion,
  }) {
    return Area(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      responsable: responsable ?? this.responsable,
      empleadosCount: empleadosCount ?? this.empleadosCount,
      descripcion: descripcion ?? this.descripcion,
    );
  }
}
