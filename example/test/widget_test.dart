import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:feech_font_li_example/main.dart';

void main() {
  testWidgets('showcases the LiShu typeface', (tester) async {
    await tester.pumpWidget(const FontShowcaseApp());

    expect(find.text('字里有风景'), findsOneWidget);
    expect(find.text('One family, many sizes'), findsOneWidget);
    expect(
      tester.widget<Text>(find.text('字里有风景')).style?.fontFamily,
      'packages/feech_font_li/LiShu',
    );
  });
}
