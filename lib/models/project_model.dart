class Project {
  int? id;
  String name;
  String client;
  String location;
  String status;

  Project({
    this.id,
    required this.name,
    required this.client,
    required this.location,
    required this.status,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'client': client,
      'location': location,
      'status': status,
    };
  }

  factory Project.fromMap(Map<String, dynamic> map) {
    return Project(
      id: map['id'],
      name: map['name'],
      client: map['client'],
      location: map['location'],
      status: map['status'],
    );
  }
}
