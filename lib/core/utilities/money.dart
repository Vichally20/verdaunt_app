String formatThousands(int value) {
  final raw = value.abs().toString();
  final buffer = StringBuffer();
  if (value < 0) buffer.write('-');
  for (var i = 0; i < raw.length; i++) {
    final digitsLeft = raw.length - i;
    if (i > 0 && digitsLeft % 3 == 0) buffer.write(',');
    buffer.write(raw[i]);
  }
  return buffer.toString();
}

String formatNaira(int value) => '₦${formatThousands(value)}';
