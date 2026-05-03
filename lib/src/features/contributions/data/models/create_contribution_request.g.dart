// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_contribution_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BeneficiaryInput _$BeneficiaryInputFromJson(Map<String, dynamic> json) =>
    BeneficiaryInput(
      identifier: json['identifier'] as String,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$BeneficiaryInputToJson(BeneficiaryInput instance) =>
    <String, dynamic>{
      'identifier': instance.identifier,
      'name': ?instance.name,
    };

ContributorInput _$ContributorInputFromJson(Map<String, dynamic> json) =>
    ContributorInput(
      identifier: json['identifier'] as String,
      name: json['name'] as String?,
      isMandatory: json['is_mandatory'] as bool,
      targetAmount: json['target_amount'] as num?,
    );

Map<String, dynamic> _$ContributorInputToJson(ContributorInput instance) =>
    <String, dynamic>{
      'identifier': instance.identifier,
      'name': ?instance.name,
      'is_mandatory': instance.isMandatory,
      'target_amount': ?instance.targetAmount,
    };

CreateContributionRequest _$CreateContributionRequestFromJson(
  Map<String, dynamic> json,
) => CreateContributionRequest(
  title: json['title'] as String,
  visibility: json['visibility'] as String,
  targetAmount: json['target_amount'] as num,
  beneficiaries: (json['beneficiaries'] as List<dynamic>)
      .map((e) => BeneficiaryInput.fromJson(e as Map<String, dynamic>))
      .toList(),
  description: json['description'] as String?,
  requiresConfirmation: json['requires_confirmation'] as bool? ?? true,
  contributors:
      (json['contributors'] as List<dynamic>?)
          ?.map((e) => ContributorInput.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$CreateContributionRequestToJson(
  CreateContributionRequest instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': ?instance.description,
  'visibility': instance.visibility,
  'target_amount': instance.targetAmount,
  'requires_confirmation': instance.requiresConfirmation,
  'beneficiaries': instance.beneficiaries,
  'contributors': instance.contributors,
};
