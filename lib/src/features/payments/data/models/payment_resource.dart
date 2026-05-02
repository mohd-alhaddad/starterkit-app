import 'package:json_annotation/json_annotation.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';

part 'payment_resource.g.dart';

@JsonSerializable()
class PaymentResource {
  const PaymentResource({
    required this.id,
    required this.contributionId,
    required this.contributionTitle,
    required this.amount,
    required this.currency,
    required this.status,
    required this.isAnonymous,
    required this.iAmPayer,
    required this.iCanAcknowledge,
    this.payer,
    this.guestName,
    this.evidenceUrl,
    this.note,
    this.acknowledgedAt,
    this.acknowledgedBy,
    this.rejectedAt,
    this.rejectReason,
    this.createdAt,
  });

  factory PaymentResource.fromJson(Map<String, dynamic> json) =>
      _$PaymentResourceFromJson(json);

  final int id;
  @JsonKey(name: 'contribution_id')
  final int contributionId;
  @JsonKey(name: 'contribution_title')
  final String contributionTitle;
  final UserMini? payer;
  @JsonKey(name: 'guest_name')
  final String? guestName;
  final String amount;
  final String currency;
  final String status;
  @JsonKey(name: 'is_anonymous')
  final bool isAnonymous;
  @JsonKey(name: 'evidence_url')
  final String? evidenceUrl;
  final String? note;
  @JsonKey(name: 'acknowledged_at')
  final String? acknowledgedAt;
  @JsonKey(name: 'acknowledged_by')
  final UserMini? acknowledgedBy;
  @JsonKey(name: 'rejected_at')
  final String? rejectedAt;
  @JsonKey(name: 'reject_reason')
  final String? rejectReason;
  @JsonKey(name: 'i_am_payer')
  final bool iAmPayer;
  @JsonKey(name: 'i_can_acknowledge')
  final bool iCanAcknowledge;
  @JsonKey(name: 'created_at')
  final String? createdAt;

  Map<String, dynamic> toJson() => _$PaymentResourceToJson(this);
}
