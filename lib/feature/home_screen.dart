import 'package:flutter/material.dart';
import 'package:ubti_helpdesk/common/widget/common_appbar.dart';
import 'package:ubti_helpdesk/feature/profile/logout_popup.dart';

import '../core/route/route_generator.dart';
import 'app_logo_background.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isCollapsed = false; // For minimal sidebar (240 → 70)
  bool isMenuOpen = true; // Sidebar visible / hidden

  @override
  Widget build(BuildContext context) {
    return CommonAppBarWrapper(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "UBTIINC Point",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => setState(() => isMenuOpen = !isMenuOpen),
          ),
        ),
        body: Row(
          children: [
            // ---------- SIDEBAR (HIDE + COLLAPSE) ----------
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: !isMenuOpen
                  ? 0
                  : isCollapsed
                      ? 70
                      : 240,
              curve: Curves.easeInOut,
              child: isMenuOpen ? _buildSidebar() : null,
            ),

            // ---------- MAIN CONTENT ----------
            Expanded(
              child: BackgroundLogo(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 700),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _DashboardCard(
                          title: "Chat AI",
                          icon: Icons.chat_bubble_outline,
                          onTap: () =>
                              Navigator.pushNamed(context, RouteName.chat),
                        ),
                        _DashboardCard(
                          title: "Profile",
                          icon: Icons.person_outline,
                          onTap: () =>
                              Navigator.pushNamed(context, RouteName.profile),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  // ---------------- SIDEBAR WIDGET ----------------
  Widget _buildSidebar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
          )
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 20),

          // Collapse Button
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: Icon(
                isCollapsed ? Icons.arrow_right : Icons.arrow_left,
                size: 24,
              ),
              onPressed: () => setState(() => isCollapsed = !isCollapsed),
            ),
          ),

          const SizedBox(height: 20),

          // Logo / Title
          if (!isCollapsed)
            Text(
              "UBTIINC Point",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),

          const SizedBox(height: 30),

          // Menu items
          _menuTile(
            label: "Chat AI",
            icon: Icons.chat,
            onTap: () => Navigator.pushNamed(context, RouteName.chat),
          ),
          _menuTile(
            label: "Profile",
            icon: Icons.person,
            onTap: () => Navigator.pushNamed(context, RouteName.profile),
          ),

          const Spacer(),

          _menuTile(
            label: "Logout",
            icon: Icons.logout,
            onTap: () => showLogoutDialog(context),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // ---------------- MENU ITEM ----------------
  Widget _menuTile({
    required String label,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        child: Row(
          children: [
            Icon(icon, size: 22),
            if (!isCollapsed) ...[
              const SizedBox(width: 15),
              Text(
                label,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _DashboardCard(
      {super.key,
      required this.title,
      required this.icon,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 260,
          height: 220,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.95),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 18,
                offset: Offset(0, 8),
              )
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 60, color: Theme.of(context).primaryColor),
              const SizedBox(height: 20),
              Text(
                title,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
