import 'package:json_annotation/json_annotation.dart';
import 'package:starterkit/src/features/auth/data/models/user.dart';

part 'contribution_resource.g.dart';

@JsonSerializable()
class ContributorEntry {
  const ContributorEntry({
    required this.id,
    required this.user,
    required this.isMandatory,
    this.targetAmount,
    this.paidAmount,
  });

  factory ContributorEntry.fromJson(Map<String, dynamic> json) =>
      _$ContributorEntryFromJson(json);

  final int id;
  final UserMini user;
  @JsonKey(name: 'is_mandatory')
  final bool isMandatory;
  @JsonKey(name: 'target_amount')
  final String? targetAmount;
  @JsonKey(name: 'paid_amount')
  final String? paidAmount;

  Map<String, dynamic> toJson() => _$ContributorEntryToJson(this);
}

@JsonSerializable()
class ContributionResource {
  const ContributionResource({
    required this.id,
    required this.title,
    required this.visibility,
    required this.status,
    required this.targetAmount,
    required this.currency,
    required this.raisedAmount,
    required this.progressPercent,
    required this.requiresConfirmation,
    required this.creator,
    required this.beneficiaries,
    required this.contributors,
    required this.iAmCreator,
    required this.iAmBeneficiary,
    required this.iAmContributor,
    this.description,
    this.qrCode,
    this.qrUrl,
    this.createdAt,
    this.updatedAt,
    this.closedAt,
  });

  factory ContributionResource.fromJson(Map<String, dynamic> json) =>
      _$ContributionResourceFromJson(json);

  final int id;
  final String title;
  final String? description;
  final String visibility;
  final String status;
  @JsonKey(name: 'target_amount')
  final String targetAmount;
  final String currency;
  @JsonKey(name: 'raised_amount')
  final String raisedAmount;
  @JsonKey(name: 'progress_percent')
  final int progressPercent;
  @JsonKey(name: 'requires_confirmation')
  final bool requiresConfirmation;
  @JsonKey(name: 'qr_code')
  final String? qrCode;
  @JsonKey(name: 'qr_url')
  final String? qrUrl;
  final UserMini creator;
  final List<UserMini> beneficiaries;
  final List<ContributorEntry> contributors;
  @JsonKey(name: 'i_am_creator')
  final bool iAmCreator;
  @JsonKey(name: 'i_am_beneficiary')
  final bool iAmBeneficiary;
  @JsonKey(name: 'i_am_contributor')
  final bool iAmContributor;
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @JsonKey(name: 'closed_at')
  final String? closedAt;

  Map<String, dynamic> toJson() => _$ContributionResourceToJson(this);
}
