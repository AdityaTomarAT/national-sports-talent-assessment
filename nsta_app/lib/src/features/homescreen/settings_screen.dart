import 'package:flutter/material.dart';
import 'package:sih/src/core/services/auth_service.dart';
import 'package:sih/src/shared/widgets/buttons.dart';
import 'package:sih/src/shared/widgets/custom_appbar.dart';
import 'package:sih/src/shared/widgets/sections.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool notifications = true;
  bool darkMode = false;

  @override
  Widget build(BuildContext context) {
    final double pad = MediaQuery.of(context).size.width > 600 ? 24 : 16;
    return Scaffold(
      appBar: CustomAppBar3(title: 'Settings'),
      body: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(pad),
          children: [
            SectionCard(
              title: 'Account',
              child: Column(
                children: [
                  ListTile(leading: const Icon(Icons.lock_outline), title: const Text('Change password'), onTap: () {}),
                  const Divider(height: 1),
                  ListTile(leading: const Icon(Icons.logout), title: const Text('Logout'), titleTextStyle: const TextStyle(color: Colors.red, fontWeight: FontWeight.w600), onTap: () {
                    print('logout tapped');
                    AuthService.signOut();
                  }),
                ],
              ),
            ),
            SectionCard(
              title: 'App Preferences',
              child: Column(children: [
                ListTile(leading: const Icon(Icons.language), title: const Text('Language'), trailing: const Text('English')),
                const Divider(height: 1),
                SwitchListTile(value: notifications, onChanged: (v)=>setState(()=>notifications=v), secondary: const Icon(Icons.notifications_outlined), title: const Text('Notifications')),
                const Divider(height: 1),
                SwitchListTile(value: darkMode, onChanged: (v)=>setState(()=>darkMode=v), secondary: const Icon(Icons.brightness_6_outlined), title: const Text('Theme')),
              ]),
            ),
            SectionCard(
              title: 'Data',
              child: Column(children: const [
                ListTile(leading: Icon(Icons.sync), title: Text('Sync status'), trailing: Text('Up to date')),
                Divider(height: 1),
                ListTile(leading: Icon(Icons.sd_storage_outlined), title: Text('Storage used'), trailing: Text('2.1 GB')),
                Divider(height: 1),
                ListTile(leading: Icon(Icons.cleaning_services_outlined), title: Text('Clear cache')),
              ]),
            ),
            const SizedBox(height: 8),
            // PrimaryButton(label: 'Done', onPressed: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }
}


