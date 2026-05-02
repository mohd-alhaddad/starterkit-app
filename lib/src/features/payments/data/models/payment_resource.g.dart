// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_resource.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentResource _$PaymentResourceFromJson(Map<String, dynamic> json) =>
    PaymentResource(
      id: (json['id'] as num).toInt(),
      contributionId: (json['contribution_id'] as num).toInt(),
      contributionTitle: json['contribution_title'] as String,
      amount: json['amount'] as String,
      currency: json['currency'] as String,
      status: json['status'] as String,
      isAnonymous: json['is_anonymous'] as bool,
      iAmPayer: json['i_am_payer'] as bool,
      iCanAcknowledge: json['i_can_acknowledge'] as bool,
      payer: json['payer'] == null
          ? null
          : UserMini.fromJson(json['payer'] as Map<String, dynamic>),
      guestName: json['guest_name'] as String?,
      evidenceUrl: json['evidence_url'] as String?,
      note: json['note'] as String?,
      acknowledgedAt: json['acknowledged_at'] as String?,
      acknowledgedBy: json['acknowledged_by'] == null
          ? null
          : UserMini.fromJson(json['acknowledged_by'] as Map<String, dynamic>),
      rejectedAt: json['rejected_at'] as String?,
      rejectReason: json['reject_reason'] as String?,
      createdAt: json['created_at'] as String?,
    );

Map<String, dynamic> _$PaymentResourceToJson(PaymentResource instance) =>
    <String, dynamic>{
      'id': instance.id,
      'contribution_id': instance.contributionId,
      'contribution_title': instance.contributionTitle,
      'payer': instance.payer,
      'guest_name': instance.guestName,
      'amount': instance.amount,
      'currency': instance.currency,
      'status': instance.status,
      'is_anonymous': instance.isAnonymous,
      'evidence_url': instance.evidenceUrl,
      'note': instance.note,
      'acknowledged_at': instance.acknowledgedAt,
      'acknowledged_by': instance.acknowledgedBy,
      'rejected_at': instance.rejectedAt,
      'reject_reason': instance.rejectReason,
      'i_am_payer': instance.iAmPayer,
      'i_can_acknowledge': instance.iCanAcknowledge,
      'created_at': instance.createdAt,
    };
