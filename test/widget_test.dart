import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:evincr_task_app/main.dart';
import 'package:evincr_task_app/controllers/task_controller.dart';

void main() {
  testWidgets('App Smoke Test — HomeView renders', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => TaskController()),
        ],
        child: const EvinCrApp(),
      ),
    );

    // Allow frames and async work to settle
    await tester.pump();

    // HomeView should render — verify basic structure
    expect(find.text('WEEK 1/4'), findsOneWidget);
  });
}
