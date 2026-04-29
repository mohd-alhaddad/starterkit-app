import 'package:json_annotation/json_annotation.dart';

part 'location_model.g.dart';

@JsonSerializable()
class LocationModel {
  LocationModel({
    this.id,
    this.companyCode,
    this.locationNameA,
    this.locationNameE,
    this.locationStatus,
    this.longitude,
    this.latitude,
    this.allowedSpace,
  });

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$LocationModelToJson(this);

  final int? id;
  final int? companyCode;
  final String? locationNameA;
  final String? locationNameE;
  final String? locationStatus;
  final String? longitude;
  final String? latitude;
  final double? allowedSpace;
}
