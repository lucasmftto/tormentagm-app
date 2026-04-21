class Campaign {
  final String id;
  final String name;
  final String system;
  final String status; // "ACTIVE", "PAUSED", "FINISHED"
  final int playerCount;
  final int sessionCount;
  final DateTime? lastSessionAt;
  final DateTime createdAt;

  const Campaign({
    required this.id,
    required this.name,
    required this.system,
    required this.status,
    required this.playerCount,
    required this.sessionCount,
    this.lastSessionAt,
    required this.createdAt,
  });

  factory Campaign.fromJson(Map<String, dynamic> json) => Campaign(
        id: json['id'] as String,
        name: json['name'] as String,
        system: json['system'] as String,
        status: json['status'] as String,
        playerCount: json['playerCount'] as int,
        sessionCount: json['sessionCount'] as int,
        lastSessionAt: json['lastSessionAt'] != null
            ? DateTime.parse(json['lastSessionAt'] as String)
            : null,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'system': system,
        'status': status,
        'playerCount': playerCount,
        'sessionCount': sessionCount,
        'lastSessionAt': lastSessionAt?.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      };
}
