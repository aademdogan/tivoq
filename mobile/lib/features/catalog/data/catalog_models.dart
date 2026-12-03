import 'package:freezed_annotation/freezed_annotation.dart';

part 'catalog_models.freezed.dart';
part 'catalog_models.g.dart';

/// `GET /api/v1/categories` öğesi.
@freezed
abstract class CatalogCategory with _$CatalogCategory {
  const factory CatalogCategory({
    required String code,
    required String name,
    required bool buildComponent,
  }) = _CatalogCategory;

  factory CatalogCategory.fromJson(Map<String, dynamic> json) => _$CatalogCategoryFromJson(json);
}

@freezed
abstract class BrandRef with _$BrandRef {
  const factory BrandRef({required String id, required String name, required String slug}) = _BrandRef;

  factory BrandRef.fromJson(Map<String, dynamic> json) => _$BrandRefFromJson(json);
}

/// Liste kartı. [keySpecs] yalnızca bilinen özellikleri içerir (bilinmeyenler özete girmez).
@freezed
abstract class ProductSummary with _$ProductSummary {
  const factory ProductSummary({
    required String id,
    required String slug,
    required String category,
    required BrandRef brand,
    required String name,
    required String model,
    String? variant,
    String? imageUrl,
    @Default(<String>[]) List<String> keySpecs,
    required bool demo,
  }) = _ProductSummary;

  factory ProductSummary.fromJson(Map<String, dynamic> json) => _$ProductSummaryFromJson(json);
}

@freezed
abstract class ProductPage with _$ProductPage {
  const factory ProductPage({
    required List<ProductSummary> items,
    required int page,
    required int size,
    required int totalElements,
    required int totalPages,
  }) = _ProductPage;

  const ProductPage._();

  bool get hasNext => page + 1 < totalPages;

  factory ProductPage.fromJson(Map<String, dynamic> json) => _$ProductPageFromJson(json);
}

/// `GET /api/v1/products/{id}`. Biçimlendirme ve "kritik" işaretlemesi sunucudadır.
@freezed
abstract class ProductDetail with _$ProductDetail {
  const factory ProductDetail({
    required String id,
    required String slug,
    required String category,
    required String categoryName,
    required BrandRef brand,
    required String name,
    required String model,
    String? variant,
    String? imageUrl,
    required String status,
    required bool demo,
    @Default(<ProductIdentifier>[]) List<ProductIdentifier> identifiers,
    @Default(<SpecGroup>[]) List<SpecGroup> specGroups,
    @Default(<String>[]) List<String> missingCriticalSpecs,
    @Default(<String, dynamic>{}) Map<String, dynamic> extraSpecs,
    required Provenance provenance,
    DateTime? updatedAt,
  }) = _ProductDetail;

  factory ProductDetail.fromJson(Map<String, dynamic> json) => _$ProductDetailFromJson(json);
}

@freezed
abstract class ProductIdentifier with _$ProductIdentifier {
  const factory ProductIdentifier({required String type, required String value}) = _ProductIdentifier;

  factory ProductIdentifier.fromJson(Map<String, dynamic> json) => _$ProductIdentifierFromJson(json);
}

@freezed
abstract class SpecGroup with _$SpecGroup {
  const factory SpecGroup({required String title, @Default(<SpecItem>[]) List<SpecItem> items}) = _SpecGroup;

  factory SpecGroup.fromJson(Map<String, dynamic> json) => _$SpecGroupFromJson(json);
}

/// [known] false ise [value] sunucunun "Bilinmiyor" metnidir; arayüz bunu ayrıca vurgular.
@freezed
abstract class SpecItem with _$SpecItem {
  const factory SpecItem({
    required String key,
    required String label,
    required String value,
    required bool known,
    required bool critical,
  }) = _SpecItem;

  factory SpecItem.fromJson(Map<String, dynamic> json) => _$SpecItemFromJson(json);
}

@freezed
abstract class Provenance with _$Provenance {
  const factory Provenance({
    required String dataSource,
    String? specSource,
    DateTime? verifiedAt,
    String? verifiedBy,
    required bool verified,
  }) = _Provenance;

  factory Provenance.fromJson(Map<String, dynamic> json) => _$ProvenanceFromJson(json);
}
