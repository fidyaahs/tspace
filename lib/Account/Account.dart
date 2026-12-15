import 'package:flutter/material.dart';
import 'package:tspace/Authentication/Login.dart';
import 'package:tspace/Account/ChangeProfile.dart';
import 'package:tspace/Account/ChangePassword.dart';
import 'package:tspace/Account/TermsCondition.dart';
import 'package:tspace/Account/PrivacyPolicy.dart';
import 'package:tspace/Account/InfoTspace.dart';
import 'package:tspace/Account/Review.dart';
import 'package:tspace/Account/HelpCenter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AccountPage(),
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          "Account",
          style: TextStyle(
            fontSize: 16,
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: 16.0, top: 0, right: 16.0, bottom: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        _buildProfileCard(context),
                        const SizedBox(height: 5),
                        _buildSectionCard(context, "Account settings", [
                          _buildListTile(
                              context,
                              Icons.manage_accounts_outlined,
                              "Profile",
                              "Set your profile information",
                              ChangeProfilePage()),
                          _buildListTile(
                              context,
                              Icons.vpn_key_outlined,
                              "Password",
                              "Set a password for your account security",
                              ChangePasswordPage()),
                        ]),
                        const SizedBox(height: 5),
                        _buildSectionCard(context, "About T-Space", [
                          _buildListTile(
                            context,
                            null,
                            "Get to Know T-Space",
                            "",
                            InfoPage(),
                            imagePath: "assets/logo2.png",
                          ),
                          _buildListTile(context, Icons.info_outlined,
                              "Terms and Conditions", "", TermsConditionPage()),
                          _buildListTile(context, Icons.article_outlined,
                              "Privacy Policy", "", PrivacyPoliciPage()),
                          _buildListTile(context, Icons.rate_review_outlined,
                              "Review Us", "", ReviewPage()),
                        ]),
                        const SizedBox(height: 5),
                        _buildHelpCenterCard(context),
                        const SizedBox(height: 5),
                        _buildSignOutCard(context),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ChangeProfilePage()),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage("assets/profile.png"),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Muhammad Sarwani",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4),
                    Text(
                      "muhammadsarwani026@gmail.com",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard(
      BuildContext context, String title, List<Widget> children) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.yellow[700],
                ),
              ),
            ),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildHelpCenterCard(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(Icons.help_outline, color: Colors.black),
        title: const Text("Help Center", style: TextStyle(color: Colors.black)),
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (context) => HelpCenterPage())),
      ),
    );
  }

  Widget _buildSignOutCard(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: const Icon(Icons.logout, color: Colors.red),
        title: const Text("Sign Out", style: TextStyle(color: Colors.red)),
        trailing:
            const Text("Version 1.0", style: TextStyle(color: Colors.grey)),
        onTap: () => Navigator.push(
            context, MaterialPageRoute(builder: (context) => LoginPage())),
      ),
    );
  }

  Widget _buildListTile(BuildContext context, IconData? icon, String title,
      String subtitle, Widget page,
      {String? imagePath}) {
    return ListTile(
      leading: imagePath != null
          ? Image.asset(imagePath, width: 24, height: 24)
          : Icon(icon, color: Colors.black),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
      subtitle: subtitle.isNotEmpty
          ? Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            )
          : null,
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
    );
  }
}
