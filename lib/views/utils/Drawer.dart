import 'package:flutter/material.dart';

class CustomBottomDrawer extends StatelessWidget {
  final String selectedPage;
  final Function(String) onDrawerItemTap;

  const CustomBottomDrawer({
    Key? key,
    required this.selectedPage,
    required this.onDrawerItemTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          Container(
            color: Colors.grey[200],
            child: Column(
              children: <Widget>[
                buildDrawerItem(
                    'Page Three', Icons.message, 'Page Three', selectedPage, onDrawerItemTap),
                buildDrawerItem(
                    'Profile', Icons.account_circle, 'Profile', selectedPage, onDrawerItemTap),
                buildDrawerItem('Second Page', Icons.settings, 'Second Page', selectedPage,
                    onDrawerItemTap),
                buildDrawerItem('Data Table 2', Icons.settings, 'Data Table 2', selectedPage,
                    onDrawerItemTap),
                buildDrawerItem(
                    'Log Out', Icons.exit_to_app, 'Log Out', selectedPage, onDrawerItemTap),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDrawerItem(String title, IconData iconData, String itemKey, String selectedPage,
      Function(String) onTap) {
    return ListTile(
      leading: Icon(iconData),
      title: Text(title),
      onTap: () {
        onTap(itemKey);
      },
      selected: selectedPage == itemKey,
    );
  }
}
