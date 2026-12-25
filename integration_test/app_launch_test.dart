import 'package:flutter_test/flutter_test.dart';
import 'package:hifi_music_player/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('app launches and displays navigation shell', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: HiFiMusicPlayerApp()));
    await tester.pumpAndSettle();

    expect(find.text('Library'), findsWidgets);
    expect(find.text('Player'), findsWidgets);
  });
}
