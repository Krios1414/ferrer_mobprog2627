import '../widgets/custom_info.dart' as notif;
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<_NotificationItem> _notifications = const [
    _NotificationItem(
      name: 'Chika Machine',
      post: 'Weekend photos',
      description: 'Liked your post',
      imageUrl: 'assets/images/pfp3.jpg',
    ),
    _NotificationItem(
      name: 'Meryenda First',
      post: 'Coffee time',
      description: 'Commented: Looks great!',
      imageUrl: 'https://picsum.photos/id/64/200/200',
    ),
    _NotificationItem(
      name: 'Wifi Hunter',
      post: 'Morning walk',
      description: 'Liked your post',
    ),
    _NotificationItem(
      name: 'Tambay Supreme',
      post: 'New recipe',
      description: 'Commented: I will try this',
    ),
    _NotificationItem(
      name: 'Lakad Matatag',
      post: 'Study session',
      description: 'Liked your post',
    ),
    _NotificationItem(
      name: 'Sana Winner',
      post: 'Beach day',
      description: 'Commented: Beautiful view',
    ),
    _NotificationItem(
      name: 'Utang Reminder',
      post: 'Book review',
      description: 'Liked your post',
    ),
    _NotificationItem(
      name: 'Gutom Again',
      post: 'Game night',
      description: 'Commented: That was fun!',
    ),
    _NotificationItem(
      name: 'Kape Lover',
      post: 'City lights',
      description: 'Liked your post',
    ),
    _NotificationItem(
      name: 'Drama Magnet',
      post: 'Garden update',
      description: 'Commented: Growing nicely',
    ),
    _NotificationItem(
      name: 'Emoji Expert',
      post: 'Sunday brunch',
      description: 'Liked your post',
    ),
    _NotificationItem(
      name: 'Puyat Nation',
      post: 'Art project',
      description: 'Commented: Love the colors',
    ),
    _NotificationItem(
      name: 'Tulog Later',
      post: 'Trail adventure',
      description: 'Liked your post',
    ),
    _NotificationItem(
      name: 'Chismis Alert',
      post: 'Movie night',
      description: 'Commented: Great choice!',
    ),
    _NotificationItem(
      name: 'Load Please',
      post: 'Music practice',
      description: 'Liked your post',
    ),
    _NotificationItem(
      name: 'Petsa Payday',
      post: 'Fresh flowers',
      description: 'Commented: So lovely',
    ),
    _NotificationItem(
      name: 'Tambay Premium',
      post: 'Lunch break',
      description: 'Liked your post',
    ),
    _NotificationItem(
      name: 'Selfie Expert',
      post: 'Cloudy skies',
      description: 'Commented: Nice photo',
    ),
    _NotificationItem(
      name: 'Traffic Survivor',
      post: 'New hobby',
      description: 'Liked your post',
    ),
    _NotificationItem(
      name: 'Meme Dealer',
      post: 'Evening walk',
      description: 'Commented: See you there!',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // A scrollable list prevents the notifications from overflowing vertically.
    return ListView.builder(
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final notification = _notifications[index];
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            notif.Notification(
              name: notification.name,
              post: notification.post,
              description: notification.description,
              imageUrl: notification.imageUrl,
            ),
            const Divider(height: 1),
          ],
        );
      },
    );
  }
}

class _NotificationItem {
  const _NotificationItem({
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
}
