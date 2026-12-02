
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prak_arsitektur_tugas/main.dart';

void main() {
  testWidgets('Filter MVC hanya menampilkan tugas belum selesai',
      (tester) async {
    await tester.pumpWidget(const AplikasiTugas());

    await tester.tap(find.text('Buka MVC'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('judul-tugas')),
      'Tugas selesai',
    );
    await tester.tap(find.text('Tambah tugas'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('judul-tugas')),
      'Tugas belum selesai',
    );
    await tester.tap(find.text('Tambah tugas'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(
      const ValueKey('filter-belum-selesai'),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Tugas selesai'), findsNothing);
    expect(find.text('Tugas belum selesai'), findsOneWidget);
    expect(find.text('1 dari 2 selesai'), findsOneWidget);
  });

  testWidgets('Filter MVVM hanya menampilkan tugas belum selesai',
      (tester) async {
    await tester.pumpWidget(const AplikasiTugas());

    await tester.tap(find.text('Buka MVVM'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('judul-tugas')),
      'Tugas selesai',
    );
    await tester.tap(find.text('Tambah tugas'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('judul-tugas')),
      'Tugas belum selesai',
    );
    await tester.tap(find.text('Tambah tugas'));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(
      const ValueKey('filter-belum-selesai'),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Tugas selesai'), findsNothing);
    expect(find.text('Tugas belum selesai'), findsOneWidget);
    expect(find.text('1 dari 2 selesai'), findsOneWidget);
  });
}
