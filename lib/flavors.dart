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
        return '[DEV] Olfa';
      case Flavor.staging:
        return '[STAGING] Olfa';
      case Flavor.production:
        return 'Olfa';
    }
  }

}
