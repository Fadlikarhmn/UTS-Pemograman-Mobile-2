import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jelajah_masjid/main.dart';
import 'package:jelajah_masjid/screens/main_screen.dart';

void main() {
  testWidgets('splash opens login and login validates required fields', (
    tester,
  ) async {
    await tester.pumpWidget(const JelajahMasjidApp());

    expect(find.text('Jelajah Masjid'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.text('Selamat datang'), findsOneWidget);
    await tester.tap(find.text('Masuk').last);
    await tester.pumpAndSettle();

    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Kata sandi minimal 6 karakter'), findsOneWidget);
  });

  testWidgets('register validates password confirmation', (tester) async {
    await tester.pumpWidget(const JelajahMasjidApp());
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Daftar sekarang'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('register_name')), 'Nadia');
    await tester.enterText(
      find.byKey(const Key('register_email')),
      'nadia@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('register_password')),
      'rahasia123',
    );
    await tester.enterText(
      find.byKey(const Key('register_confirm_password')),
      'berbeda123',
    );
    await tester.ensureVisible(find.text('Buat akun'));
    await tester.tap(find.text('Buat akun'));
    await tester.pumpAndSettle();

    expect(find.text('Kata sandi belum sama'), findsOneWidget);
  });

  testWidgets('mosque list shows Bandung locations', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: MosqueListPage(
            onMosqueTap: (_) {},
          ),
        ),
      ),
    );

    expect(find.text('Masjid Raya Bandung'), findsOneWidget);
    expect(find.text('Masjid Pusdai Jawa Barat'), findsOneWidget);
    expect(find.text('Lokasi masjid di Kota Bandung'), findsOneWidget);
  });

  testWidgets('about page includes the required copyright attribution', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AboutPage())),
    );

    expect(find.text('Copyright © Fadlika_Rahman_24552011389'), findsOneWidget);
  });
}
