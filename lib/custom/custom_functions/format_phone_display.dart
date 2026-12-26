

String formatPhoneDisplay(String? phone) {
  if (phone == null || phone.trim().isEmpty) {
    return '';
  }
  final s = phone.trim().replaceAll(' ', '').replaceAll('-', '');

  if (s.length >= 2) {
    final prefix = s.substring(0, 2).toUpperCase();
    final rest = s.substring(2);
    if (prefix == 'GR') return '+30-$rest';
    if (prefix == 'UK' || prefix == 'GB') return '+44-$rest';
    if (prefix == 'CY') return '+357-$rest';
    if (prefix == 'DE') return '+49-$rest';
    if (prefix == 'FR') return '+33-$rest';
    if (prefix == 'ES') return '+34-$rest';
    if (prefix == 'IT') return '+39-$rest';
    if (prefix == 'US') return '+1-$rest';
  }

  if (s.startsWith('+357')) return '+357-${s.substring(4)}';
  if (s.startsWith('00357')) return '+357-${s.substring(5)}';
  if (s.startsWith('+30')) return '+30-${s.substring(3)}';
  if (s.startsWith('0030')) return '+30-${s.substring(4)}';
  if (s.startsWith('+44')) return '+44-${s.substring(3)}';
  if (s.startsWith('0044')) return '+44-${s.substring(4)}';
  if (s.startsWith('+49')) return '+49-${s.substring(3)}';
  if (s.startsWith('+33')) return '+33-${s.substring(3)}';
  if (s.startsWith('+34')) return '+34-${s.substring(3)}';
  if (s.startsWith('+39')) return '+39-${s.substring(3)}';
  if (s.startsWith('+1')) return '+1-${s.substring(2)}';

  return phone.trim();
}
