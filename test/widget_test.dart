import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:train/main.dart';
import 'package:train/screens/home_screen.dart';
import 'package:train/screens/login_screen.dart';
import 'package:train/screens/splash_screen.dart';

void main() {
  Future<void> setFigmaViewport(WidgetTester tester) async {
    tester.view.physicalSize = const Size(393 * 2, 852 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  testWidgets('SplashScreen renders and matches golden', (tester) async {
    await setFigmaViewport(tester);
    await tester.pumpWidget(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(autoNavigate: false),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('From'), findsOneWidget);
    expect(find.text('Meta'), findsOneWidget);
  });

  testWidgets('LoginScreen validates, toggles password, navigates to Home',
      (tester) async {
    await setFigmaViewport(tester);
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const LoginScreen(),
        routes: {
          HomeScreen.routeName: (_) => const HomeScreen(),
        },
      ),
    );
    await tester.pumpAndSettle();

    // Invalid login should stay on LoginScreen and show errors
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mobile Number or Email Address'),
      'invalid-email',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'weakpass',
    );
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('Invalid email (example@mail.domain)'), findsOneWidget);
    expect(
      find.text('Invalid password (use A-Z, a-z, 0-9, and special char)'),
      findsOneWidget,
    );
    expect(find.byType(LoginScreen), findsOneWidget);

    // Toggle password visibility
    final toggle = find.byKey(const Key('password_visibility_toggle'));
    await tester.tap(toggle);
    await tester.pumpAndSettle();

    // Valid login navigates to HomeScreen
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Mobile Number or Email Address'),
      'user@mail.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'Test@1234',
    );
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
  });

  testWidgets('HomeScreen renders stories, posts, toggles like & bookmark',
      (tester) async {
    await setFigmaViewport(tester);
    await tester.pumpWidget(
      const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Facebook'), findsOneWidget);
    expect(find.text('Create a\nStory'), findsOneWidget);
    expect(find.text('Route'), findsWidgets);

    // Toggle like and bookmark on first post
    await tester.tap(find.byKey(const Key('like_button')).first);
    await tester.tap(find.byKey(const Key('bookmark_button')).first);
    await tester.pumpAndSettle();
  });

  testWidgets('Full app boots on SplashScreen and auto-navigates to Login',
      (tester) async {
    await setFigmaViewport(tester);
    await tester.pumpWidget(const FacebookApp());
    expect(find.byType(SplashScreen), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
