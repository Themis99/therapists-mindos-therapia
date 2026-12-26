

String extractPhoneLocalNumber(String? phone) {
  if (phone == null) {
    return '';
  }
  var s = phone.trim().replaceAll(' ', '').replaceAll('-', '');
  while (s.isNotEmpty) {
    final c = s.codeUnitAt(0);
    final isLetter = (c >= 65 && c <= 90) || (c >= 97 && c <= 122);
    if (isLetter) {
      s = s.substring(1);
    } else {
      break;
    }
  }
  if (s.startsWith('+357')) return s.substring(4);
  if (s.startsWith('00357')) return s.substring(5);
  if (s.startsWith('+30')) return s.substring(3);
  if (s.startsWith('0030')) return s.substring(4);
  if (s.startsWith('+44')) return s.substring(3);
  if (s.startsWith('0044')) return s.substring(4);
  if (s.startsWith('+49')) return s.substring(3);
  if (s.startsWith('+33')) return s.substring(3);
  if (s.startsWith('+34')) return s.substring(3);
  if (s.startsWith('+39')) return s.substring(3);
  if (s.startsWith('+1')) return s.substring(2);
  return s;
}
