import 'package:flutter/material.dart';

// Global notifier to manage dark mode
final ValueNotifier<bool> darkModeNotifier = ValueNotifier<bool>(false);

// Google Sign-In instance

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: darkModeNotifier,
      builder: (context, isDark, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          home: const ProfilePage(),
        );
      },
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    // Colors that react to theme brightness
    final isDark = darkModeNotifier.value;
    final bgColor = isDark ? Colors.black : Colors.white;
    final textColor = isDark ? Colors.white : Colors.black;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text(
          "My Account",
          style: TextStyle(color: textColor, fontWeight: FontWeight.bold),
        ),
        backgroundColor: bgColor,
        iconTheme: IconThemeData(color: textColor),
        elevation: 0,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          ListTile(
            leading: const Icon(Icons.request_quote, color: Colors.blueAccent),
            title: Text("My Subscription", style: TextStyle(color: textColor)),
            trailing: Icon(Icons.arrow_forward_ios, size: 18, color: textColor),
            onTap: () {
              // Example navigation or dialog
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Subscription"),
                  content: const Text("Navigate to subscription settings"),
                  actions: [
                    TextButton(
                      child: const Text("Close"),
                      onPressed: () => Navigator.pop(context),
                    )
                  ],
                ),
              );
            },
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.support_agent, color: Colors.red),
            title: Text("Support", style: TextStyle(color: textColor)),
            trailing: Icon(Icons.arrow_forward_ios, size: 18, color: textColor),
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Support"),
                  content: const Text("Contact us at support@yourapp.com"),
                  actions: [
                    TextButton(
                      child: const Text("Close"),
                      onPressed: () => Navigator.pop(context),
                    )
                  ],
                ),
              );
            },
          ),

          const Divider(),

          SwitchListTile(
            secondary: const Icon(Icons.notifications, color: Colors.orange),
            title: Text("Enable Notifications", style: TextStyle(color: textColor)),
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),

          const Divider(),

          ValueListenableBuilder<bool>(
            valueListenable: darkModeNotifier,
            builder: (context, isDarkMode, _) {
              return SwitchListTile(
                secondary: const Icon(Icons.dark_mode, color: Colors.purple),
                title: Text("Enable Dark Mode", style: TextStyle(color: textColor)),
                value: isDarkMode,
                onChanged: (value) {
                  darkModeNotifier.value = value;
                  setState(() {}); // rebuild to update colors
                },
              );
            },
          ),

          const Divider(),
          const SizedBox(height: 30),

          Text("Want to Sync between devices?",
              style: TextStyle(color: textColor)),

          const SizedBox(height: 30),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              icon: Image.network(
                "https://cdn-icons-png.flaticon.com/512/2991/2991148.png",
                height: 24,
              ),
              label: const Text(
                "Sign in with Google",
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
              onPressed: ()  {


              },
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
