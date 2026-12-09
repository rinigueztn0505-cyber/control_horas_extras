import 'package:flutter_test/flutter_test.dart';
import 'package:control_horas_extras/main.dart';

void main() {
  testWidgets('La app de Horas Extras se abre', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(find.text('Control Horas Extras'), findsWidgets);
  });
}