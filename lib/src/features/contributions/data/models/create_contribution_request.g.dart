// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_contribution_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContributorInput _$ContributorInputFromJson(Map<String, dynamic> json) =>
    ContributorInput(
      userId: (json['user_id'] as num).toInt(),
      isMandatory: json['is_mandatory'] as bool,
      targetAmount: json['target_amount'] as num?,
    );

Map<String, dynamic> _$ContributorInputToJson(ContributorInput instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'is_mandatory': instance.isMandatory,
      'target_amount': ?instance.targetAmount,
    };

CreateContributionRequest _$CreateContributionRequestFromJson(
  Map<String, dynamic> json,
) => CreateContributionRequest(
  title: json['title'] as String,
  visibility: json['visibility'] as String,
  targetAmount: json['target_amount'] as num,
  beneficiaryUserIds: (json['beneficiary_user_ids'] as List<dynamic>)
      .map((e) => (e as num).toInt())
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
  'beneficiary_user_ids': instance.beneficiaryUserIds,
  'contributors': instance.contributors,
};
