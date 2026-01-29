// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_dao.dart';

// ignore_for_file: type=lint
mixin _$NoteDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriesTable get categories => attachedDatabase.categories;
  $NoteTableTable get noteTable => attachedDatabase.noteTable;
  NoteDaoManager get managers => NoteDaoManager(this);
}

class NoteDaoManager {
  final _$NoteDaoMixin _db;
  NoteDaoManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db.attachedDatabase, _db.categories);
  $$NoteTableTableTableManager get noteTable =>
      $$NoteTableTableTableManager(_db.attachedDatabase, _db.noteTable);
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(noteDao)
final noteDaoProvider = NoteDaoProvider._();

final class NoteDaoProvider
    extends $FunctionalProvider<NoteDao, NoteDao, NoteDao>
    with $Provider<NoteDao> {
  NoteDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noteDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noteDaoHash();

  @$internal
  @override
  $ProviderElement<NoteDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoteDao create(Ref ref) {
    return noteDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoteDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoteDao>(value),
    );
  }
}

String _$noteDaoHash() => r'3be391ee9fbdd687e21c7c8fd6512b7c2ffd2a91';
