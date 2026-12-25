import 'package:flutter_test/flutter_test.dart';
import 'package:leafora/data/plants_data.dart';
import 'package:leafora/main.dart';

void main() {
  testWidgets('Leafora app launches cleanly', (WidgetTester tester) async {
    await tester.pumpWidget(const LeaforaApp());
    expect(find.text('Leafora'), findsOneWidget);
  });

  test('All plants have complete real care data and supplies', () {
    expect(allPlants.length, greaterThanOrEqualTo(13));
    for (final p in allPlants) {
      expect(p.supplies.isNotEmpty, isTrue);
      expect(p.problems.isNotEmpty, isTrue);
      expect(p.careTips.isNotEmpty, isTrue);
      expect(p.seasonalCare.length, 3);
    }
  });
}
