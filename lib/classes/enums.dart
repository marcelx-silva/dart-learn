void enums() {
  final favoriteColor = Color.purple;
  if (favoriteColor == Color.purple) {
    print('Your favorite color is purple!');
  }

  for (final color in Color.values) {
    print(color.name);
  }

  print('Color Enhanced');
  for (final color in ColorEnhanced.values) {
    print('Color: ${color.name} Hex: ${color.hex} rgba: ${color.rgba}');
  }
}

enum Color { red, green, blue, purple }

enum ColorEnhanced {
  red(hex: '#FF0000', rgba: '255, 0, 0, 1'),
  green(hex: '#008000', rgba: '0, 128, 0, 1'),
  blue(hex: '#0000FF', rgba: '0, 0, 255, 1'),
  purple(hex: '#800080', rgba: '128, 0, 128, 1');

  const ColorEnhanced({required this.hex, required this.rgba});

  final String hex;
  final String rgba;
}
