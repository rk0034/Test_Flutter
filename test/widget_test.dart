import 'package:flutter_test/flutter_test.dart';

import 'package:profile_showcase/app/profile_showcase_app.dart';

void main() {
  testWidgets('App builds', (WidgetTester tester) async {
    await tester.pumpWidget(const ProfileShowcaseApp());
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(find.textContaining('визитка'), findsWidgets);
  });
}
