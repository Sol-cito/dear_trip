import 'package:dear_trip/app/dear_trip_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('welcome screen opens', (tester) async {
    await tester.pumpWidget(const DearTripApp());
    expect(find.text('Dear Trip'), findsWidgets);
  });
}
