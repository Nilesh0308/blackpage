import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyBusinessApp());
}

class MyBusinessApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Startup Platform',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.grey,
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme.apply(bodyColor: Colors.white),
        ),
      ),
      home: BusinessHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BusinessHomePage extends StatefulWidget {
  @override
  State<BusinessHomePage> createState() => _BusinessHomePageState();
}

class _BusinessHomePageState extends State<BusinessHomePage> {
  final List<Map<String, dynamic>> cards = [
    {
      'color': Color(0xFFDBBFE9),
      'title': 'Project Management',
      'downloads': '4.5K',
    },
    {
      'color': Color(0xFFB6EFFB),
      'title': 'Delivery Mobile App',
      'downloads': '200',
    },
    {
      'color': Color(0xFFB8F3C2),
      'title': 'Data Platform',
      'downloads': '20K',
    },
    {
      'color': Color(0xFFD1C1F5),
      'title': 'Business Mobile App',
      'downloads': '10K',
    },
    {
      'color': Color(0xFFEEF7B7),
      'title': 'Business Management Platform',
      'downloads': '200',
    },
  ];

  int _selectedIndex = 1;

  void _onNavTapped(int index) {
    setState(() => _selectedIndex = index);
    // Add navigation logic here if needed
  }

  BoxDecoration _build3DContainerDecoration(Color backgroundColor) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(28),
      gradient: LinearGradient(
        colors: [
          backgroundColor.withOpacity(1),
          backgroundColor.withOpacity(0.9),
        ],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.99),
          offset: Offset(6, 6),
          blurRadius: 12,
        ),
        BoxShadow(
          color: Colors.white.withOpacity(0.5),
          offset: Offset(-6, -6),
          blurRadius: 12,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = 24.0;

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Top AppBar Row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(Icons.menu, color: Colors.white),
                  Row(
                    children: [
                      Icon(Icons.search, color: Colors.white, size: 20),
                      SizedBox(width: 14),
                      CircleAvatar(
                        backgroundColor: Colors.white30,
                        radius: 15,
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Page Content
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 80, 24, 24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Text(
                      'A Complete platform\nfor business and\nStartups',
                      style: GoogleFonts.poppins(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.15,
                      ),
                    ),
                    SizedBox(height: 12),
                    // Avatars Row
                    Row(
                      children: [
                        ...List.generate(
                          3,
                              (i) => Container(
                            margin: EdgeInsets.only(right: 2),
                            child: CircleAvatar(
                              radius: 16,
                              backgroundColor: Colors.white,
                              child: CircleAvatar(
                                radius: 15,
                                backgroundImage:
                                NetworkImage('https://i.pravatar.cc/150?img=${i + 5}'),
                              ),
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(left: 4),
                          child: CircleAvatar(
                            radius: 16,
                            backgroundColor: Colors.white,
                            child: Text(
                              '+2',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Rating badge
                    Container(
                      margin: const EdgeInsets.only(top: 15),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(19),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '4.5',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(width: 3),
                          Icon(Icons.star, color: Colors.yellow, size: 17),
                          SizedBox(width: 6),
                          Text(
                            'Rating',
                            style: TextStyle(fontSize: 14, color: Colors.white54),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    // Grid Cards
                    Container(
                      height: 600,
                      child: GridView.count(
                        crossAxisCount: 2,
                        mainAxisSpacing: 18,
                        crossAxisSpacing: 18,
                        childAspectRatio: 1.12,
                        physics: AlwaysScrollableScrollPhysics(),
                        children: List.generate(cards.length, (i) {
                          return Container(
                            decoration: _build3DContainerDecoration(cards[i]['color']),
                            child: Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(18.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        cards[i]['title'],
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black87,
                                        ),
                                      ),
                                      SizedBox(height: 7),
                                      Text(
                                        "${cards[i]['downloads']} Downloads",
                                        style: TextStyle(fontSize: 10, color: Colors.black54),
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  right: 10,
                                  bottom: 10,
                                  child: CircleAvatar(
                                    backgroundColor: Colors.black,
                                    radius: 19,
                                    child: Icon(Icons.north_east,
                                        color: Colors.white, size: 22),
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _CustomBottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: _onNavTapped,
        deviceWidth: deviceWidth,
        horizontalPadding: horizontalPadding,
      ),
    );
  }
}

class _CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTap;
  final double deviceWidth;
  final double horizontalPadding;

  const _CustomBottomNavBar({
    Key? key,
    required this.selectedIndex,
    required this.onTap,
    required this.deviceWidth,
    required this.horizontalPadding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final center = deviceWidth / 2;
    final iconSidePadding = horizontalPadding + 60;
    final greyColor = Colors.black; // Layer color

    Widget circleIcon({
      required IconData icon,
      required bool selected,
      required VoidCallback onTap,
      double size = 29,
      double radius = 45,
      Color? selectedColor,
      Color unselectedColor = Colors.white,
      Color? bgColor,
    }) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: radius,
          height: radius,
          decoration: BoxDecoration(
            color: selected ? Colors.black : (bgColor ?? greyColor),
            shape: BoxShape.circle,
            boxShadow: selected
                ? [
              BoxShadow(
                color: Colors.black.withOpacity(0.13),
                blurRadius: 50,
                offset: Offset(0, 4),
              ),
            ]
                : [],
          ),
          child: Center(
            child: Icon(
              icon,
              size: size,
              color: selected ? Colors.white : unselectedColor,
            ),
          ),
        ),
      );
    }

    return SizedBox(
      height: 0,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Layer 1: Main curved background
          Positioned.fill(
            child: CustomPaint(
              painter: _NavBarPainter(),
            ),
          ),
          // Layer 2: Modified ellipse custom shape (instead of simple oval)
          Positioned(
            bottom: 5,
            left: deviceWidth * 0.17,
            child: SizedBox(
              width: deviceWidth * 0.66,
              height: 130,
              child: CustomPaint(
                painter: _ModifiedNavBarEllipsePainter(),
              ),
            ),
          ),
          // Central floating icon (Home)
          Positioned(
            bottom: 20,
            left: center - 32,
            child: circleIcon(
              icon: Icons.home_filled,
              selected: selectedIndex == 1,
              onTap: () => onTap(1),
              size: 36,
              radius: 64,
            ),
          ),
          // Bottom left icon
          Positioned(
            bottom: 22,
            left: center -125,
            child: circleIcon(
              icon: Icons.wallet_giftcard,
              selected: selectedIndex == 0,
              onTap: () => onTap(0),
              radius: 44,
              size: 29,
            ),
          ),
          // Bottom right icon
          Positioned(
            bottom: 22,
            right: center -125,
            child: circleIcon(
              icon: Icons.person,
              selected: selectedIndex == 2,
              onTap: () => onTap(2),
              radius: 44,
              size: 29,
            ),
          ),
          // Top center floating icon (Groups)
          Positioned(
            bottom:105,
            left: center - 22,
            child: circleIcon(
              icon: Icons.groups,
              selected: false,
              onTap: () {},
              size: 22,
              radius: 44,
              unselectedColor: Colors.white,
              bgColor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

// Curved layer painter
class _NavBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withOpacity(0.92)
      ..style = PaintingStyle.fill;

    double curveHeight = 80;
    double curveWidth = 100;
    double center = size.width / 2;

    Path path = Path();
    path.moveTo(0, curveHeight);
    path.lineTo(center - curveWidth / 2, curveHeight);
    path.quadraticBezierTo(center - curveWidth / 3, 4, center, 4);
    path.quadraticBezierTo(center + curveWidth / 3, 4, center + curveWidth / 2, curveHeight);
    path.lineTo(size.width, curveHeight);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_NavBarPainter oldDelegate) => false;
}

// Modified ellipse shape using Path (custom curve)
class _ModifiedNavBarEllipsePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintLight = Paint()
      ..color = Colors.black.withOpacity(0.34)
      ..style = PaintingStyle.fill;

    final paintDark = Paint()
      ..color = Colors.black.withOpacity(0.34)
      ..style = PaintingStyle.fill;

    Path bigSemiCircle = Path();
    bigSemiCircle.moveTo(0, size.height * 0.8);
    bigSemiCircle.arcToPoint(
      Offset(size.width, size.height * 0.8),
      radius: Radius.circular(size.width / 2),
      clockwise: true,
    );
    bigSemiCircle.lineTo(size.width, size.height);
    bigSemiCircle.lineTo(0, size.height);
    bigSemiCircle.close();

    canvas.drawPath(bigSemiCircle, paintLight);

    // Smaller semicircle inside:
    final double inset = size.width * 0.20; // adjust inset for size of inner ellipse
    final double heightInset = size.height * 0.05; // vertical inset

    Path smallSemiCircle = Path();
    smallSemiCircle.moveTo(inset, size.height * 0.8 + heightInset);
    smallSemiCircle.arcToPoint(
      Offset(size.width - inset, size.height * 0.9 + heightInset),
      radius: Radius.circular((size.width - 2 * inset) / 2),
      clockwise: true,
    );
    smallSemiCircle.lineTo(size.width - inset, size.height);
    smallSemiCircle.lineTo(inset, size.height);
    smallSemiCircle.close();

    canvas.drawPath(smallSemiCircle, paintDark);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
