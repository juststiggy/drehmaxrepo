// Hierarchical vehicle data models for DrehMax.
// Brand -> Year -> Chassis -> Model -> Engine

class TorqueSpec {
  final String component;
  final double torqueNm;
  final String? note;

  const TorqueSpec({
    required this.component,
    required this.torqueNm,
    this.note,
  });

  Map<String, dynamic> toJson() => {
        'component': component,
        'torqueNm': torqueNm,
        if (note != null) 'note': note,
      };

  factory TorqueSpec.fromJson(Map<String, dynamic> json) => TorqueSpec(
        component: json['component'] as String,
        torqueNm: (json['torqueNm'] as num).toDouble(),
        note: json['note'] as String?,
      );

  TorqueSpec copyWith({String? component, double? torqueNm, String? note}) =>
      TorqueSpec(
        component: component ?? this.component,
        torqueNm: torqueNm ?? this.torqueNm,
        note: note ?? this.note,
      );
}

class FluidSpec {
  final String fluidType; // e.g. "Motoröl", "Getriebeöl", "Kühlmittel"
  final String specification; // e.g. "5W-30 LL-04"
  final double? fillQuantityLiters;
  final String? note;

  const FluidSpec({
    required this.fluidType,
    required this.specification,
    this.fillQuantityLiters,
    this.note,
  });

  Map<String, dynamic> toJson() => {
        'fluidType': fluidType,
        'specification': specification,
        if (fillQuantityLiters != null) 'fillQuantityLiters': fillQuantityLiters,
        if (note != null) 'note': note,
      };

  factory FluidSpec.fromJson(Map<String, dynamic> json) => FluidSpec(
        fluidType: json['fluidType'] as String,
        specification: json['specification'] as String,
        fillQuantityLiters: (json['fillQuantityLiters'] as num?)?.toDouble(),
        note: json['note'] as String?,
      );
}

class EngineSpec {
  final String id;
  final String engineCode; // e.g. "N47D20"
  final String displacement; // e.g. "2.0L"
  final String fuelType; // "Diesel", "Benzin"
  final int? powerKw;
  final int? powerPs;
  final int? engineTorqueNm;
  final List<TorqueSpec> torqueSpecs;
  final List<FluidSpec> fluidSpecs;
  final double? wheelBoltTorqueNm; // Radschrauben
  final String? wheelBoltSize;
  final String? wheelBoltNote;
  final Map<String, String> additionalSpecs;

  const EngineSpec({
    required this.id,
    required this.engineCode,
    required this.displacement,
    required this.fuelType,
    this.powerKw,
    this.powerPs,
    this.engineTorqueNm,
    this.torqueSpecs = const [],
    this.fluidSpecs = const [],
    this.wheelBoltTorqueNm,
    this.wheelBoltSize,
    this.wheelBoltNote,
    this.additionalSpecs = const {},
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'engineCode': engineCode,
        'displacement': displacement,
        'fuelType': fuelType,
        if (powerKw != null) 'powerKw': powerKw,
        if (powerPs != null) 'powerPs': powerPs,
        if (engineTorqueNm != null) 'engineTorqueNm': engineTorqueNm,
        'torqueSpecs': torqueSpecs.map((e) => e.toJson()).toList(),
        'fluidSpecs': fluidSpecs.map((e) => e.toJson()).toList(),
        if (wheelBoltTorqueNm != null) 'wheelBoltTorqueNm': wheelBoltTorqueNm,
        if (wheelBoltSize != null) 'wheelBoltSize': wheelBoltSize,
        if (wheelBoltNote != null) 'wheelBoltNote': wheelBoltNote,
        'additionalSpecs': additionalSpecs,
      };

  factory EngineSpec.fromJson(Map<String, dynamic> json) => EngineSpec(
        id: json['id'] as String,
        engineCode: json['engineCode'] as String,
        displacement: json['displacement'] as String,
        fuelType: json['fuelType'] as String,
        powerKw: json['powerKw'] as int?,
        powerPs: json['powerPs'] as int?,
        engineTorqueNm: json['engineTorqueNm'] as int?,
        torqueSpecs: (json['torqueSpecs'] as List<dynamic>?)
                ?.map((e) => TorqueSpec.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
        fluidSpecs: (json['fluidSpecs'] as List<dynamic>?)
                ?.map((e) => FluidSpec.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
        wheelBoltTorqueNm: (json['wheelBoltTorqueNm'] as num?)?.toDouble(),
        wheelBoltSize: json['wheelBoltSize'] as String?,
        wheelBoltNote: json['wheelBoltNote'] as String?,
        additionalSpecs:
            (json['additionalSpecs'] as Map<String, dynamic>?)?.map(
                  (k, v) => MapEntry(k, v.toString()),
                ) ??
                const {},
      );
}

class VehicleModel {
  final String id;
  final String modelName; // e.g. "520d"
  final List<EngineSpec> engines;

  const VehicleModel({
    required this.id,
    required this.modelName,
    this.engines = const [],
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'modelName': modelName,
        'engines': engines.map((e) => e.toJson()).toList(),
      };

  factory VehicleModel.fromJson(Map<String, dynamic> json) => VehicleModel(
        id: json['id'] as String,
        modelName: json['modelName'] as String,
        engines: (json['engines'] as List<dynamic>?)
                ?.map((e) => EngineSpec.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
      );
}

class Chassis {
  final String id;
  final String chassisCode; // e.g. "F10"
  final String? description; // e.g. "5er Limousine"
  final int yearFrom;
  final int yearTo;
  final List<VehicleModel> models;

  const Chassis({
    required this.id,
    required this.chassisCode,
    this.description,
    required this.yearFrom,
    required this.yearTo,
    this.models = const [],
  });

  String get yearRange => '$yearFrom-$yearTo';

  Map<String, dynamic> toJson() => {
        'id': id,
        'chassisCode': chassisCode,
        if (description != null) 'description': description,
        'yearFrom': yearFrom,
        'yearTo': yearTo,
        'models': models.map((e) => e.toJson()).toList(),
      };

  factory Chassis.fromJson(Map<String, dynamic> json) => Chassis(
        id: json['id'] as String,
        chassisCode: json['chassisCode'] as String,
        description: json['description'] as String?,
        yearFrom: json['yearFrom'] as int,
        yearTo: json['yearTo'] as int,
        models: (json['models'] as List<dynamic>?)
                ?.map((e) => VehicleModel.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
      );
}

class Brand {
  final String id;
  final String name; // e.g. "BMW"
  final String? logoAsset;
  final String? country;
  final List<Chassis> chassisList;

  const Brand({
    required this.id,
    required this.name,
    this.logoAsset,
    this.country,
    this.chassisList = const [],
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        if (logoAsset != null) 'logoAsset': logoAsset,
        if (country != null) 'country': country,
        'chassisList': chassisList.map((e) => e.toJson()).toList(),
      };

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
        id: json['id'] as String,
        name: json['name'] as String,
        logoAsset: json['logoAsset'] as String?,
        country: json['country'] as String?,
        chassisList: (json['chassisList'] as List<dynamic>?)
                ?.map((e) => Chassis.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
      );
}
