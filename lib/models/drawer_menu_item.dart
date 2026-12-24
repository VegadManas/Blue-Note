/*
 Plain data for the side drawer.
 DrawerMenuItem    -> one row: icon, title, optional value text on the right
                      (like "Public" or "14") and an optional tap action.
 DrawerMenuSection -> a small heading with the rows grouped under it.
 DrawerItemStyle   -> normal rows show a chevron, accent is purple text
                      ("Switch accounts"), danger is red text ("Log out").
 Rows with a trailingText or a non-normal style do not show the chevron.
*/
enum DrawerItemStyle { normal, accent, danger }

class DrawerMenuItem {
  const DrawerMenuItem({
    required this.title,
    required this.iconPath,
    this.trailingText,
    this.style = DrawerItemStyle.normal,
    this.onTap,
  });

  final String title;
  final String iconPath;
  final String? trailingText;
  final DrawerItemStyle style;
  final void Function()? onTap;

  bool get showChevron =>
      trailingText == null && style == DrawerItemStyle.normal;
}

class DrawerMenuSection {
  const DrawerMenuSection({required this.title, required this.items});

  final String title;
  final List<DrawerMenuItem> items;
}
