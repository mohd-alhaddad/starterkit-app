import 'package:json_annotation/json_annotation.dart';

part 'item_requests.g.dart';

/// Body for POST /items and PUT /items/{id}.
///
/// Backend rules (see `App\Http\Rules\ItemRules::baseRules`):
///   - name: required, string, max:255, unique on items.name
///   - description: nullable, string
///   - is_active: nullable, boolean
@JsonSerializable(createFactory: false, includeIfNull: false)
class ItemUpsertRequest {
  ItemUpsertRequest({
    required this.name,
    this.description,
    this.isActive,
  });

  final String name;
  final String? description;

  @JsonKey(name: 'is_active')
  final bool? isActive;

  Map<String, dynamic> toJson() => _$ItemUpsertRequestToJson(this);
}
