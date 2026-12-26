

String? extractPhoneCountryCode(String? phone) {
  if (phone == null) {
    return 'GR';
  }
  final s = phone.trim().replaceAll(' ', '').replaceAll('-', '');
  if (s.length >= 2) {
    final c0 = s.codeUnitAt(0);
    final c1 = s.codeUnitAt(1);
    final isLetter0 = (c0 >= 65 && c0 <= 90) || (c0 >= 97 && c0 <= 122);
    final isLetter1 = (c1 >= 65 && c1 <= 90) || (c1 >= 97 && c1 <= 122);
    if (isLetter0 && isLetter1) {
      return s.substring(0, 2).toUpperCase();
    }
  }
  if (s.startsWith('+357') || s.startsWith('00357')) return 'CY';
  if (s.startsWith('+30') || s.startsWith('0030')) return 'GR';
  if (s.startsWith('+44') || s.startsWith('0044')) return 'UK';
  if (s.startsWith('+49')) return 'DE';
  if (s.startsWith('+33')) return 'FR';
  if (s.startsWith('+34')) return 'ES';
  if (s.startsWith('+39')) return 'IT';
  if (s.startsWith('+1')) return 'US';
  return 'GR';
}
