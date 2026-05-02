import 'package:json_annotation/json_annotation.dart';

part 'contribution_summary.g.dart';

@JsonSerializable()
class ContributionSummary {
  const ContributionSummary({
    required this.id,
    required this.title,
    required this.visibility,
    required this.status,
    required this.targetAmount,
    required this.raisedAmount,
    required this.progressPercent,
    required this.beneficiaryCount,
    required this.contributorCount,
    required this.requiresConfirmation,
    required this.iAmCreator,
    required this.iAmBeneficiary,
    required this.iAmContributor,
    this.qrCode,
    this.createdAt,
  });

  factory ContributionSummary.fromJson(Map<String, dynamic> json) =>
      _$ContributionSummaryFromJson(json);

  final int id;
  final String title;
  final String visibility;
  final String status;
  @JsonKey(name: 'target_amount')
  final String targetAmount;
  @JsonKey(name: 'raised_amount')
  final String raisedAmount;
  @JsonKey(name: 'progress_percent')
  final int progressPercent;
  @JsonKey(name: 'beneficiary_count')
  final int beneficiaryCount;
  @JsonKey(name: 'contributor_count')
  final int contributorCount;
  @JsonKey(name: 'requires_confirmation')
  final bool requiresConfirmation;
  @JsonKey(name: 'i_am_creator')
  final bool iAmCreator;
  @JsonKey(name: 'i_am_beneficiary')
  final bool iAmBeneficiary;
  @JsonKey(name: 'i_am_contributor')
  final bool iAmContributor;
  @JsonKey(name: 'qr_code')
  final String? qrCode;
  @JsonKey(name: 'created_at')
  final String? createdAt;

  Map<String, dynamic> toJson() => _$ContributionSummaryToJson(this);
}
