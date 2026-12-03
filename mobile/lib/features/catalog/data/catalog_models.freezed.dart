// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CatalogCategory {

 String get code; String get name; bool get buildComponent;
/// Create a copy of CatalogCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogCategoryCopyWith<CatalogCategory> get copyWith => _$CatalogCategoryCopyWithImpl<CatalogCategory>(this as CatalogCategory, _$identity);

  /// Serializes this CatalogCategory to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogCategory&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.buildComponent, buildComponent) || other.buildComponent == buildComponent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,buildComponent);

@override
String toString() {
  return 'CatalogCategory(code: $code, name: $name, buildComponent: $buildComponent)';
}


}

/// @nodoc
abstract mixin class $CatalogCategoryCopyWith<$Res>  {
  factory $CatalogCategoryCopyWith(CatalogCategory value, $Res Function(CatalogCategory) _then) = _$CatalogCategoryCopyWithImpl;
@useResult
$Res call({
 String code, String name, bool buildComponent
});




}
/// @nodoc
class _$CatalogCategoryCopyWithImpl<$Res>
    implements $CatalogCategoryCopyWith<$Res> {
  _$CatalogCategoryCopyWithImpl(this._self, this._then);

  final CatalogCategory _self;
  final $Res Function(CatalogCategory) _then;

/// Create a copy of CatalogCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? name = null,Object? buildComponent = null,}) {
  return _then(_self.copyWith(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,buildComponent: null == buildComponent ? _self.buildComponent : buildComponent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogCategory].
extension CatalogCategoryPatterns on CatalogCategory {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogCategory() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogCategory value)  $default,){
final _that = this;
switch (_that) {
case _CatalogCategory():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogCategory value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogCategory() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String name,  bool buildComponent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogCategory() when $default != null:
return $default(_that.code,_that.name,_that.buildComponent);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String name,  bool buildComponent)  $default,) {final _that = this;
switch (_that) {
case _CatalogCategory():
return $default(_that.code,_that.name,_that.buildComponent);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String name,  bool buildComponent)?  $default,) {final _that = this;
switch (_that) {
case _CatalogCategory() when $default != null:
return $default(_that.code,_that.name,_that.buildComponent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogCategory implements CatalogCategory {
  const _CatalogCategory({required this.code, required this.name, required this.buildComponent});
  factory _CatalogCategory.fromJson(Map<String, dynamic> json) => _$CatalogCategoryFromJson(json);

@override final  String code;
@override final  String name;
@override final  bool buildComponent;

/// Create a copy of CatalogCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogCategoryCopyWith<_CatalogCategory> get copyWith => __$CatalogCategoryCopyWithImpl<_CatalogCategory>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogCategoryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogCategory&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.buildComponent, buildComponent) || other.buildComponent == buildComponent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,code,name,buildComponent);

@override
String toString() {
  return 'CatalogCategory(code: $code, name: $name, buildComponent: $buildComponent)';
}


}

/// @nodoc
abstract mixin class _$CatalogCategoryCopyWith<$Res> implements $CatalogCategoryCopyWith<$Res> {
  factory _$CatalogCategoryCopyWith(_CatalogCategory value, $Res Function(_CatalogCategory) _then) = __$CatalogCategoryCopyWithImpl;
@override @useResult
$Res call({
 String code, String name, bool buildComponent
});




}
/// @nodoc
class __$CatalogCategoryCopyWithImpl<$Res>
    implements _$CatalogCategoryCopyWith<$Res> {
  __$CatalogCategoryCopyWithImpl(this._self, this._then);

  final _CatalogCategory _self;
  final $Res Function(_CatalogCategory) _then;

/// Create a copy of CatalogCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? name = null,Object? buildComponent = null,}) {
  return _then(_CatalogCategory(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,buildComponent: null == buildComponent ? _self.buildComponent : buildComponent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$BrandRef {

 String get id; String get name; String get slug;
/// Create a copy of BrandRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BrandRefCopyWith<BrandRef> get copyWith => _$BrandRefCopyWithImpl<BrandRef>(this as BrandRef, _$identity);

  /// Serializes this BrandRef to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BrandRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug);

@override
String toString() {
  return 'BrandRef(id: $id, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class $BrandRefCopyWith<$Res>  {
  factory $BrandRefCopyWith(BrandRef value, $Res Function(BrandRef) _then) = _$BrandRefCopyWithImpl;
@useResult
$Res call({
 String id, String name, String slug
});




}
/// @nodoc
class _$BrandRefCopyWithImpl<$Res>
    implements $BrandRefCopyWith<$Res> {
  _$BrandRefCopyWithImpl(this._self, this._then);

  final BrandRef _self;
  final $Res Function(BrandRef) _then;

/// Create a copy of BrandRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? slug = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BrandRef].
extension BrandRefPatterns on BrandRef {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BrandRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BrandRef() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BrandRef value)  $default,){
final _that = this;
switch (_that) {
case _BrandRef():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BrandRef value)?  $default,){
final _that = this;
switch (_that) {
case _BrandRef() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String slug)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BrandRef() when $default != null:
return $default(_that.id,_that.name,_that.slug);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String slug)  $default,) {final _that = this;
switch (_that) {
case _BrandRef():
return $default(_that.id,_that.name,_that.slug);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String slug)?  $default,) {final _that = this;
switch (_that) {
case _BrandRef() when $default != null:
return $default(_that.id,_that.name,_that.slug);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BrandRef implements BrandRef {
  const _BrandRef({required this.id, required this.name, required this.slug});
  factory _BrandRef.fromJson(Map<String, dynamic> json) => _$BrandRefFromJson(json);

@override final  String id;
@override final  String name;
@override final  String slug;

/// Create a copy of BrandRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BrandRefCopyWith<_BrandRef> get copyWith => __$BrandRefCopyWithImpl<_BrandRef>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BrandRefToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BrandRef&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.slug, slug) || other.slug == slug));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,slug);

@override
String toString() {
  return 'BrandRef(id: $id, name: $name, slug: $slug)';
}


}

/// @nodoc
abstract mixin class _$BrandRefCopyWith<$Res> implements $BrandRefCopyWith<$Res> {
  factory _$BrandRefCopyWith(_BrandRef value, $Res Function(_BrandRef) _then) = __$BrandRefCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String slug
});




}
/// @nodoc
class __$BrandRefCopyWithImpl<$Res>
    implements _$BrandRefCopyWith<$Res> {
  __$BrandRefCopyWithImpl(this._self, this._then);

  final _BrandRef _self;
  final $Res Function(_BrandRef) _then;

/// Create a copy of BrandRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? slug = null,}) {
  return _then(_BrandRef(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ProductSummary {

 String get id; String get slug; String get category; BrandRef get brand; String get name; String get model; String? get variant; String? get imageUrl; List<String> get keySpecs; bool get demo;
/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductSummaryCopyWith<ProductSummary> get copyWith => _$ProductSummaryCopyWithImpl<ProductSummary>(this as ProductSummary, _$identity);

  /// Serializes this ProductSummary to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.category, category) || other.category == category)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.name, name) || other.name == name)&&(identical(other.model, model) || other.model == model)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&const DeepCollectionEquality().equals(other.keySpecs, keySpecs)&&(identical(other.demo, demo) || other.demo == demo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,category,brand,name,model,variant,imageUrl,const DeepCollectionEquality().hash(keySpecs),demo);

@override
String toString() {
  return 'ProductSummary(id: $id, slug: $slug, category: $category, brand: $brand, name: $name, model: $model, variant: $variant, imageUrl: $imageUrl, keySpecs: $keySpecs, demo: $demo)';
}


}

/// @nodoc
abstract mixin class $ProductSummaryCopyWith<$Res>  {
  factory $ProductSummaryCopyWith(ProductSummary value, $Res Function(ProductSummary) _then) = _$ProductSummaryCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String category, BrandRef brand, String name, String model, String? variant, String? imageUrl, List<String> keySpecs, bool demo
});


$BrandRefCopyWith<$Res> get brand;

}
/// @nodoc
class _$ProductSummaryCopyWithImpl<$Res>
    implements $ProductSummaryCopyWith<$Res> {
  _$ProductSummaryCopyWithImpl(this._self, this._then);

  final ProductSummary _self;
  final $Res Function(ProductSummary) _then;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? category = null,Object? brand = null,Object? name = null,Object? model = null,Object? variant = freezed,Object? imageUrl = freezed,Object? keySpecs = null,Object? demo = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as BrandRef,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,variant: freezed == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,keySpecs: null == keySpecs ? _self.keySpecs : keySpecs // ignore: cast_nullable_to_non_nullable
as List<String>,demo: null == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandRefCopyWith<$Res> get brand {
  
  return $BrandRefCopyWith<$Res>(_self.brand, (value) {
    return _then(_self.copyWith(brand: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductSummary].
extension ProductSummaryPatterns on ProductSummary {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductSummary value)  $default,){
final _that = this;
switch (_that) {
case _ProductSummary():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String category,  BrandRef brand,  String name,  String model,  String? variant,  String? imageUrl,  List<String> keySpecs,  bool demo)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that.id,_that.slug,_that.category,_that.brand,_that.name,_that.model,_that.variant,_that.imageUrl,_that.keySpecs,_that.demo);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String category,  BrandRef brand,  String name,  String model,  String? variant,  String? imageUrl,  List<String> keySpecs,  bool demo)  $default,) {final _that = this;
switch (_that) {
case _ProductSummary():
return $default(_that.id,_that.slug,_that.category,_that.brand,_that.name,_that.model,_that.variant,_that.imageUrl,_that.keySpecs,_that.demo);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String category,  BrandRef brand,  String name,  String model,  String? variant,  String? imageUrl,  List<String> keySpecs,  bool demo)?  $default,) {final _that = this;
switch (_that) {
case _ProductSummary() when $default != null:
return $default(_that.id,_that.slug,_that.category,_that.brand,_that.name,_that.model,_that.variant,_that.imageUrl,_that.keySpecs,_that.demo);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductSummary implements ProductSummary {
  const _ProductSummary({required this.id, required this.slug, required this.category, required this.brand, required this.name, required this.model, this.variant, this.imageUrl, final  List<String> keySpecs = const <String>[], required this.demo}): _keySpecs = keySpecs;
  factory _ProductSummary.fromJson(Map<String, dynamic> json) => _$ProductSummaryFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String category;
@override final  BrandRef brand;
@override final  String name;
@override final  String model;
@override final  String? variant;
@override final  String? imageUrl;
 final  List<String> _keySpecs;
@override@JsonKey() List<String> get keySpecs {
  if (_keySpecs is EqualUnmodifiableListView) return _keySpecs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_keySpecs);
}

@override final  bool demo;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductSummaryCopyWith<_ProductSummary> get copyWith => __$ProductSummaryCopyWithImpl<_ProductSummary>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductSummaryToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.category, category) || other.category == category)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.name, name) || other.name == name)&&(identical(other.model, model) || other.model == model)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&const DeepCollectionEquality().equals(other._keySpecs, _keySpecs)&&(identical(other.demo, demo) || other.demo == demo));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,category,brand,name,model,variant,imageUrl,const DeepCollectionEquality().hash(_keySpecs),demo);

@override
String toString() {
  return 'ProductSummary(id: $id, slug: $slug, category: $category, brand: $brand, name: $name, model: $model, variant: $variant, imageUrl: $imageUrl, keySpecs: $keySpecs, demo: $demo)';
}


}

/// @nodoc
abstract mixin class _$ProductSummaryCopyWith<$Res> implements $ProductSummaryCopyWith<$Res> {
  factory _$ProductSummaryCopyWith(_ProductSummary value, $Res Function(_ProductSummary) _then) = __$ProductSummaryCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String category, BrandRef brand, String name, String model, String? variant, String? imageUrl, List<String> keySpecs, bool demo
});


@override $BrandRefCopyWith<$Res> get brand;

}
/// @nodoc
class __$ProductSummaryCopyWithImpl<$Res>
    implements _$ProductSummaryCopyWith<$Res> {
  __$ProductSummaryCopyWithImpl(this._self, this._then);

  final _ProductSummary _self;
  final $Res Function(_ProductSummary) _then;

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? category = null,Object? brand = null,Object? name = null,Object? model = null,Object? variant = freezed,Object? imageUrl = freezed,Object? keySpecs = null,Object? demo = null,}) {
  return _then(_ProductSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as BrandRef,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,variant: freezed == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,keySpecs: null == keySpecs ? _self._keySpecs : keySpecs // ignore: cast_nullable_to_non_nullable
as List<String>,demo: null == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of ProductSummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandRefCopyWith<$Res> get brand {
  
  return $BrandRefCopyWith<$Res>(_self.brand, (value) {
    return _then(_self.copyWith(brand: value));
  });
}
}


/// @nodoc
mixin _$ProductPage {

 List<ProductSummary> get items; int get page; int get size; int get totalElements; int get totalPages;
/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductPageCopyWith<ProductPage> get copyWith => _$ProductPageCopyWithImpl<ProductPage>(this as ProductPage, _$identity);

  /// Serializes this ProductPage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductPage&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),page,size,totalElements,totalPages);

@override
String toString() {
  return 'ProductPage(items: $items, page: $page, size: $size, totalElements: $totalElements, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class $ProductPageCopyWith<$Res>  {
  factory $ProductPageCopyWith(ProductPage value, $Res Function(ProductPage) _then) = _$ProductPageCopyWithImpl;
@useResult
$Res call({
 List<ProductSummary> items, int page, int size, int totalElements, int totalPages
});




}
/// @nodoc
class _$ProductPageCopyWithImpl<$Res>
    implements $ProductPageCopyWith<$Res> {
  _$ProductPageCopyWithImpl(this._self, this._then);

  final ProductPage _self;
  final $Res Function(ProductPage) _then;

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? page = null,Object? size = null,Object? totalElements = null,Object? totalPages = null,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ProductSummary>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductPage].
extension ProductPagePatterns on ProductPage {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductPage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductPage value)  $default,){
final _that = this;
switch (_that) {
case _ProductPage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductPage value)?  $default,){
final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ProductSummary> items,  int page,  int size,  int totalElements,  int totalPages)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that.items,_that.page,_that.size,_that.totalElements,_that.totalPages);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ProductSummary> items,  int page,  int size,  int totalElements,  int totalPages)  $default,) {final _that = this;
switch (_that) {
case _ProductPage():
return $default(_that.items,_that.page,_that.size,_that.totalElements,_that.totalPages);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ProductSummary> items,  int page,  int size,  int totalElements,  int totalPages)?  $default,) {final _that = this;
switch (_that) {
case _ProductPage() when $default != null:
return $default(_that.items,_that.page,_that.size,_that.totalElements,_that.totalPages);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductPage extends ProductPage {
  const _ProductPage({required final  List<ProductSummary> items, required this.page, required this.size, required this.totalElements, required this.totalPages}): _items = items,super._();
  factory _ProductPage.fromJson(Map<String, dynamic> json) => _$ProductPageFromJson(json);

 final  List<ProductSummary> _items;
@override List<ProductSummary> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int page;
@override final  int size;
@override final  int totalElements;
@override final  int totalPages;

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductPageCopyWith<_ProductPage> get copyWith => __$ProductPageCopyWithImpl<_ProductPage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductPageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductPage&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.page, page) || other.page == page)&&(identical(other.size, size) || other.size == size)&&(identical(other.totalElements, totalElements) || other.totalElements == totalElements)&&(identical(other.totalPages, totalPages) || other.totalPages == totalPages));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),page,size,totalElements,totalPages);

@override
String toString() {
  return 'ProductPage(items: $items, page: $page, size: $size, totalElements: $totalElements, totalPages: $totalPages)';
}


}

/// @nodoc
abstract mixin class _$ProductPageCopyWith<$Res> implements $ProductPageCopyWith<$Res> {
  factory _$ProductPageCopyWith(_ProductPage value, $Res Function(_ProductPage) _then) = __$ProductPageCopyWithImpl;
@override @useResult
$Res call({
 List<ProductSummary> items, int page, int size, int totalElements, int totalPages
});




}
/// @nodoc
class __$ProductPageCopyWithImpl<$Res>
    implements _$ProductPageCopyWith<$Res> {
  __$ProductPageCopyWithImpl(this._self, this._then);

  final _ProductPage _self;
  final $Res Function(_ProductPage) _then;

/// Create a copy of ProductPage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? page = null,Object? size = null,Object? totalElements = null,Object? totalPages = null,}) {
  return _then(_ProductPage(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ProductSummary>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,totalElements: null == totalElements ? _self.totalElements : totalElements // ignore: cast_nullable_to_non_nullable
as int,totalPages: null == totalPages ? _self.totalPages : totalPages // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ProductDetail {

 String get id; String get slug; String get category; String get categoryName; BrandRef get brand; String get name; String get model; String? get variant; String? get imageUrl; String get status; bool get demo; List<ProductIdentifier> get identifiers; List<SpecGroup> get specGroups; List<String> get missingCriticalSpecs; Map<String, dynamic> get extraSpecs; Provenance get provenance; DateTime? get updatedAt;
/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductDetailCopyWith<ProductDetail> get copyWith => _$ProductDetailCopyWithImpl<ProductDetail>(this as ProductDetail, _$identity);

  /// Serializes this ProductDetail to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.name, name) || other.name == name)&&(identical(other.model, model) || other.model == model)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.demo, demo) || other.demo == demo)&&const DeepCollectionEquality().equals(other.identifiers, identifiers)&&const DeepCollectionEquality().equals(other.specGroups, specGroups)&&const DeepCollectionEquality().equals(other.missingCriticalSpecs, missingCriticalSpecs)&&const DeepCollectionEquality().equals(other.extraSpecs, extraSpecs)&&(identical(other.provenance, provenance) || other.provenance == provenance)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,category,categoryName,brand,name,model,variant,imageUrl,status,demo,const DeepCollectionEquality().hash(identifiers),const DeepCollectionEquality().hash(specGroups),const DeepCollectionEquality().hash(missingCriticalSpecs),const DeepCollectionEquality().hash(extraSpecs),provenance,updatedAt);

@override
String toString() {
  return 'ProductDetail(id: $id, slug: $slug, category: $category, categoryName: $categoryName, brand: $brand, name: $name, model: $model, variant: $variant, imageUrl: $imageUrl, status: $status, demo: $demo, identifiers: $identifiers, specGroups: $specGroups, missingCriticalSpecs: $missingCriticalSpecs, extraSpecs: $extraSpecs, provenance: $provenance, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $ProductDetailCopyWith<$Res>  {
  factory $ProductDetailCopyWith(ProductDetail value, $Res Function(ProductDetail) _then) = _$ProductDetailCopyWithImpl;
@useResult
$Res call({
 String id, String slug, String category, String categoryName, BrandRef brand, String name, String model, String? variant, String? imageUrl, String status, bool demo, List<ProductIdentifier> identifiers, List<SpecGroup> specGroups, List<String> missingCriticalSpecs, Map<String, dynamic> extraSpecs, Provenance provenance, DateTime? updatedAt
});


$BrandRefCopyWith<$Res> get brand;$ProvenanceCopyWith<$Res> get provenance;

}
/// @nodoc
class _$ProductDetailCopyWithImpl<$Res>
    implements $ProductDetailCopyWith<$Res> {
  _$ProductDetailCopyWithImpl(this._self, this._then);

  final ProductDetail _self;
  final $Res Function(ProductDetail) _then;

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? slug = null,Object? category = null,Object? categoryName = null,Object? brand = null,Object? name = null,Object? model = null,Object? variant = freezed,Object? imageUrl = freezed,Object? status = null,Object? demo = null,Object? identifiers = null,Object? specGroups = null,Object? missingCriticalSpecs = null,Object? extraSpecs = null,Object? provenance = null,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as BrandRef,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,variant: freezed == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,demo: null == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as bool,identifiers: null == identifiers ? _self.identifiers : identifiers // ignore: cast_nullable_to_non_nullable
as List<ProductIdentifier>,specGroups: null == specGroups ? _self.specGroups : specGroups // ignore: cast_nullable_to_non_nullable
as List<SpecGroup>,missingCriticalSpecs: null == missingCriticalSpecs ? _self.missingCriticalSpecs : missingCriticalSpecs // ignore: cast_nullable_to_non_nullable
as List<String>,extraSpecs: null == extraSpecs ? _self.extraSpecs : extraSpecs // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,provenance: null == provenance ? _self.provenance : provenance // ignore: cast_nullable_to_non_nullable
as Provenance,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandRefCopyWith<$Res> get brand {
  
  return $BrandRefCopyWith<$Res>(_self.brand, (value) {
    return _then(_self.copyWith(brand: value));
  });
}/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProvenanceCopyWith<$Res> get provenance {
  
  return $ProvenanceCopyWith<$Res>(_self.provenance, (value) {
    return _then(_self.copyWith(provenance: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductDetail].
extension ProductDetailPatterns on ProductDetail {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductDetail value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductDetail value)  $default,){
final _that = this;
switch (_that) {
case _ProductDetail():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductDetail value)?  $default,){
final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String slug,  String category,  String categoryName,  BrandRef brand,  String name,  String model,  String? variant,  String? imageUrl,  String status,  bool demo,  List<ProductIdentifier> identifiers,  List<SpecGroup> specGroups,  List<String> missingCriticalSpecs,  Map<String, dynamic> extraSpecs,  Provenance provenance,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
return $default(_that.id,_that.slug,_that.category,_that.categoryName,_that.brand,_that.name,_that.model,_that.variant,_that.imageUrl,_that.status,_that.demo,_that.identifiers,_that.specGroups,_that.missingCriticalSpecs,_that.extraSpecs,_that.provenance,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String slug,  String category,  String categoryName,  BrandRef brand,  String name,  String model,  String? variant,  String? imageUrl,  String status,  bool demo,  List<ProductIdentifier> identifiers,  List<SpecGroup> specGroups,  List<String> missingCriticalSpecs,  Map<String, dynamic> extraSpecs,  Provenance provenance,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ProductDetail():
return $default(_that.id,_that.slug,_that.category,_that.categoryName,_that.brand,_that.name,_that.model,_that.variant,_that.imageUrl,_that.status,_that.demo,_that.identifiers,_that.specGroups,_that.missingCriticalSpecs,_that.extraSpecs,_that.provenance,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String slug,  String category,  String categoryName,  BrandRef brand,  String name,  String model,  String? variant,  String? imageUrl,  String status,  bool demo,  List<ProductIdentifier> identifiers,  List<SpecGroup> specGroups,  List<String> missingCriticalSpecs,  Map<String, dynamic> extraSpecs,  Provenance provenance,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ProductDetail() when $default != null:
return $default(_that.id,_that.slug,_that.category,_that.categoryName,_that.brand,_that.name,_that.model,_that.variant,_that.imageUrl,_that.status,_that.demo,_that.identifiers,_that.specGroups,_that.missingCriticalSpecs,_that.extraSpecs,_that.provenance,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductDetail implements ProductDetail {
  const _ProductDetail({required this.id, required this.slug, required this.category, required this.categoryName, required this.brand, required this.name, required this.model, this.variant, this.imageUrl, required this.status, required this.demo, final  List<ProductIdentifier> identifiers = const <ProductIdentifier>[], final  List<SpecGroup> specGroups = const <SpecGroup>[], final  List<String> missingCriticalSpecs = const <String>[], final  Map<String, dynamic> extraSpecs = const <String, dynamic>{}, required this.provenance, this.updatedAt}): _identifiers = identifiers,_specGroups = specGroups,_missingCriticalSpecs = missingCriticalSpecs,_extraSpecs = extraSpecs;
  factory _ProductDetail.fromJson(Map<String, dynamic> json) => _$ProductDetailFromJson(json);

@override final  String id;
@override final  String slug;
@override final  String category;
@override final  String categoryName;
@override final  BrandRef brand;
@override final  String name;
@override final  String model;
@override final  String? variant;
@override final  String? imageUrl;
@override final  String status;
@override final  bool demo;
 final  List<ProductIdentifier> _identifiers;
@override@JsonKey() List<ProductIdentifier> get identifiers {
  if (_identifiers is EqualUnmodifiableListView) return _identifiers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_identifiers);
}

 final  List<SpecGroup> _specGroups;
@override@JsonKey() List<SpecGroup> get specGroups {
  if (_specGroups is EqualUnmodifiableListView) return _specGroups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specGroups);
}

 final  List<String> _missingCriticalSpecs;
@override@JsonKey() List<String> get missingCriticalSpecs {
  if (_missingCriticalSpecs is EqualUnmodifiableListView) return _missingCriticalSpecs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_missingCriticalSpecs);
}

 final  Map<String, dynamic> _extraSpecs;
@override@JsonKey() Map<String, dynamic> get extraSpecs {
  if (_extraSpecs is EqualUnmodifiableMapView) return _extraSpecs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_extraSpecs);
}

@override final  Provenance provenance;
@override final  DateTime? updatedAt;

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductDetailCopyWith<_ProductDetail> get copyWith => __$ProductDetailCopyWithImpl<_ProductDetail>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductDetailToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductDetail&&(identical(other.id, id) || other.id == id)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.category, category) || other.category == category)&&(identical(other.categoryName, categoryName) || other.categoryName == categoryName)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.name, name) || other.name == name)&&(identical(other.model, model) || other.model == model)&&(identical(other.variant, variant) || other.variant == variant)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.status, status) || other.status == status)&&(identical(other.demo, demo) || other.demo == demo)&&const DeepCollectionEquality().equals(other._identifiers, _identifiers)&&const DeepCollectionEquality().equals(other._specGroups, _specGroups)&&const DeepCollectionEquality().equals(other._missingCriticalSpecs, _missingCriticalSpecs)&&const DeepCollectionEquality().equals(other._extraSpecs, _extraSpecs)&&(identical(other.provenance, provenance) || other.provenance == provenance)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,slug,category,categoryName,brand,name,model,variant,imageUrl,status,demo,const DeepCollectionEquality().hash(_identifiers),const DeepCollectionEquality().hash(_specGroups),const DeepCollectionEquality().hash(_missingCriticalSpecs),const DeepCollectionEquality().hash(_extraSpecs),provenance,updatedAt);

@override
String toString() {
  return 'ProductDetail(id: $id, slug: $slug, category: $category, categoryName: $categoryName, brand: $brand, name: $name, model: $model, variant: $variant, imageUrl: $imageUrl, status: $status, demo: $demo, identifiers: $identifiers, specGroups: $specGroups, missingCriticalSpecs: $missingCriticalSpecs, extraSpecs: $extraSpecs, provenance: $provenance, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ProductDetailCopyWith<$Res> implements $ProductDetailCopyWith<$Res> {
  factory _$ProductDetailCopyWith(_ProductDetail value, $Res Function(_ProductDetail) _then) = __$ProductDetailCopyWithImpl;
@override @useResult
$Res call({
 String id, String slug, String category, String categoryName, BrandRef brand, String name, String model, String? variant, String? imageUrl, String status, bool demo, List<ProductIdentifier> identifiers, List<SpecGroup> specGroups, List<String> missingCriticalSpecs, Map<String, dynamic> extraSpecs, Provenance provenance, DateTime? updatedAt
});


@override $BrandRefCopyWith<$Res> get brand;@override $ProvenanceCopyWith<$Res> get provenance;

}
/// @nodoc
class __$ProductDetailCopyWithImpl<$Res>
    implements _$ProductDetailCopyWith<$Res> {
  __$ProductDetailCopyWithImpl(this._self, this._then);

  final _ProductDetail _self;
  final $Res Function(_ProductDetail) _then;

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? slug = null,Object? category = null,Object? categoryName = null,Object? brand = null,Object? name = null,Object? model = null,Object? variant = freezed,Object? imageUrl = freezed,Object? status = null,Object? demo = null,Object? identifiers = null,Object? specGroups = null,Object? missingCriticalSpecs = null,Object? extraSpecs = null,Object? provenance = null,Object? updatedAt = freezed,}) {
  return _then(_ProductDetail(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,categoryName: null == categoryName ? _self.categoryName : categoryName // ignore: cast_nullable_to_non_nullable
as String,brand: null == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as BrandRef,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,variant: freezed == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,demo: null == demo ? _self.demo : demo // ignore: cast_nullable_to_non_nullable
as bool,identifiers: null == identifiers ? _self._identifiers : identifiers // ignore: cast_nullable_to_non_nullable
as List<ProductIdentifier>,specGroups: null == specGroups ? _self._specGroups : specGroups // ignore: cast_nullable_to_non_nullable
as List<SpecGroup>,missingCriticalSpecs: null == missingCriticalSpecs ? _self._missingCriticalSpecs : missingCriticalSpecs // ignore: cast_nullable_to_non_nullable
as List<String>,extraSpecs: null == extraSpecs ? _self._extraSpecs : extraSpecs // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,provenance: null == provenance ? _self.provenance : provenance // ignore: cast_nullable_to_non_nullable
as Provenance,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BrandRefCopyWith<$Res> get brand {
  
  return $BrandRefCopyWith<$Res>(_self.brand, (value) {
    return _then(_self.copyWith(brand: value));
  });
}/// Create a copy of ProductDetail
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProvenanceCopyWith<$Res> get provenance {
  
  return $ProvenanceCopyWith<$Res>(_self.provenance, (value) {
    return _then(_self.copyWith(provenance: value));
  });
}
}


/// @nodoc
mixin _$ProductIdentifier {

 String get type; String get value;
/// Create a copy of ProductIdentifier
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductIdentifierCopyWith<ProductIdentifier> get copyWith => _$ProductIdentifierCopyWithImpl<ProductIdentifier>(this as ProductIdentifier, _$identity);

  /// Serializes this ProductIdentifier to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductIdentifier&&(identical(other.type, type) || other.type == type)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,value);

@override
String toString() {
  return 'ProductIdentifier(type: $type, value: $value)';
}


}

/// @nodoc
abstract mixin class $ProductIdentifierCopyWith<$Res>  {
  factory $ProductIdentifierCopyWith(ProductIdentifier value, $Res Function(ProductIdentifier) _then) = _$ProductIdentifierCopyWithImpl;
@useResult
$Res call({
 String type, String value
});




}
/// @nodoc
class _$ProductIdentifierCopyWithImpl<$Res>
    implements $ProductIdentifierCopyWith<$Res> {
  _$ProductIdentifierCopyWithImpl(this._self, this._then);

  final ProductIdentifier _self;
  final $Res Function(ProductIdentifier) _then;

/// Create a copy of ProductIdentifier
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? value = null,}) {
  return _then(_self.copyWith(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProductIdentifier].
extension ProductIdentifierPatterns on ProductIdentifier {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductIdentifier value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductIdentifier() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductIdentifier value)  $default,){
final _that = this;
switch (_that) {
case _ProductIdentifier():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductIdentifier value)?  $default,){
final _that = this;
switch (_that) {
case _ProductIdentifier() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String type,  String value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductIdentifier() when $default != null:
return $default(_that.type,_that.value);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String type,  String value)  $default,) {final _that = this;
switch (_that) {
case _ProductIdentifier():
return $default(_that.type,_that.value);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String type,  String value)?  $default,) {final _that = this;
switch (_that) {
case _ProductIdentifier() when $default != null:
return $default(_that.type,_that.value);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProductIdentifier implements ProductIdentifier {
  const _ProductIdentifier({required this.type, required this.value});
  factory _ProductIdentifier.fromJson(Map<String, dynamic> json) => _$ProductIdentifierFromJson(json);

@override final  String type;
@override final  String value;

/// Create a copy of ProductIdentifier
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductIdentifierCopyWith<_ProductIdentifier> get copyWith => __$ProductIdentifierCopyWithImpl<_ProductIdentifier>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProductIdentifierToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductIdentifier&&(identical(other.type, type) || other.type == type)&&(identical(other.value, value) || other.value == value));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,type,value);

@override
String toString() {
  return 'ProductIdentifier(type: $type, value: $value)';
}


}

/// @nodoc
abstract mixin class _$ProductIdentifierCopyWith<$Res> implements $ProductIdentifierCopyWith<$Res> {
  factory _$ProductIdentifierCopyWith(_ProductIdentifier value, $Res Function(_ProductIdentifier) _then) = __$ProductIdentifierCopyWithImpl;
@override @useResult
$Res call({
 String type, String value
});




}
/// @nodoc
class __$ProductIdentifierCopyWithImpl<$Res>
    implements _$ProductIdentifierCopyWith<$Res> {
  __$ProductIdentifierCopyWithImpl(this._self, this._then);

  final _ProductIdentifier _self;
  final $Res Function(_ProductIdentifier) _then;

/// Create a copy of ProductIdentifier
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? value = null,}) {
  return _then(_ProductIdentifier(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$SpecGroup {

 String get title; List<SpecItem> get items;
/// Create a copy of SpecGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpecGroupCopyWith<SpecGroup> get copyWith => _$SpecGroupCopyWithImpl<SpecGroup>(this as SpecGroup, _$identity);

  /// Serializes this SpecGroup to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpecGroup&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'SpecGroup(title: $title, items: $items)';
}


}

/// @nodoc
abstract mixin class $SpecGroupCopyWith<$Res>  {
  factory $SpecGroupCopyWith(SpecGroup value, $Res Function(SpecGroup) _then) = _$SpecGroupCopyWithImpl;
@useResult
$Res call({
 String title, List<SpecItem> items
});




}
/// @nodoc
class _$SpecGroupCopyWithImpl<$Res>
    implements $SpecGroupCopyWith<$Res> {
  _$SpecGroupCopyWithImpl(this._self, this._then);

  final SpecGroup _self;
  final $Res Function(SpecGroup) _then;

/// Create a copy of SpecGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? items = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SpecItem>,
  ));
}

}


/// Adds pattern-matching-related methods to [SpecGroup].
extension SpecGroupPatterns on SpecGroup {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpecGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpecGroup() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpecGroup value)  $default,){
final _that = this;
switch (_that) {
case _SpecGroup():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpecGroup value)?  $default,){
final _that = this;
switch (_that) {
case _SpecGroup() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  List<SpecItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpecGroup() when $default != null:
return $default(_that.title,_that.items);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  List<SpecItem> items)  $default,) {final _that = this;
switch (_that) {
case _SpecGroup():
return $default(_that.title,_that.items);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  List<SpecItem> items)?  $default,) {final _that = this;
switch (_that) {
case _SpecGroup() when $default != null:
return $default(_that.title,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpecGroup implements SpecGroup {
  const _SpecGroup({required this.title, final  List<SpecItem> items = const <SpecItem>[]}): _items = items;
  factory _SpecGroup.fromJson(Map<String, dynamic> json) => _$SpecGroupFromJson(json);

@override final  String title;
 final  List<SpecItem> _items;
@override@JsonKey() List<SpecItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of SpecGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpecGroupCopyWith<_SpecGroup> get copyWith => __$SpecGroupCopyWithImpl<_SpecGroup>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpecGroupToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpecGroup&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'SpecGroup(title: $title, items: $items)';
}


}

/// @nodoc
abstract mixin class _$SpecGroupCopyWith<$Res> implements $SpecGroupCopyWith<$Res> {
  factory _$SpecGroupCopyWith(_SpecGroup value, $Res Function(_SpecGroup) _then) = __$SpecGroupCopyWithImpl;
@override @useResult
$Res call({
 String title, List<SpecItem> items
});




}
/// @nodoc
class __$SpecGroupCopyWithImpl<$Res>
    implements _$SpecGroupCopyWith<$Res> {
  __$SpecGroupCopyWithImpl(this._self, this._then);

  final _SpecGroup _self;
  final $Res Function(_SpecGroup) _then;

/// Create a copy of SpecGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? items = null,}) {
  return _then(_SpecGroup(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SpecItem>,
  ));
}


}


/// @nodoc
mixin _$SpecItem {

 String get key; String get label; String get value; bool get known; bool get critical;
/// Create a copy of SpecItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpecItemCopyWith<SpecItem> get copyWith => _$SpecItemCopyWithImpl<SpecItem>(this as SpecItem, _$identity);

  /// Serializes this SpecItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpecItem&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.known, known) || other.known == known)&&(identical(other.critical, critical) || other.critical == critical));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,label,value,known,critical);

@override
String toString() {
  return 'SpecItem(key: $key, label: $label, value: $value, known: $known, critical: $critical)';
}


}

/// @nodoc
abstract mixin class $SpecItemCopyWith<$Res>  {
  factory $SpecItemCopyWith(SpecItem value, $Res Function(SpecItem) _then) = _$SpecItemCopyWithImpl;
@useResult
$Res call({
 String key, String label, String value, bool known, bool critical
});




}
/// @nodoc
class _$SpecItemCopyWithImpl<$Res>
    implements $SpecItemCopyWith<$Res> {
  _$SpecItemCopyWithImpl(this._self, this._then);

  final SpecItem _self;
  final $Res Function(SpecItem) _then;

/// Create a copy of SpecItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? label = null,Object? value = null,Object? known = null,Object? critical = null,}) {
  return _then(_self.copyWith(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,known: null == known ? _self.known : known // ignore: cast_nullable_to_non_nullable
as bool,critical: null == critical ? _self.critical : critical // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [SpecItem].
extension SpecItemPatterns on SpecItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpecItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpecItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpecItem value)  $default,){
final _that = this;
switch (_that) {
case _SpecItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpecItem value)?  $default,){
final _that = this;
switch (_that) {
case _SpecItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  String label,  String value,  bool known,  bool critical)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpecItem() when $default != null:
return $default(_that.key,_that.label,_that.value,_that.known,_that.critical);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  String label,  String value,  bool known,  bool critical)  $default,) {final _that = this;
switch (_that) {
case _SpecItem():
return $default(_that.key,_that.label,_that.value,_that.known,_that.critical);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  String label,  String value,  bool known,  bool critical)?  $default,) {final _that = this;
switch (_that) {
case _SpecItem() when $default != null:
return $default(_that.key,_that.label,_that.value,_that.known,_that.critical);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SpecItem implements SpecItem {
  const _SpecItem({required this.key, required this.label, required this.value, required this.known, required this.critical});
  factory _SpecItem.fromJson(Map<String, dynamic> json) => _$SpecItemFromJson(json);

@override final  String key;
@override final  String label;
@override final  String value;
@override final  bool known;
@override final  bool critical;

/// Create a copy of SpecItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpecItemCopyWith<_SpecItem> get copyWith => __$SpecItemCopyWithImpl<_SpecItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SpecItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpecItem&&(identical(other.key, key) || other.key == key)&&(identical(other.label, label) || other.label == label)&&(identical(other.value, value) || other.value == value)&&(identical(other.known, known) || other.known == known)&&(identical(other.critical, critical) || other.critical == critical));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,key,label,value,known,critical);

@override
String toString() {
  return 'SpecItem(key: $key, label: $label, value: $value, known: $known, critical: $critical)';
}


}

/// @nodoc
abstract mixin class _$SpecItemCopyWith<$Res> implements $SpecItemCopyWith<$Res> {
  factory _$SpecItemCopyWith(_SpecItem value, $Res Function(_SpecItem) _then) = __$SpecItemCopyWithImpl;
@override @useResult
$Res call({
 String key, String label, String value, bool known, bool critical
});




}
/// @nodoc
class __$SpecItemCopyWithImpl<$Res>
    implements _$SpecItemCopyWith<$Res> {
  __$SpecItemCopyWithImpl(this._self, this._then);

  final _SpecItem _self;
  final $Res Function(_SpecItem) _then;

/// Create a copy of SpecItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? label = null,Object? value = null,Object? known = null,Object? critical = null,}) {
  return _then(_SpecItem(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as String,known: null == known ? _self.known : known // ignore: cast_nullable_to_non_nullable
as bool,critical: null == critical ? _self.critical : critical // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$Provenance {

 String get dataSource; String? get specSource; DateTime? get verifiedAt; String? get verifiedBy; bool get verified;
/// Create a copy of Provenance
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProvenanceCopyWith<Provenance> get copyWith => _$ProvenanceCopyWithImpl<Provenance>(this as Provenance, _$identity);

  /// Serializes this Provenance to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Provenance&&(identical(other.dataSource, dataSource) || other.dataSource == dataSource)&&(identical(other.specSource, specSource) || other.specSource == specSource)&&(identical(other.verifiedAt, verifiedAt) || other.verifiedAt == verifiedAt)&&(identical(other.verifiedBy, verifiedBy) || other.verifiedBy == verifiedBy)&&(identical(other.verified, verified) || other.verified == verified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dataSource,specSource,verifiedAt,verifiedBy,verified);

@override
String toString() {
  return 'Provenance(dataSource: $dataSource, specSource: $specSource, verifiedAt: $verifiedAt, verifiedBy: $verifiedBy, verified: $verified)';
}


}

/// @nodoc
abstract mixin class $ProvenanceCopyWith<$Res>  {
  factory $ProvenanceCopyWith(Provenance value, $Res Function(Provenance) _then) = _$ProvenanceCopyWithImpl;
@useResult
$Res call({
 String dataSource, String? specSource, DateTime? verifiedAt, String? verifiedBy, bool verified
});




}
/// @nodoc
class _$ProvenanceCopyWithImpl<$Res>
    implements $ProvenanceCopyWith<$Res> {
  _$ProvenanceCopyWithImpl(this._self, this._then);

  final Provenance _self;
  final $Res Function(Provenance) _then;

/// Create a copy of Provenance
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dataSource = null,Object? specSource = freezed,Object? verifiedAt = freezed,Object? verifiedBy = freezed,Object? verified = null,}) {
  return _then(_self.copyWith(
dataSource: null == dataSource ? _self.dataSource : dataSource // ignore: cast_nullable_to_non_nullable
as String,specSource: freezed == specSource ? _self.specSource : specSource // ignore: cast_nullable_to_non_nullable
as String?,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,verifiedBy: freezed == verifiedBy ? _self.verifiedBy : verifiedBy // ignore: cast_nullable_to_non_nullable
as String?,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Provenance].
extension ProvenancePatterns on Provenance {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Provenance value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Provenance() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Provenance value)  $default,){
final _that = this;
switch (_that) {
case _Provenance():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Provenance value)?  $default,){
final _that = this;
switch (_that) {
case _Provenance() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String dataSource,  String? specSource,  DateTime? verifiedAt,  String? verifiedBy,  bool verified)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Provenance() when $default != null:
return $default(_that.dataSource,_that.specSource,_that.verifiedAt,_that.verifiedBy,_that.verified);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String dataSource,  String? specSource,  DateTime? verifiedAt,  String? verifiedBy,  bool verified)  $default,) {final _that = this;
switch (_that) {
case _Provenance():
return $default(_that.dataSource,_that.specSource,_that.verifiedAt,_that.verifiedBy,_that.verified);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String dataSource,  String? specSource,  DateTime? verifiedAt,  String? verifiedBy,  bool verified)?  $default,) {final _that = this;
switch (_that) {
case _Provenance() when $default != null:
return $default(_that.dataSource,_that.specSource,_that.verifiedAt,_that.verifiedBy,_that.verified);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Provenance implements Provenance {
  const _Provenance({required this.dataSource, this.specSource, this.verifiedAt, this.verifiedBy, required this.verified});
  factory _Provenance.fromJson(Map<String, dynamic> json) => _$ProvenanceFromJson(json);

@override final  String dataSource;
@override final  String? specSource;
@override final  DateTime? verifiedAt;
@override final  String? verifiedBy;
@override final  bool verified;

/// Create a copy of Provenance
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProvenanceCopyWith<_Provenance> get copyWith => __$ProvenanceCopyWithImpl<_Provenance>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProvenanceToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Provenance&&(identical(other.dataSource, dataSource) || other.dataSource == dataSource)&&(identical(other.specSource, specSource) || other.specSource == specSource)&&(identical(other.verifiedAt, verifiedAt) || other.verifiedAt == verifiedAt)&&(identical(other.verifiedBy, verifiedBy) || other.verifiedBy == verifiedBy)&&(identical(other.verified, verified) || other.verified == verified));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,dataSource,specSource,verifiedAt,verifiedBy,verified);

@override
String toString() {
  return 'Provenance(dataSource: $dataSource, specSource: $specSource, verifiedAt: $verifiedAt, verifiedBy: $verifiedBy, verified: $verified)';
}


}

/// @nodoc
abstract mixin class _$ProvenanceCopyWith<$Res> implements $ProvenanceCopyWith<$Res> {
  factory _$ProvenanceCopyWith(_Provenance value, $Res Function(_Provenance) _then) = __$ProvenanceCopyWithImpl;
@override @useResult
$Res call({
 String dataSource, String? specSource, DateTime? verifiedAt, String? verifiedBy, bool verified
});




}
/// @nodoc
class __$ProvenanceCopyWithImpl<$Res>
    implements _$ProvenanceCopyWith<$Res> {
  __$ProvenanceCopyWithImpl(this._self, this._then);

  final _Provenance _self;
  final $Res Function(_Provenance) _then;

/// Create a copy of Provenance
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dataSource = null,Object? specSource = freezed,Object? verifiedAt = freezed,Object? verifiedBy = freezed,Object? verified = null,}) {
  return _then(_Provenance(
dataSource: null == dataSource ? _self.dataSource : dataSource // ignore: cast_nullable_to_non_nullable
as String,specSource: freezed == specSource ? _self.specSource : specSource // ignore: cast_nullable_to_non_nullable
as String?,verifiedAt: freezed == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,verifiedBy: freezed == verifiedBy ? _self.verifiedBy : verifiedBy // ignore: cast_nullable_to_non_nullable
as String?,verified: null == verified ? _self.verified : verified // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
