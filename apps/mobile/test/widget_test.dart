import 'package:flutter_test/flutter_test.dart';
import 'package:super_delivery/main.dart';

void main() {
  testWidgets('muestra la marca y la navegación principal', (tester) async {
    await tester.pumpWidget(const SuperDeliveryApp());

    expect(find.text('SUPER DELIVERY'), findsOneWidget);
    expect(find.text('Inicio'), findsOneWidget);
    expect(find.text('Explorar'), findsOneWidget);
    expect(find.text('Pedidos'), findsOneWidget);
    expect(find.text('Cuenta'), findsOneWidget);
  });
}
