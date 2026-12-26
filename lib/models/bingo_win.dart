enum BingoWin {
  row('¡Línea!', 'Completaste una fila.'),
  column('¡Línea!', 'Completaste una columna.'),
  diagonal('¡Diagonal!', 'Completaste una diagonal.'),
  full('🎉 BINGO 🎉', '¡Completaste todo el tablero!');

  const BingoWin(this.title, this.message);

  final String title;
  final String message;
}

/// Premios que se completan al marcar [index] en un tablero de [size] x [size].
/// [marked] ya incluye [index]. El tablero lleno solo devuelve [BingoWin.full].
Set<BingoWin> winsAt(int index, Set<int> marked, int size) {
  if (!marked.contains(index)) return {};
  if (marked.length == size * size) return {BingoWin.full};

  final row = index ~/ size;
  final column = index % size;
  bool complete(int Function(int i) cell) =>
      Iterable<int>.generate(size).every((i) => marked.contains(cell(i)));

  return {
    if (complete((i) => row * size + i)) BingoWin.row,
    if (complete((i) => i * size + column)) BingoWin.column,
    if ((row == column && complete((i) => i * size + i)) ||
        (row + column == size - 1 && complete((i) => i * size + size - 1 - i)))
      BingoWin.diagonal,
  };
}
