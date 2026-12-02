
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prak_arsitektur_tugas/main.dart';

void main() {
  testWidgets('Aplikasi menampilkan menu utama', (tester) async {
    await tester.pumpWidget(const AplikasiTugas());

    expect(find.text('Daftar Tugas'), findsOneWidget);
    expect(find.text('Buka MVC'), findsOneWidget);
    expect(find.text('Buka MVVM'), findsOneWidget);
  });

  testWidgets('Halaman MVC dapat menambah dan menyelesaikan tugas',
      (tester) async {
    await tester.pumpWidget(const AplikasiTugas());

    await tester.tap(find.text('Buka MVC'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('judul-tugas')),
      'Rancang UI Flutter',
    );

    await tester.tap(find.text('Tambah tugas'));
    await tester.pumpAndSettle();

    expect(find.text('Rancang UI Flutter'), findsOneWidget);
    expect(find.text('0 dari 1 selesai'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    expect(find.text('1 dari 1 selesai'), findsOneWidget);
  });

  testWidgets('Halaman MVVM dapat menambah dan menyelesaikan tugas',
      (tester) async {
    await tester.pumpWidget(const AplikasiTugas());

    await tester.tap(find.text('Buka MVVM'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('judul-tugas')),
      'Belajar Flutter MVVM',
    );

    await tester.tap(find.text('Tambah tugas'));
    await tester.pumpAndSettle();

    expect(find.text('Belajar Flutter MVVM'), findsOneWidget);
    expect(find.text('0 dari 1 selesai'), findsOneWidget);

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    expect(find.text('1 dari 1 selesai'), findsOneWidget);
  });
}
