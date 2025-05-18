class Trip {
  final String route_id;
  final String service_id;
  final String trip_id;
  final String trip_headsign;
  final int direction_id;
  final String? block_id;
  final String shape_id;

  Trip({
    required this.route_id,
    required this.service_id,
    required this.trip_id,
    required this.trip_headsign,
    required this.direction_id,
    this.block_id,
    required this.shape_id,
  });

  // Trip Class constructor
  factory Trip.fromList(List<dynamic> row) {
    return Trip(
      route_id: row[0],
      service_id: row[1],
      trip_id: row[2],
      trip_headsign: row[3],
      direction_id: row[4],
      shape_id: row[6],
    );
  }

  factory Trip.fromMap(Map<String, dynamic> map) {
    return Trip(
      route_id: map['route_id'],
      service_id: map['service_id'],
      trip_id: map['trip_id'],
      trip_headsign: map['trip_headsign'],
      direction_id: map['direction_id'],
      block_id: map['block_id'],
      shape_id: map['shape_id'],
    );
  }
}
