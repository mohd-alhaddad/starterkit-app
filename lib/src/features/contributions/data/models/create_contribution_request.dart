import 'package:json_annotation/json_annotation.dart';

part 'create_contribution_request.g.dart';

@JsonSerializable(includeIfNull: false)
class BeneficiaryInput {
  const BeneficiaryInput({required this.identifier, this.name});

  factory BeneficiaryInput.fromJson(Map<String, dynamic> json) =>
      _$BeneficiaryInputFromJson(json);

  final String identifier;
  final String? name;

  Map<String, dynamic> toJson() => _$BeneficiaryInputToJson(this);
}

@JsonSerializable(includeIfNull: false)
class ContributorInput {
  const ContributorInput({
    required this.identifier,
    this.name,
    required this.isMandatory,
    this.targetAmount,
  });

  factory ContributorInput.fromJson(Map<String, dynamic> json) =>
      _$ContributorInputFromJson(json);

  final String identifier;
  final String? name;
  @JsonKey(name: 'is_mandatory')
  final bool isMandatory;
  @JsonKey(name: 'target_amount')
  final num? targetAmount;

  Map<String, dynamic> toJson() => _$ContributorInputToJson(this);
}

@JsonSerializable(includeIfNull: false)
class CreateContributionRequest {
  CreateContributionRequest({
    required this.title,
    required this.visibility,
    required this.targetAmount,
    required this.beneficiaries,
    this.description,
    this.requiresConfirmation = true,
    this.contributors = const [],
  });

  final String title;
  final String? description;
  final String visibility;
  @JsonKey(name: 'target_amount')
  final num targetAmount;
  @JsonKey(name: 'requires_confirmation')
  final bool requiresConfirmation;
  final List<BeneficiaryInput> beneficiaries;
  final List<ContributorInput> contributors;

  Map<String, dynamic> toJson() => _$CreateContributionRequestToJson(this);
}
