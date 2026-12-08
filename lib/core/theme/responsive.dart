class Responsive {
  static int gridColumns(double width) =>
      width < 600 ? 3 : (width < 900 ? 4 : 6);
  static const double maxContentWidth = 800;
}
