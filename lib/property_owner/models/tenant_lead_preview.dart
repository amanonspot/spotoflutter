class TenantLeadPreview {
  const TenantLeadPreview({
    required this.id,
    required this.name,
    required this.phone,
    required this.whatsAppNumber,
    required this.requirementText,
  });

  final String id;
  final String name;
  final String phone;
  final String whatsAppNumber;
  final String requirementText;

  String get maskedPhone {
    final digits = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    if (digits.length < 6) {
      return phone;
    }
    return '${phone.substring(0, 5)}XX${phone.substring(phone.length - 4)}';
  }
}
