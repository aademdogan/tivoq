// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CatalogCategory _$CatalogCategoryFromJson(Map<String, dynamic> json) =>
    _CatalogCategory(
      code: json['code'] as String,
      name: json['name'] as String,
      buildComponent: json['buildComponent'] as bool,
    );

Map<String, dynamic> _$CatalogCategoryToJson(_CatalogCategory instance) =>
    <String, dynamic>{
      'code': instance.code,
      'name': instance.name,
      'buildComponent': instance.buildComponent,
    };

_BrandRef _$BrandRefFromJson(Map<String, dynamic> json) => _BrandRef(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String,
);

Map<String, dynamic> _$BrandRefToJson(_BrandRef instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'slug': instance.slug,
};

_ProductSummary _$ProductSummaryFromJson(Map<String, dynamic> json) =>
    _ProductSummary(
      id: json['id'] as String,
      slug: json['slug'] as String,
      category: json['category'] as String,
      brand: BrandRef.fromJson(json['brand'] as Map<String, dynamic>),
      name: json['name'] as String,
      model: json['model'] as String,
      variant: json['variant'] as String?,
      imageUrl: json['imageUrl'] as String?,
      keySpecs:
          (json['keySpecs'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      demo: json['demo'] as bool,
    );

Map<String, dynamic> _$ProductSummaryToJson(_ProductSummary instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'category': instance.category,
      'brand': instance.brand,
      'name': instance.name,
      'model': instance.model,
      'variant': instance.variant,
      'imageUrl': instance.imageUrl,
      'keySpecs': instance.keySpecs,
      'demo': instance.demo,
    };

_ProductPage _$ProductPageFromJson(Map<String, dynamic> json) => _ProductPage(
  items: (json['items'] as List<dynamic>)
      .map((e) => ProductSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  page: (json['page'] as num).toInt(),
  size: (json['size'] as num).toInt(),
  totalElements: (json['totalElements'] as num).toInt(),
  totalPages: (json['totalPages'] as num).toInt(),
);

Map<String, dynamic> _$ProductPageToJson(_ProductPage instance) =>
    <String, dynamic>{
      'items': instance.items,
      'page': instance.page,
      'size': instance.size,
      'totalElements': instance.totalElements,
      'totalPages': instance.totalPages,
    };

_ProductDetail _$ProductDetailFromJson(
  Map<String, dynamic> json,
) => _ProductDetail(
  id: json['id'] as String,
  slug: json['slug'] as String,
  category: json['category'] as String,
  categoryName: json['categoryName'] as String,
  brand: BrandRef.fromJson(json['brand'] as Map<String, dynamic>),
  name: json['name'] as String,
  model: json['model'] as String,
  variant: json['variant'] as String?,
  imageUrl: json['imageUrl'] as String?,
  status: json['status'] as String,
  demo: json['demo'] as bool,
  identifiers:
      (json['identifiers'] as List<dynamic>?)
          ?.map((e) => ProductIdentifier.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ProductIdentifier>[],
  specGroups:
      (json['specGroups'] as List<dynamic>?)
          ?.map((e) => SpecGroup.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SpecGroup>[],
  missingCriticalSpecs:
      (json['missingCriticalSpecs'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const <String>[],
  extraSpecs:
      json['extraSpecs'] as Map<String, dynamic>? ?? const <String, dynamic>{},
  provenance: Provenance.fromJson(json['provenance'] as Map<String, dynamic>),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ProductDetailToJson(_ProductDetail instance) =>
    <String, dynamic>{
      'id': instance.id,
      'slug': instance.slug,
      'category': instance.category,
      'categoryName': instance.categoryName,
      'brand': instance.brand,
      'name': instance.name,
      'model': instance.model,
      'variant': instance.variant,
      'imageUrl': instance.imageUrl,
      'status': instance.status,
      'demo': instance.demo,
      'identifiers': instance.identifiers,
      'specGroups': instance.specGroups,
      'missingCriticalSpecs': instance.missingCriticalSpecs,
      'extraSpecs': instance.extraSpecs,
      'provenance': instance.provenance,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };

_ProductIdentifier _$ProductIdentifierFromJson(Map<String, dynamic> json) =>
    _ProductIdentifier(
      type: json['type'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$ProductIdentifierToJson(_ProductIdentifier instance) =>
    <String, dynamic>{'type': instance.type, 'value': instance.value};

_SpecGroup _$SpecGroupFromJson(Map<String, dynamic> json) => _SpecGroup(
  title: json['title'] as String,
  items:
      (json['items'] as List<dynamic>?)
          ?.map((e) => SpecItem.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <SpecItem>[],
);

Map<String, dynamic> _$SpecGroupToJson(_SpecGroup instance) =>
    <String, dynamic>{'title': instance.title, 'items': instance.items};

_SpecItem _$SpecItemFromJson(Map<String, dynamic> json) => _SpecItem(
  key: json['key'] as String,
  label: json['label'] as String,
  value: json['value'] as String,
  known: json['known'] as bool,
  critical: json['critical'] as bool,
);

Map<String, dynamic> _$SpecItemToJson(_SpecItem instance) => <String, dynamic>{
  'key': instance.key,
  'label': instance.label,
  'value': instance.value,
  'known': instance.known,
  'critical': instance.critical,
};

_Provenance _$ProvenanceFromJson(Map<String, dynamic> json) => _Provenance(
  dataSource: json['dataSource'] as String,
  specSource: json['specSource'] as String?,
  verifiedAt: json['verifiedAt'] == null
      ? null
      : DateTime.parse(json['verifiedAt'] as String),
  verifiedBy: json['verifiedBy'] as String?,
  verified: json['verified'] as bool,
);

Map<String, dynamic> _$ProvenanceToJson(_Provenance instance) =>
    <String, dynamic>{
      'dataSource': instance.dataSource,
      'specSource': instance.specSource,
      'verifiedAt': instance.verifiedAt?.toIso8601String(),
      'verifiedBy': instance.verifiedBy,
      'verified': instance.verified,
    };
