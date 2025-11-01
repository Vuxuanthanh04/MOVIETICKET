import 'package:flutter/material.dart';
import '../../../routes/app_router.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text('John Doe'),
            accountEmail: Text('john.doe@example.com'),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.pushNamed(context, AppRouter.home);
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: const Text('My Tickets'),
            onTap: () {
              Navigator.pop(context); // Close the drawer
              Navigator.pushNamed(context, AppRouter.myTickets);
            },
          ),
          //             ListTile(
          //     leading: const Icon(Icons.person),
          //     title: const Text('Login'),
          //     onTap: () {
          //       Navigator.pop(context); // Close the drawer
          //       Navigator.pushNamed(context, AppRouter.login);
          //     },
          //   ),
        ],
      ),
    );
  }
}
