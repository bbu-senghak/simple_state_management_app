import 'package:flutter_test/flutter_test.dart';
import 'package:get_storage/get_storage.dart';

import 'package:simple_state_management_app/main.dart';

void main() {
  testWidgets('App starts on splash screen', (WidgetTester tester) async {
    await GetStorage.init();
    await tester.pumpWidget(const MyApp());

    expect(find.text('Loading'), findsOneWidget);
  });
}
