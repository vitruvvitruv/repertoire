enum Epoch {
  barock,
  wienerKlassik,
  romantik,
  impressionismus,
  russischeSchule,
  spanischeSchule,
  zwanzigJahrhundert,
}

extension EpochDisplay on Epoch {
  String get displayName {
    switch (this) {
      case Epoch.barock:
        return 'Barock';
      case Epoch.wienerKlassik:
        return 'Wiener Klassik';
      case Epoch.romantik:
        return 'Romantik';
      case Epoch.impressionismus:
        return 'Impressionismus';
      case Epoch.russischeSchule:
        return 'Russische Schule';
      case Epoch.spanischeSchule:
        return 'Spanische Schule';
      case Epoch.zwanzigJahrhundert:
        return '20. Jahrhundert';
    }
  }
}
