import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:e_pocket/pages/dashboard/home_page.dart';
import 'package:e_pocket/pages/dashboard/profile_page.dart';
import 'package:e_pocket/pages/dashboard/transaction_page.dart';
import 'package:e_pocket/pages/dashboard/wallet_page.dart';
import 'package:e_pocket/widgets/profile_widgets/avatar_widget.dart';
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

            IconButton(
              onPressed: () {},
              icon: Icon(Icons.notifications_outlined, size: 30),

              color: AppColors.ink,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.white,
                fixedSize: const Size(48, 48),

                shape: const CircleBorder(
                  side: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
            ),

            const SizedBox(width: 7),

            IconButton(
              onPressed: () {},
              icon: Icon(Icons.person_outlined, size: 30),

              color: AppColors.ink,
              style: IconButton.styleFrom(
                backgroundColor: AppColors.white,
                fixedSize: const Size(48, 48),

                shape: const CircleBorder(
                  side: BorderSide(color: AppColors.border, width: 1),
                ),
              ),
            ),
          ],
        ),
      ),

      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(
              child: SizedBox(
                width: double.infinity,
                height: double.infinity,

                child: Column(
                  crossAxisAlignment: .start,

                  children: [
                    AvatarWidget(
                      avatarSize: 32,
                      avatarIcon: Icons.person_outline,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "User Name",
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(fontSize: 22),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "placeholder@email.com",
                      style: Theme.of(context).textTheme.bodySmall
                          ?.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.home_outlined, size: 30),
              title: const Text("Home"),

              onTap: () {
                goToPage(0);
              },
            ),

            ListTile(
              leading: const Icon(Icons.swap_vert, size: 30),
              title: const Text("Transactions"),

              onTap: () {
                goToPage(1);
              },
            ),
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
