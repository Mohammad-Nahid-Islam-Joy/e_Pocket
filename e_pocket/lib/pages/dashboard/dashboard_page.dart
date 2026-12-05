import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:e_pocket/pages/dashboard/about_page.dart';
import 'package:e_pocket/pages/dashboard/home_page.dart';
import 'package:e_pocket/pages/dashboard/profile_page.dart';
import 'package:e_pocket/pages/dashboard/transaction_page.dart';
import 'package:e_pocket/pages/dashboard/wallet_page.dart';
import 'package:e_pocket/widgets/profile_widgets/dashboard_app_bar_button.dart';
import 'package:e_pocket/widgets/profile_widgets/dashboard_drawer_header.dart';
import 'package:e_pocket/widgets/profile_widgets/dashboard_drawer_tile.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  static const name = "/dashboard-page";
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final List<Widget> screens = const [
    HomePage(),
    TransactionPage(),
    WalletPage(),
    ProfilePage(),
  ];

  void goToPage(int index) {
    setState(() {
      _currentIndex = index;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,

        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 16),
          child: Builder(
            builder: (context) => IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },

              icon: const Icon(Icons.menu_rounded, size: 30),

              color: AppColors.ink,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.white,
                fixedSize: const Size(44, 44),

                shape: const CircleBorder(
                  side: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
            ),
          ),
        ),

        title: Row(
          children: [
            Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  "Good morning,",
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(fontSize: 12),
                ),

                Text(
                  "User Name",
                  style: Theme.of(context).textTheme.bodyLarge
                      ?.copyWith(fontSize: 18, fontWeight: .bold),
                ),
              ],
            ),

            const Spacer(),

            DashboardAppBarButton(
              btnIcon: Icons.notifications_outlined,
              btnAction: () {},
            ),

            const SizedBox(width: 7),

            DashboardAppBarButton(
              btnIcon: Icons.person_outlined,
              btnAction: () {},
            ),
          ],
        ),
      ),

      drawer: Drawer(
        child: Column(
          children: [
            DashboardDrawerHeader(
              userName: "User Name",
              userEmail: "placeholder@email.com",
            ),

            DashboardDrawerTile(
              currentIndex: _currentIndex,
              onTileTap: () => goToPage(0),
              tileIndex: 0,
              icon: Icons.home_outlined,
              title: 'Home',
            ),

            const SizedBox(height: 7),

            DashboardDrawerTile(
              currentIndex: _currentIndex,
              onTileTap: () => goToPage(1),
              tileIndex: 1,
              icon: Icons.swap_vert,
              title: 'Transactions',
            ),

            const SizedBox(height: 7),

            DashboardDrawerTile(
              currentIndex: _currentIndex,
              onTileTap: () => goToPage(2),
              tileIndex: 2,
              icon: Icons.account_balance_wallet_outlined,
              title: 'Wallets',
            ),

            const SizedBox(height: 7),

            DashboardDrawerTile(
              currentIndex: _currentIndex,
              onTileTap: () => goToPage(3),
              tileIndex: 3,
              icon: Icons.person_outline,
              title: 'Profile & Settings',
            ),

            const Spacer(),

            DashboardDrawerTile(
              currentIndex: _currentIndex,
              onTileTap: () => Navigator.pushNamed(context, AboutPage.name),
              tileIndex: 4,
              icon: Icons.info_outline,
              title: 'About',
            ),

            const SizedBox(height: 20),

            Text(
              "E-Pocket ∙ Take control of your money",
              style: Theme.of(context).textTheme.bodySmall,
            ),

            const SizedBox(height: 50),
          ],
        ),
      ),

      body: screens[_currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        selectedItemColor: AppColors.ink,

        currentIndex: _currentIndex,

        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.swap_vert),
            label: "Transactions",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet_outlined),
            label: "Wallets",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
