// Garage and maintenance tracking models.

class GarageVehicle {
  final String id;
  final String brandName;
  final String chassisCode;
  final String modelName;
  final String engineCode;
  final int year;
  final String? licensePlate;
  final String? vin;
  final int? mileageKm;
  final DateTime addedAt;
  final List<MaintenanceRecord> maintenanceRecords;
  final bool isFavorite;

  const GarageVehicle({
    required this.id,
    required this.brandName,
    required this.chassisCode,
    required this.modelName,
    required this.engineCode,
    required this.year,
    this.licensePlate,
    this.vin,
    this.mileageKm,
    required this.addedAt,
    this.maintenanceRecords = const [],
    this.isFavorite = false,
  });

  String get displayName => '$brandName $modelName ($chassisCode)';

  Map<String, dynamic> toJson() => {
        'id': id,
        'brandName': brandName,
        'chassisCode': chassisCode,
        'modelName': modelName,
        'engineCode': engineCode,
        'year': year,
        if (licensePlate != null) 'licensePlate': licensePlate,
        if (vin != null) 'vin': vin,
        if (mileageKm != null) 'mileageKm': mileageKm,
        'addedAt': addedAt.toIso8601String(),
        'maintenanceRecords':
            maintenanceRecords.map((e) => e.toJson()).toList(),
        'isFavorite': isFavorite,
      };

  factory GarageVehicle.fromJson(Map<String, dynamic> json) => GarageVehicle(
        id: json['id'] as String,
        brandName: json['brandName'] as String,
        chassisCode: json['chassisCode'] as String,
        modelName: json['modelName'] as String,
        engineCode: json['engineCode'] as String,
        year: json['year'] as int,
        licensePlate: json['licensePlate'] as String?,
        vin: json['vin'] as String?,
        mileageKm: json['mileageKm'] as int?,
        addedAt: DateTime.parse(json['addedAt'] as String),
        maintenanceRecords: (json['maintenanceRecords'] as List<dynamic>?)
                ?.map((e) =>
                    MaintenanceRecord.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
        isFavorite: json['isFavorite'] as bool? ?? false,
      );

  GarageVehicle copyWith({
    String? id,
    String? brandName,
    String? chassisCode,
    String? modelName,
    String? engineCode,
    int? year,
    String? licensePlate,
    String? vin,
    int? mileageKm,
    DateTime? addedAt,
    List<MaintenanceRecord>? maintenanceRecords,
    bool? isFavorite,
  }) =>
      GarageVehicle(
        id: id ?? this.id,
        brandName: brandName ?? this.brandName,
        chassisCode: chassisCode ?? this.chassisCode,
        modelName: modelName ?? this.modelName,
        engineCode: engineCode ?? this.engineCode,
        year: year ?? this.year,
        licensePlate: licensePlate ?? this.licensePlate,
        vin: vin ?? this.vin,
        mileageKm: mileageKm ?? this.mileageKm,
        addedAt: addedAt ?? this.addedAt,
        maintenanceRecords: maintenanceRecords ?? this.maintenanceRecords,
        isFavorite: isFavorite ?? this.isFavorite,
      );
}

enum MaintenanceType {
  oilChange,
  brakes,
  clutch,
  battery,
  tires,
  inspection,
  other,
}

extension MaintenanceTypeExtension on MaintenanceType {
  String get displayName {
    switch (this) {
      case MaintenanceType.oilChange:
        return 'Ölwechsel';
      case MaintenanceType.brakes:
        return 'Bremsen';
      case MaintenanceType.clutch:
        return 'Kupplung';
      case MaintenanceType.battery:
        return 'Batterie';
      case MaintenanceType.tires:
        return 'Reifen';
      case MaintenanceType.inspection:
        return 'Inspektion';
      case MaintenanceType.other:
        return 'Sonstiges';
    }
  }

  String get icon {
    switch (this) {
      case MaintenanceType.oilChange:
        return '🛢️';
      case MaintenanceType.brakes:
        return '🔧';
      case MaintenanceType.clutch:
        return '⚙️';
      case MaintenanceType.battery:
        return '🔋';
      case MaintenanceType.tires:
        return '🛞';
      case MaintenanceType.inspection:
        return '📋';
      case MaintenanceType.other:
        return '🔩';
    }
  }
}

class MaintenanceRecord {
  final String id;
  final MaintenanceType type;
  final DateTime date;
  final int? mileageKm;
  final String? description;
  final double? costEur;
  final String? workshopName;

  const MaintenanceRecord({
    required this.id,
    required this.type,
    required this.date,
    this.mileageKm,
    this.description,
    this.costEur,
    this.workshopName,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.index,
        'date': date.toIso8601String(),
        if (mileageKm != null) 'mileageKm': mileageKm,
        if (description != null) 'description': description,
        if (costEur != null) 'costEur': costEur,
        if (workshopName != null) 'workshopName': workshopName,
      };

  factory MaintenanceRecord.fromJson(Map<String, dynamic> json) =>
      MaintenanceRecord(
        id: json['id'] as String,
        type: MaintenanceType.values[json['type'] as int],
        date: DateTime.parse(json['date'] as String),
        mileageKm: json['mileageKm'] as int?,
        description: json['description'] as String?,
        costEur: (json['costEur'] as num?)?.toDouble(),
        workshopName: json['workshopName'] as String?,
      );
}
