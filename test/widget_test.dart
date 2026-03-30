import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lab04_state/app_router.dart';
import 'package:lab04_state/main.dart';
import 'package:lab04_state/services/auth_service.dart';

Future<void> loginAsAdmin(WidgetTester tester) async {
  await tester.enterText(find.byType(TextField).at(0), 'admin');
  await tester.enterText(find.byType(TextField).at(1), 'admin123');
  await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    const AuthService().logout();
  });

  testWidgets('Login screen validates errors and authenticates user', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Username'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();

    expect(find.text('Please enter username and password'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'wrong');
    await tester.enterText(find.byType(TextField).at(1), 'wrong123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pump();

    expect(find.text('Invalid username or password'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'admin');
    await tester.enterText(find.byType(TextField).at(1), 'admin123');
    await tester.tap(find.widgetWithText(ElevatedButton, 'Login'));
    await tester.pumpAndSettle();

    expect(find.text('Lab 04 — State'), findsOneWidget);
    expect(find.text('Login'), findsNothing);
  });

  testWidgets('Protected routes redirect unauthenticated users to login', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    final navigatorState = tester.state<NavigatorState>(find.byType(Navigator));
    navigatorState.pushNamed(AppRouter.todo);
    await tester.pumpAndSettle();

    expect(find.text('Username'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
    expect(find.text('To-Do · 0 remaining'), findsNothing);
  });

  testWidgets('Home menu opens counter screen and increments correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await loginAsAdmin(tester);

    expect(find.text('Lab 04 — State'), findsOneWidget);
    expect(find.text('Part 2 — Counter'), findsOneWidget);
    expect(find.text('Part 3 — Lifecycle'), findsOneWidget);
    expect(find.text('Part 5 — To-Do List'), findsOneWidget);
    expect(find.byIcon(Icons.home), findsOneWidget);
    expect(find.text('(404)'), findsOneWidget);
    expect(find.text('Logout'), findsOneWidget);

    await tester.tap(find.text('Part 2 — Counter'));
    await tester.pumpAndSettle();

    expect(find.text('My Counter'), findsOneWidget);
    expect(find.text('Press + to start!'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.text('+'));
    await tester.pump();

    expect(find.text('Going up! 🚀'), findsOneWidget);
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);

    for (var i = 0; i < 4; i++) {
      await tester.tap(find.text('+'));
      await tester.pump();
    }

    expect(find.text('5'), findsOneWidget);
    expect(find.text('close to reach your target'), findsOneWidget);

    for (var i = 0; i < 5; i++) {
      await tester.tap(find.text('+'));
      await tester.pump();
    }

    expect(find.text('10'), findsOneWidget);
    expect(find.text('target met'), findsOneWidget);
  });

  testWidgets('Home menu opens lifecycle screen and timer updates', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await loginAsAdmin(tester);

    await tester.tap(find.text('Part 3 — Lifecycle'));
    await tester.pumpAndSettle();

    expect(find.text('Lifecycle Demo'), findsOneWidget);
    expect(find.text('Widget alive for:'), findsOneWidget);
    expect(find.text('0 seconds'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));

    expect(find.text('1 seconds'), findsOneWidget);

    await tester.pump(const Duration(seconds: 59));

    expect(find.text('60 seconds'), findsOneWidget);
    expect(find.text('time to drink water'), findsOneWidget);

    await tester.pump(const Duration(seconds: 60));

    expect(find.text('120 seconds'), findsOneWidget);
    expect(find.text('time to eat'), findsOneWidget);
  });

  testWidgets('Home menu opens todo screen and adds a task', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await loginAsAdmin(tester);

    await tester.tap(find.text('Part 5 — To-Do List'));
    await tester.pumpAndSettle();

    expect(find.text('To-Do · 0 remaining'), findsOneWidget);
    expect(find.text('No tasks yet! Add one above.'), findsOneWidget);
    expect(find.text('0 out of 0 done'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Buy groceries');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'Study Flutter');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'Read notes');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Buy groceries'), findsOneWidget);
    expect(find.text('Study Flutter'), findsOneWidget);
    expect(find.text('Read notes'), findsOneWidget);
    expect(find.text('To-Do · 3 remaining'), findsOneWidget);
    expect(find.text('0 out of 3 done'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).at(0));
    await tester.pump();

    await tester.tap(find.byType(Checkbox).at(1));
    await tester.pump();

    expect(find.text('To-Do · 1 remaining'), findsOneWidget);
    expect(find.text('2 out of 3 done'), findsOneWidget);
  });

  testWidgets('Home icon button opens welcome screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await loginAsAdmin(tester);

    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();

    expect(find.text('welcome to your new app'), findsOneWidget);
  });

  testWidgets('Home screen asks for logout confirmation on back', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await loginAsAdmin(tester);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Do you want to log out?'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.text('Lab 04 — State'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ElevatedButton, 'Log out'));
    await tester.pumpAndSettle();

    expect(find.text('Username'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
  });

  testWidgets('Visible logout button logs user out after confirmation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await loginAsAdmin(tester);

    await tester.tap(find.text('Logout'));
    await tester.pumpAndSettle();

    expect(find.text('Do you want to log out?'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Log out'));
    await tester.pumpAndSettle();

    expect(find.text('Username'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Login'), findsOneWidget);
  });

  testWidgets('404 button opens page not found screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await loginAsAdmin(tester);

    await tester.tap(find.text('(404)'));
    await tester.pumpAndSettle();

    expect(find.text('page not found'), findsOneWidget);
  });
}
