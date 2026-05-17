import 'dart:ui';
import 'package:downlowdpdf/search/search_items.dart';
import 'package:flutter/material.dart';

class UserProfilePage extends StatelessWidget {
  final SearchItem user;

  const UserProfilePage({
    super.key,
    required this.user,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('بروفايل'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              user.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              user.type == 'user' ? 'متطوع' : 'فريق',
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 20),

            Text('ID: ${user.id}'),
          ],
        ),
      ),
    );
  }
}