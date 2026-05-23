import 'package:json_annotation/json_annotation.dart';

part 'item.g.dart';

/// Mirrors `App\Http\Resources\ItemResource` on the API side.
@JsonSerializable()
class Item {
  const Item({
    required this.id,
    required this.name,
    this.slug,
    this.description,
    this.isActive,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);

  final int id;
  final String name;
  final String? slug;
  final String? description;

  @JsonKey(name: 'is_active')
  final bool? isActive;

  @JsonKey(name: 'created_by')
  final int? createdBy;

  @JsonKey(name: 'created_at')
  final String? createdAt;

  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$ItemToJson(this);

  Item copyWith({
    int? id,
    String? name,
    String? slug,
    String? description,
    bool? isActive,
    int? createdBy,
    String? createdAt,
    String? updatedAt,
  }) =>
      Item(
        id: id ?? this.id,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        description: description ?? this.description,
        isActive: isActive ?? this.isActive,
        createdBy: createdBy ?? this.createdBy,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );
}
