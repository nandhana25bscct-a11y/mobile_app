class DemoProfile {
  const DemoProfile({
    required this.name,
    required this.email,
    required this.phone,
  });

  static const defaultProfile = DemoProfile(
    name: 'Alex Morgan',
    email: 'alex.morgan@example.com',
    phone: '+1 (555) 010-2048',
  );

  final String name;
  final String email;
  final String phone;

  factory DemoProfile.fromEmail(String email) {
    final nameParts = email
        .split('@')
        .first
        .split(RegExp(r'[._+-]+'))
        .where((part) => part.isNotEmpty)
        .map(
          (part) =>
              '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}',
        );
    final name = nameParts.join(' ');

    return DemoProfile(
      name: name.isEmpty ? 'Learner' : name,
      email: email,
      phone: 'Not provided',
    );
  }
}
