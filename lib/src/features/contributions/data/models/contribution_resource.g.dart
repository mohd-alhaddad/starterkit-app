// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contribution_resource.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContributorEntry _$ContributorEntryFromJson(Map<String, dynamic> json) =>
    ContributorEntry(
      id: (json['id'] as num?)?.toInt(),
      user: UserMini.fromJson(json['user'] as Map<String, dynamic>),
      isMandatory: json['is_mandatory'] as bool,
      targetAmount: json['target_amount'] as String?,
      paidAmount: json['paid_amount'] as String?,
    );

Map<String, dynamic> _$ContributorEntryToJson(ContributorEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user': instance.user,
      'is_mandatory': instance.isMandatory,
      'target_amount': instance.targetAmount,
      'paid_amount': instance.paidAmount,
    };

ContributionResource _$ContributionResourceFromJson(
  Map<String, dynamic> json,
) => ContributionResource(
  id: (json['id'] as num).toInt(),
  title: json['title'] as String,
  visibility: json['visibility'] as String,
  status: json['status'] as String,
  targetAmount: json['target_amount'] as String,
  currency: json['currency'] as String,
  raisedAmount: json['raised_amount'] as String,
  progressPercent: (json['progress_percent'] as num).toInt(),
  requiresConfirmation: json['requires_confirmation'] as bool,
  creator: UserMini.fromJson(json['creator'] as Map<String, dynamic>),
  beneficiaries: (json['beneficiaries'] as List<dynamic>)
      .map((e) => UserMini.fromJson(e as Map<String, dynamic>))
      .toList(),
  contributors: (json['contributors'] as List<dynamic>)
      .map((e) => ContributorEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
  iAmCreator: json['i_am_creator'] as bool,
  iAmBeneficiary: json['i_am_beneficiary'] as bool,
  iAmContributor: json['i_am_contributor'] as bool,
  description: json['description'] as String?,
  qrCode: json['qr_code'] as String?,
  qrUrl: json['qr_url'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
  closedAt: json['closed_at'] as String?,
);

Map<String, dynamic> _$ContributionResourceToJson(
  ContributionResource instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'visibility': instance.visibility,
  'status': instance.status,
  'target_amount': instance.targetAmount,
  'currency': instance.currency,
  'raised_amount': instance.raisedAmount,
  'progress_percent': instance.progressPercent,
  'requires_confirmation': instance.requiresConfirmation,
  'qr_code': instance.qrCode,
  'qr_url': instance.qrUrl,
  'creator': instance.creator,
  'beneficiaries': instance.beneficiaries,
  'contributors': instance.contributors,
  'i_am_creator': instance.iAmCreator,
  'i_am_beneficiary': instance.iAmBeneficiary,
  'i_am_contributor': instance.iAmContributor,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'closed_at': instance.closedAt,
};
