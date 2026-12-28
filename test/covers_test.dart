import 'package:flutter_test/flutter_test.dart';

import 'package:cartas_cristianas/models/covers.dart';

void main() {
  test('Encuentra las portadas por nombre, con cualquier extensión', () {
    expect(
      Covers.fromAssets([
        'assets/cartas/01_La_Cruz.webp',
        'assets/portadas/LEEME.txt',
        'assets/portadas/bingo.png',
        'assets/portadas/Charada.JPG',
      ]),
      {
        'bingo': 'assets/portadas/bingo.png',
        'charada': 'assets/portadas/Charada.JPG',
      },
    );
  });
}
