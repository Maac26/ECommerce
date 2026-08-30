import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserProfile {
  final String name;
  final String email;
  final String avatarUrl;

  UserProfile({required this.name, required this.email, required this.avatarUrl});
}

final userProvider = Provider<UserProfile>((ref) {
  return UserProfile(
    name: 'Achille Developer',
    email: '@maacshop.dev',
    avatarUrl: 'https://i.pravatar.cc/150?img=12',
  );
});