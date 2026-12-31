import 'package:flutter_test/flutter_test.dart';
import 'package:sehat_yuks/data/store.dart';
import 'package:sehat_yuks/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Splash menuju Beranda', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await store.load();
    await tester.pumpWidget(const SehatYuksApp());
    await tester.tap(find.text('Mulai'));
    await tester.pumpAndSettle();
    expect(find.text('Halo, Sobat Sehat'), findsOneWidget);
  });
}
