// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'legal_document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LegalDocument _$LegalDocumentFromJson(Map<String, dynamic> json) =>
    LegalDocument(
      slug: (json['slug'] as String?) ?? '',
      locale: (json['locale'] as String?) ?? 'en',
      title: (json['title'] as String?) ?? '',
      body: (json['body'] as String?) ?? '',
      version: (json['version'] as num?)?.toInt() ?? 1,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$LegalDocumentToJson(LegalDocument instance) =>
    <String, dynamic>{
      'slug': instance.slug,
      'locale': instance.locale,
      'title': instance.title,
      'body': instance.body,
      'version': instance.version,
      'updated_at': instance.updatedAt,
    };
