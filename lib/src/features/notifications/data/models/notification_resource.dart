import 'package:json_annotation/json_annotation.dart';

part 'notification_resource.g.dart';

@JsonSerializable()
class NotificationResource {
  const NotificationResource({
    required this.id,
    required this.type,
    required this.payload,
    required this.createdAt,
    this.readAt,
  });

  factory NotificationResource.fromJson(Map<String, dynamic> json) =>
      _$NotificationResourceFromJson(json);

  final String id;
  final String type;
  @JsonKey(name: 'data')
  final Map<String, dynamic> payload;
  @JsonKey(name: 'read_at')
  final String? readAt;
  @JsonKey(name: 'created_at')
  final String createdAt;

  bool get isUnread => readAt == null;

  Map<String, dynamic> toJson() => _$NotificationResourceToJson(this);
}
