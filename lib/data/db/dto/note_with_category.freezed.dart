// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note_with_category.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NoteWithCategory {

 NoteTableData? get note; Category? get category;
/// Create a copy of NoteWithCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteWithCategoryCopyWith<NoteWithCategory> get copyWith => _$NoteWithCategoryCopyWithImpl<NoteWithCategory>(this as NoteWithCategory, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteWithCategory&&(identical(other.note, note) || other.note == note)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,note,category);

@override
String toString() {
  return 'NoteWithCategory(note: $note, category: $category)';
}


}

/// @nodoc
abstract mixin class $NoteWithCategoryCopyWith<$Res>  {
  factory $NoteWithCategoryCopyWith(NoteWithCategory value, $Res Function(NoteWithCategory) _then) = _$NoteWithCategoryCopyWithImpl;
@useResult
$Res call({
 NoteTableData? note, Category? category
});




}
/// @nodoc
class _$NoteWithCategoryCopyWithImpl<$Res>
    implements $NoteWithCategoryCopyWith<$Res> {
  _$NoteWithCategoryCopyWithImpl(this._self, this._then);

  final NoteWithCategory _self;
  final $Res Function(NoteWithCategory) _then;

/// Create a copy of NoteWithCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? note = freezed,Object? category = freezed,}) {
  return _then(_self.copyWith(
note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as NoteTableData?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteWithCategory].
extension NoteWithCategoryPatterns on NoteWithCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteWithCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteWithCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteWithCategory value)  $default,){
final _that = this;
switch (_that) {
case _NoteWithCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteWithCategory value)?  $default,){
final _that = this;
switch (_that) {
case _NoteWithCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NoteTableData? note,  Category? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteWithCategory() when $default != null:
return $default(_that.note,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NoteTableData? note,  Category? category)  $default,) {final _that = this;
switch (_that) {
case _NoteWithCategory():
return $default(_that.note,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NoteTableData? note,  Category? category)?  $default,) {final _that = this;
switch (_that) {
case _NoteWithCategory() when $default != null:
return $default(_that.note,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _NoteWithCategory implements NoteWithCategory {
   _NoteWithCategory({this.note, this.category});
  

@override final  NoteTableData? note;
@override final  Category? category;

/// Create a copy of NoteWithCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteWithCategoryCopyWith<_NoteWithCategory> get copyWith => __$NoteWithCategoryCopyWithImpl<_NoteWithCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteWithCategory&&(identical(other.note, note) || other.note == note)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,note,category);

@override
String toString() {
  return 'NoteWithCategory(note: $note, category: $category)';
}


}

/// @nodoc
abstract mixin class _$NoteWithCategoryCopyWith<$Res> implements $NoteWithCategoryCopyWith<$Res> {
  factory _$NoteWithCategoryCopyWith(_NoteWithCategory value, $Res Function(_NoteWithCategory) _then) = __$NoteWithCategoryCopyWithImpl;
@override @useResult
$Res call({
 NoteTableData? note, Category? category
});




}
/// @nodoc
class __$NoteWithCategoryCopyWithImpl<$Res>
    implements _$NoteWithCategoryCopyWith<$Res> {
  __$NoteWithCategoryCopyWithImpl(this._self, this._then);

  final _NoteWithCategory _self;
  final $Res Function(_NoteWithCategory) _then;

/// Create a copy of NoteWithCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? note = freezed,Object? category = freezed,}) {
  return _then(_NoteWithCategory(
note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as NoteTableData?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as Category?,
  ));
}


}

// dart format on
