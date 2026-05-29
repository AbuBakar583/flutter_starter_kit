import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'posts_database.g.dart';

class CachedPostsTable extends Table {
  IntColumn get id => integer()();

  TextColumn get title => text()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [CachedPostsTable])
class PostsDatabase extends _$PostsDatabase {
  PostsDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Future<List<CachedPostsTableData>> fetchPosts() {
    return select(cachedPostsTable).get();
  }

  Future<void> replacePosts(List<CachedPostsTableCompanion> posts) async {
    await batch((batch) {
      batch.insertAllOnConflictUpdate(cachedPostsTable, posts);
    });
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'posts.sqlite'));

    return NativeDatabase(file);
  });
}
