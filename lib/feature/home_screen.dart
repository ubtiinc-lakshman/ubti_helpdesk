import 'package:flutter/material.dart';
import 'package:ubti_helpdesk/common/widget/common_appbar.dart';

import '../core/route/route_generator.dart';
import 'app_logo_background.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CommonAppBarWrapper(
      child: Scaffold(
        body: BackgroundLogo(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Web (large screen)
                  bool isWeb = constraints.maxWidth > 600;

                  return GridView.count(
                    shrinkWrap: true,
                    crossAxisCount: isWeb ? 2 : 1,
                    crossAxisSpacing: 20,
                    mainAxisSpacing: 20,
                    childAspectRatio: isWeb ? 1.5 : 1.2,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _menuCard(
                        context,
                        title: "Chat AI",
                        icon: Icons.chat_bubble,
                        onTap: () =>
                            Navigator.pushNamed(context, RouteName.chat),
                      ),
                      _menuCard(
                        context,
                        title: "Profile",
                        icon: Icons.person,
                        onTap: () =>
                            Navigator.pushNamed(context, RouteName.profile),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuCard(BuildContext context,
      {required String title,
      required IconData icon,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 12,
              offset: Offset(0, 5),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Theme.of(context).primaryColor),
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            )
          ],
        ),
      ),
    );
  }
}
