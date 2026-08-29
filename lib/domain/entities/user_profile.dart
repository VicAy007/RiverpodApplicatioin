/// Profil utilisateur (mocké, conformément au cahier des charges).
class UserProfile {
  final String fullName;
  final String email;
  final String avatarUrl;
  final String memberSince;
  final int totalOrders;

  const UserProfile({
    required this.fullName,
    required this.email,
    required this.avatarUrl,
    required this.memberSince,
    required this.totalOrders,
  });
}
