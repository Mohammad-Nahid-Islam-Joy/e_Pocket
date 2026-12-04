import 'package:e_pocket/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  static const name = "/dashboard-page";
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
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

      drawer: Drawer(),

      body: Center(child: Text("home_page")),

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
        ],
      ),
    );
  }
}
