part of '../app_theme.dart';

@immutable
class _MobileCorners extends BaseCorners with _AppCorners {
  @override
  Radius get none => radius0;

  @override
  Radius get xs => radius4;

  @override
  Radius get sm => radius8;

  @override
  Radius get md => radius12;

  @override
  Radius get lg => radius16;

  @override
  Radius get lgInc => radius20;

  @override
  Radius get xl => radius28;

  @override
  Radius get full => radius10000;
}
