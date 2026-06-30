class Borehole {
  int? id;
  int projectId;

  String boreholeNo;

  double? latitude;
  double? longitude;
  double? elevation;

  String weather;

  String started;
  String finished;

  double finalDepth;

  String remarks;

  Borehole({
    this.id,
    required this.projectId,
    required this.boreholeNo,
    this.latitude,
    this.longitude,
    this.elevation,
    required this.weather,
    required this.started,
    required this.finished,
    required this.finalDepth,
    required this.remarks,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "projectId": projectId,
      "boreholeNo": boreholeNo,
      "latitude": latitude,
      "longitude": longitude,
      "elevation": elevation,
      "weather": weather,
      "started": started,
      "finished": finished,
      "finalDepth": finalDepth,
      "remarks": remarks,
    };
  }

  factory Borehole.fromMap(Map<String, dynamic> map) {
    return Borehole(
      id: map["id"],
      projectId: map["projectId"],
      boreholeNo: map["boreholeNo"],
      latitude: map["latitude"],
      longitude: map["longitude"],
      elevation: map["elevation"],
      weather: map["weather"],
      started: map["started"],
      finished: map["finished"],
      finalDepth: map["finalDepth"],
      remarks: map["remarks"],
    );
  }
}
