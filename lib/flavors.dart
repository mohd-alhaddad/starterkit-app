enum Flavor {
  development,
  staging,
  production,
}

class F {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.development:
        return '[DEV] StarterKit';
      case Flavor.staging:
        return '[STAGING] StarterKit';
      case Flavor.production:
        return 'StarterKit';
    }
  }

}
