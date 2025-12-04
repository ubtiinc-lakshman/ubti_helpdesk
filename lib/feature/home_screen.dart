import 'package:flutter/material.dart';
import 'package:ubti_helpdesk/common/widget/common_appbar.dart';
import 'package:ubti_helpdesk/feature/profile/logout_popup.dart';

import '../common/widget/responsive_layout.dart';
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
    final isMobile = Responsive.isMobile(context);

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
          leading: isMobile
              ? Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () => Scaffold.of(context).openDrawer(),
                  ),
                )
              : IconButton(
                  icon: const Icon(Icons.menu),
            onPressed: () => setState(() => isMenuOpen = !isMenuOpen),
          ),
        ),
        drawer: Drawer(child: _buildSidebar()),
        body: isMobile ? _buildMobileLayout(context) : _buildWebLayout(context),
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Center(
      child: Scaffold(
        drawer: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: isMenuOpen ? (isCollapsed ? 70 : 240) : 0,
          child: isMenuOpen ? _buildSidebar() : null,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: BackgroundLogo(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _DashboardCard(
                        title: "Chat AI",
                        icon: Icons.chat_bubble_outline,
                        onTap: () =>
                            Navigator.pushNamed(context, RouteName.chat),
                      ),
                      const SizedBox(height: 20),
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
          ],
        ),
      ),
    );
  }

  Widget _buildWebLayout(BuildContext context) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          width: isMenuOpen ? (isCollapsed ? 70 : 240) : 0,
          child: isMenuOpen ? _buildSidebar() : null,
        ),
        Expanded(
          child: BackgroundLogo(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _DashboardCard(
                      title: "Chat AI",
                      icon: Icons.chat_bubble_outline,
                      onTap: () => Navigator.pushNamed(context, RouteName.chat),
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
          SizedBox(height: 20),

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

          SizedBox(height: 20),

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

          SizedBox(height: 30),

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

          Spacer(),

          _menuTile(
            label: "Logout",
            icon: Icons.logout,
            onTap: () => showLogoutDialog(context),
          ),

          SizedBox(height: 20),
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
              SizedBox(width: 15),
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
