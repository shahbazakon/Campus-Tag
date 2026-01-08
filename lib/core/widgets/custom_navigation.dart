import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_dimensions.dart';

class BottomNavItem {
  const BottomNavItem({required this.icon, required this.label, this.badge});
  final IconData icon;
  final String label;
  final String? badge;
}

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<BottomNavItem> items;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      items: items
          .asMap()
          .entries
          .map(
            (entry) => BottomNavigationBarItem(
              icon: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Icon(entry.value.icon),
                  if (entry.value.badge != null)
                    Positioned(
                      right: -6,
                      top: -6,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: AppColors.error,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          entry.value.badge!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              label: entry.value.label,
            ),
          )
          .toList(),
    );
  }
}

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({
    super.key,
    required this.userName,
    required this.userEmail,
    this.profileImage,
    required this.menuItems,
    required this.onLogout,
  });

  final String userName;
  final String userEmail;
  final String? profileImage;
  final List<DrawerItem> menuItems;
  final VoidCallback onLogout;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: Column(
          children: <Widget>[
            UserAccountsDrawerHeader(
              accountName: Text(userName),
              accountEmail: Text(userEmail),
              currentAccountPicture: CircleAvatar(
                backgroundColor: AppColors.primaryContainer,
                backgroundImage: profileImage != null
                    ? NetworkImage(profileImage!)
                    : null,
                child: profileImage == null
                    ? Text(userName.isNotEmpty ? userName[0] : '?')
                    : null,
              ),
            ),
            Expanded(
              child: ListView(
                children: menuItems
                    .map(
                      (item) => ListTile(
                        leading: Icon(item.icon),
                        title: Text(item.label),
                        onTap: item.onTap,
                      ),
                    )
                    .toList(),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: onLogout,
            ),
            const SizedBox(height: AppDimensions.spacing12),
          ],
        ),
      ),
    );
  }
}

class DrawerItem {
  const DrawerItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;
}
