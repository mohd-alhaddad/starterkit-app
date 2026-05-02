// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contribution_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContributionSummary _$ContributionSummaryFromJson(Map<String, dynamic> json) =>
    ContributionSummary(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      visibility: json['visibility'] as String,
      status: json['status'] as String,
      targetAmount: json['target_amount'] as String,
      raisedAmount: json['raised_amount'] as String,
      progressPercent: (json['progress_percent'] as num).toInt(),
      beneficiaryCount: (json['beneficiary_count'] as num).toInt(),
      contributorCount: (json['contributor_count'] as num).toInt(),
      requiresConfirmation: json['requires_confirmation'] as bool,
      iAmCreator: json['i_am_creator'] as bool,
      iAmBeneficiary: json['i_am_beneficiary'] as bool,
      iAmContributor: json['i_am_contributor'] as bool,
      qrCode: json['qr_code'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$ContributionSummaryToJson(
  ContributionSummary instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'visibility': instance.visibility,
  'status': instance.status,
  'target_amount': instance.targetAmount,
  'raised_amount': instance.raisedAmount,
  'progress_percent': instance.progressPercent,
  'beneficiary_count': instance.beneficiaryCount,
  'contributor_count': instance.contributorCount,
  'requires_confirmation': instance.requiresConfirmation,
  'i_am_creator': instance.iAmCreator,
  'i_am_beneficiary': instance.iAmBeneficiary,
  'i_am_contributor': instance.iAmContributor,
  'qr_code': instance.qrCode,
  'created_at': instance.createdAt,
};
