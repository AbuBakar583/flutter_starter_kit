import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_starter_kit/app/app.dart';
import 'package:flutter_starter_kit/features/posts/domain/entities/post.dart';
import 'package:flutter_starter_kit/features/posts/domain/entities/posts_snapshot.dart';
import 'package:flutter_starter_kit/features/posts/presentation/providers/posts_providers.dart';

void main() {
  testWidgets('navigates across the starter features', (
    WidgetTester tester,
  ) async {
    const snapshot = PostsSnapshot(
      posts: [Post(id: 1, title: 'Architecture baseline')],
      source: PostsSource.remote,
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [postsProvider.overrideWith((ref) async => snapshot)],
        child: const App(),
      ),
    );

    await tester.pump();

    expect(find.text('Multi-feature starter kit'), findsOneWidget);

    await tester.tap(find.text('Posts'));
    await tester.pumpAndSettle();

    expect(find.text('Architecture baseline'), findsOneWidget);
    expect(find.text('Live data'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('App settings'), findsOneWidget);
  });
}
