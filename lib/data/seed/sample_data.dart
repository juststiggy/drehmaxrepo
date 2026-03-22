// Sample automotive torque data seeded from real-world specifications.
// Sources: BMW TIS, Mercedes WIS, VW ELSA, manufacturer service manuals.

import '../models/vehicle_models.dart';

class SampleData {
  static List<Brand> getAllBrands() => [
        _bmw(),
        _mercedes(),
        _volkswagen(),
        _audi(),
        _porsche(),
      ];

  static Brand _bmw() => Brand(
        id: 'bmw',
        name: 'BMW',
        country: 'Deutschland',
        chassisList: [
          Chassis(
            id: 'bmw-f10',
            chassisCode: 'F10',
            description: '5er Limousine',
            yearFrom: 2010,
            yearTo: 2017,
            models: [
              VehicleModel(
                id: 'bmw-f10-520d',
                modelName: '520d',
                engines: [
                  EngineSpec(
                    id: 'bmw-f10-520d-n47',
                    engineCode: 'N47D20',
                    displacement: '2.0L',
                    fuelType: 'Diesel',
                    powerKw: 135,
                    powerPs: 184,
                    engineTorqueNm: 380,
                    wheelBoltTorqueNm: 140,
                    wheelBoltSize: 'M14x1.25',
                    wheelBoltNote: 'Stahl- und Alufelgen',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 140,
                          note: 'M14x1.25'),
                      TorqueSpec(
                          component: 'Ölablassschraube',
                          torqueNm: 25,
                          note: 'Aluminiumdichtring erneuern'),
                      TorqueSpec(
                          component: 'Ölfiltergehäuse',
                          torqueNm: 25,
                          note: 'Kunststoffgehäuse'),
                      TorqueSpec(
                          component: 'Zylinderkopfschrauben',
                          torqueNm: 40,
                          note: '+ 90° + 90° Drehwinkel'),
                      TorqueSpec(
                          component: 'Bremssattel vorn',
                          torqueNm: 110),
                      TorqueSpec(
                          component: 'Bremssattel hinten',
                          torqueNm: 48),
                      TorqueSpec(
                          component: 'Zündkerzen', torqueNm: 0, note: 'N/A Diesel'),
                      TorqueSpec(
                          component: 'Krümmer/Turbo', torqueNm: 22),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'BMW LL-04 5W-30',
                        fillQuantityLiters: 5.2,
                        note: 'Mit Filterwechsel',
                      ),
                      FluidSpec(
                        fluidType: 'Kühlmittel',
                        specification: 'BMW LC-18',
                        fillQuantityLiters: 8.5,
                      ),
                      FluidSpec(
                        fluidType: 'Getriebeöl (Automatik)',
                        specification: 'ZF Lifeguard 6',
                        fillQuantityLiters: 7.0,
                      ),
                      FluidSpec(
                        fluidType: 'Bremsflüssigkeit',
                        specification: 'DOT 4 LV',
                        fillQuantityLiters: 1.0,
                      ),
                    ],
                    additionalSpecs: const {
                      'Bremsscheibe vorn': '330x24mm',
                      'Bremsscheibe hinten': '330x20mm',
                      'Reifendruck vorn': '2.2 bar',
                      'Reifendruck hinten': '2.5 bar',
                    },
                  ),
                ],
              ),
              VehicleModel(
                id: 'bmw-f10-530d',
                modelName: '530d',
                engines: [
                  EngineSpec(
                    id: 'bmw-f10-530d-n57',
                    engineCode: 'N57D30',
                    displacement: '3.0L',
                    fuelType: 'Diesel',
                    powerKw: 190,
                    powerPs: 258,
                    engineTorqueNm: 560,
                    wheelBoltTorqueNm: 140,
                    wheelBoltSize: 'M14x1.25',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 140,
                          note: 'M14x1.25'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 25),
                      TorqueSpec(
                          component: 'Bremssattel vorn', torqueNm: 110),
                      TorqueSpec(
                          component: 'Bremssattel hinten', torqueNm: 48),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'BMW LL-04 5W-30',
                        fillQuantityLiters: 6.5,
                        note: 'Mit Filterwechsel',
                      ),
                      FluidSpec(
                        fluidType: 'Kühlmittel',
                        specification: 'BMW LC-18',
                        fillQuantityLiters: 9.0,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Chassis(
            id: 'bmw-e90',
            chassisCode: 'E90',
            description: '3er Limousine',
            yearFrom: 2005,
            yearTo: 2012,
            models: [
              VehicleModel(
                id: 'bmw-e90-320d',
                modelName: '320d',
                engines: [
                  EngineSpec(
                    id: 'bmw-e90-320d-n47',
                    engineCode: 'N47D20',
                    displacement: '2.0L',
                    fuelType: 'Diesel',
                    powerKw: 130,
                    powerPs: 177,
                    engineTorqueNm: 350,
                    wheelBoltTorqueNm: 120,
                    wheelBoltSize: 'M12x1.5',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 120,
                          note: 'M12x1.5'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 25),
                      TorqueSpec(
                          component: 'Bremssattel vorn', torqueNm: 80),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'BMW LL-04 5W-30',
                        fillQuantityLiters: 4.75,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Chassis(
            id: 'bmw-g20',
            chassisCode: 'G20',
            description: '3er Limousine',
            yearFrom: 2019,
            yearTo: 2025,
            models: [
              VehicleModel(
                id: 'bmw-g20-320d',
                modelName: '320d',
                engines: [
                  EngineSpec(
                    id: 'bmw-g20-320d-b47',
                    engineCode: 'B47D20',
                    displacement: '2.0L',
                    fuelType: 'Diesel',
                    powerKw: 140,
                    powerPs: 190,
                    engineTorqueNm: 400,
                    wheelBoltTorqueNm: 140,
                    wheelBoltSize: 'M14x1.25',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 140,
                          note: 'M14x1.25'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 25),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'BMW LL-17 FE+ 0W-20',
                        fillQuantityLiters: 5.0,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      );

  static Brand _mercedes() => Brand(
        id: 'mercedes',
        name: 'Mercedes-Benz',
        country: 'Deutschland',
        chassisList: [
          Chassis(
            id: 'mb-w205',
            chassisCode: 'W205',
            description: 'C-Klasse Limousine',
            yearFrom: 2014,
            yearTo: 2021,
            models: [
              VehicleModel(
                id: 'mb-w205-c220d',
                modelName: 'C 220 d',
                engines: [
                  EngineSpec(
                    id: 'mb-w205-c220d-om654',
                    engineCode: 'OM 654',
                    displacement: '2.0L',
                    fuelType: 'Diesel',
                    powerKw: 143,
                    powerPs: 194,
                    engineTorqueNm: 400,
                    wheelBoltTorqueNm: 130,
                    wheelBoltSize: 'M14x1.5',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 130,
                          note: 'M14x1.5'),
                      TorqueSpec(
                          component: 'Ölablassschraube',
                          torqueNm: 30,
                          note: 'Kupferdichtring'),
                      TorqueSpec(
                          component: 'Bremssattel vorn', torqueNm: 105),
                      TorqueSpec(
                          component: 'Bremssattel hinten', torqueNm: 35),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'MB 229.52 5W-30',
                        fillQuantityLiters: 6.0,
                      ),
                      FluidSpec(
                        fluidType: 'Kühlmittel',
                        specification: 'MB 325.6',
                        fillQuantityLiters: 8.0,
                      ),
                    ],
                  ),
                ],
              ),
              VehicleModel(
                id: 'mb-w205-c200',
                modelName: 'C 200',
                engines: [
                  EngineSpec(
                    id: 'mb-w205-c200-m274',
                    engineCode: 'M 274',
                    displacement: '2.0L',
                    fuelType: 'Benzin',
                    powerKw: 135,
                    powerPs: 184,
                    engineTorqueNm: 300,
                    wheelBoltTorqueNm: 130,
                    wheelBoltSize: 'M14x1.5',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 130,
                          note: 'M14x1.5'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 30),
                      TorqueSpec(
                          component: 'Zündkerzen',
                          torqueNm: 25,
                          note: 'Bosch/NGK'),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'MB 229.5 5W-40',
                        fillQuantityLiters: 5.5,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Chassis(
            id: 'mb-w213',
            chassisCode: 'W213',
            description: 'E-Klasse Limousine',
            yearFrom: 2016,
            yearTo: 2023,
            models: [
              VehicleModel(
                id: 'mb-w213-e220d',
                modelName: 'E 220 d',
                engines: [
                  EngineSpec(
                    id: 'mb-w213-e220d-om654',
                    engineCode: 'OM 654',
                    displacement: '2.0L',
                    fuelType: 'Diesel',
                    powerKw: 143,
                    powerPs: 194,
                    engineTorqueNm: 400,
                    wheelBoltTorqueNm: 130,
                    wheelBoltSize: 'M14x1.5',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 130,
                          note: 'M14x1.5'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 30),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'MB 229.52 5W-30',
                        fillQuantityLiters: 6.5,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      );

  static Brand _volkswagen() => Brand(
        id: 'vw',
        name: 'Volkswagen',
        country: 'Deutschland',
        chassisList: [
          Chassis(
            id: 'vw-mk7',
            chassisCode: 'Mk7 / 5G',
            description: 'Golf VII',
            yearFrom: 2012,
            yearTo: 2020,
            models: [
              VehicleModel(
                id: 'vw-golf7-tdi',
                modelName: 'Golf 2.0 TDI',
                engines: [
                  EngineSpec(
                    id: 'vw-golf7-tdi-ea288',
                    engineCode: 'EA288 CRLB',
                    displacement: '2.0L',
                    fuelType: 'Diesel',
                    powerKw: 110,
                    powerPs: 150,
                    engineTorqueNm: 340,
                    wheelBoltTorqueNm: 120,
                    wheelBoltSize: 'M14x1.5',
                    wheelBoltNote: 'Kugelbund',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 120,
                          note: 'M14x1.5 Kugelbund'),
                      TorqueSpec(
                          component: 'Ölablassschraube',
                          torqueNm: 30,
                          note: 'Kunststoff-Ölwanne'),
                      TorqueSpec(
                          component: 'Bremssattel vorn', torqueNm: 30),
                      TorqueSpec(
                          component: 'Bremssattel hinten', torqueNm: 35),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'VW 504.00/507.00 5W-30',
                        fillQuantityLiters: 4.7,
                      ),
                      FluidSpec(
                        fluidType: 'Kühlmittel',
                        specification: 'G13',
                        fillQuantityLiters: 6.0,
                      ),
                      FluidSpec(
                        fluidType: 'Getriebeöl (DSG)',
                        specification: 'VW G 055 529',
                        fillQuantityLiters: 5.4,
                        note: 'DQ381 7-Gang DSG',
                      ),
                    ],
                  ),
                ],
              ),
              VehicleModel(
                id: 'vw-golf7-gti',
                modelName: 'Golf GTI',
                engines: [
                  EngineSpec(
                    id: 'vw-golf7-gti-ea888',
                    engineCode: 'EA888 Gen3 CXCB',
                    displacement: '2.0L',
                    fuelType: 'Benzin',
                    powerKw: 169,
                    powerPs: 230,
                    engineTorqueNm: 350,
                    wheelBoltTorqueNm: 120,
                    wheelBoltSize: 'M14x1.5',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 120,
                          note: 'M14x1.5'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 30),
                      TorqueSpec(
                          component: 'Zündkerzen',
                          torqueNm: 30,
                          note: 'NGK SILZKBR8D8S'),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'VW 504.00 5W-30',
                        fillQuantityLiters: 5.7,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Chassis(
            id: 'vw-t6',
            chassisCode: 'T6 / SG',
            description: 'Transporter / Multivan',
            yearFrom: 2015,
            yearTo: 2023,
            models: [
              VehicleModel(
                id: 'vw-t6-tdi',
                modelName: 'T6 2.0 TDI',
                engines: [
                  EngineSpec(
                    id: 'vw-t6-tdi-ea288',
                    engineCode: 'EA288 CXHA',
                    displacement: '2.0L',
                    fuelType: 'Diesel',
                    powerKw: 110,
                    powerPs: 150,
                    engineTorqueNm: 340,
                    wheelBoltTorqueNm: 180,
                    wheelBoltSize: 'M14x1.5',
                    wheelBoltNote: 'Transporter - höheres Drehmoment',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 180,
                          note: 'M14x1.5 Transporter'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 30),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'VW 507.00 5W-30',
                        fillQuantityLiters: 5.5,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      );

  static Brand _audi() => Brand(
        id: 'audi',
        name: 'Audi',
        country: 'Deutschland',
        chassisList: [
          Chassis(
            id: 'audi-b8',
            chassisCode: 'B8 / 8K',
            description: 'A4 Limousine',
            yearFrom: 2008,
            yearTo: 2016,
            models: [
              VehicleModel(
                id: 'audi-b8-a4-20tdi',
                modelName: 'A4 2.0 TDI',
                engines: [
                  EngineSpec(
                    id: 'audi-b8-a4-20tdi-cjc',
                    engineCode: 'EA288 CJCB',
                    displacement: '2.0L',
                    fuelType: 'Diesel',
                    powerKw: 110,
                    powerPs: 150,
                    engineTorqueNm: 320,
                    wheelBoltTorqueNm: 120,
                    wheelBoltSize: 'M14x1.5',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 120,
                          note: 'M14x1.5 Kugelbund'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 30),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'Audi 507.00 5W-30',
                        fillQuantityLiters: 4.6,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Chassis(
            id: 'audi-b9',
            chassisCode: 'B9 / 8W',
            description: 'A4 Limousine',
            yearFrom: 2016,
            yearTo: 2024,
            models: [
              VehicleModel(
                id: 'audi-b9-a4-40tdi',
                modelName: 'A4 40 TDI',
                engines: [
                  EngineSpec(
                    id: 'audi-b9-a4-40tdi-deta',
                    engineCode: 'EA288 DETA',
                    displacement: '2.0L',
                    fuelType: 'Diesel',
                    powerKw: 140,
                    powerPs: 190,
                    engineTorqueNm: 400,
                    wheelBoltTorqueNm: 120,
                    wheelBoltSize: 'M14x1.5',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 120,
                          note: 'M14x1.5'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 30),
                      TorqueSpec(
                          component: 'Bremssattel vorn', torqueNm: 30),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'Audi 504.00/507.00 5W-30',
                        fillQuantityLiters: 5.4,
                      ),
                      FluidSpec(
                        fluidType: 'Kühlmittel',
                        specification: 'G13',
                        fillQuantityLiters: 7.5,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      );

  static Brand _porsche() => Brand(
        id: 'porsche',
        name: 'Porsche',
        country: 'Deutschland',
        chassisList: [
          Chassis(
            id: 'porsche-991',
            chassisCode: '991',
            description: '911',
            yearFrom: 2011,
            yearTo: 2019,
            models: [
              VehicleModel(
                id: 'porsche-991-carrera',
                modelName: '911 Carrera',
                engines: [
                  EngineSpec(
                    id: 'porsche-991-carrera-30',
                    engineCode: 'MA1.03',
                    displacement: '3.0L Turbo',
                    fuelType: 'Benzin',
                    powerKw: 272,
                    powerPs: 370,
                    engineTorqueNm: 450,
                    wheelBoltTorqueNm: 160,
                    wheelBoltSize: 'M14x1.5',
                    wheelBoltNote: 'Zentralverschluss optional',
                    torqueSpecs: const [
                      TorqueSpec(
                          component: 'Radschrauben',
                          torqueNm: 160,
                          note: 'M14x1.5'),
                      TorqueSpec(
                          component: 'Ölablassschraube', torqueNm: 35),
                      TorqueSpec(
                          component: 'Zündkerzen', torqueNm: 30),
                    ],
                    fluidSpecs: const [
                      FluidSpec(
                        fluidType: 'Motoröl',
                        specification: 'Porsche A40 0W-40',
                        fillQuantityLiters: 8.5,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      );
}
