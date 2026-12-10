class StorageLocations {
  const StorageLocations._();

  static const String defaultFacilityId = 'FAC-ENN-01';
  static const String defaultFacilityName = 'Ennore Receiving Hub (Plant 1)';

  static const String stagingBay = 'Unassigned — Staging Bay';
  static const String quarantineZoneQ1 = 'QUARANTINE-ZONE-Q1';
  static const String quarantineZoneQ2 = 'QUARANTINE-ZONE-Q2';

  static const List<String> availablePutawayBins = [
    'BAY-A1 / RACK-04 / BIN-02',
    'BAY-A2 / RACK-03 / BIN-04',
    'BAY-A3 / RACK-07 / BIN-05',
    'BAY-B2 / RACK-01 / BIN-01',
    'BAY-C1 / RACK-02 / BIN-08',
    'BAY-D1 / RACK-05 / BIN-03',
  ];

  static const List<String> dockBays = [
    'Dock 01',
    'Dock 02',
    'Dock 03',
    'Dock 04',
  ];
}
