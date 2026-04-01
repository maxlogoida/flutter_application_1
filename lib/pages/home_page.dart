import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          width: 375,
          height: 812,
          clipBehavior: Clip.antiAlias,
          decoration: const BoxDecoration(color: Colors.white),
          child: Stack(
            children: [
              Positioned(
                left: 22,
                top: 56,
                child: const Text(
                  'TO DO LIST',
                  style: TextStyle(
                    color: Color(0xFFF79E89),
                    fontSize: 18,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              Positioned(
                left: 325,
                top: 42,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/profile');
                  },
                  child: const Icon(
                    Icons.person,
                    color: Colors.black,
                    size: 42,
                  ),
                ),
              ),

              Positioned(
                left: 22,
                top: 106,
                child: const Text(
                  'LIST OF TODO',
                  style: TextStyle(
                    color: Color(0xFFF76C6A),
                    fontSize: 26,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),

              Positioned(
                left: 0,
                top: 166,
                right: 0,
                bottom: 0,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(left: 24, bottom: 140),
                  child: Column(
                    children: [
                      _buildManualCard(
                        context: context,
                        title: 'Design Logo',
                        description: 'Make logo for the mini project',
                        color: const Color(0xFFF76C6A),
                      ),
                    ],
                  ),
                ),
              ),

              Positioned(
                left: 285,
                top: 620,
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, '/add');
                  },
                  child: PlusCircle(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildManualCard({
    required BuildContext context,
    required String title,
    required String description,
    required Color color,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/detail');
      },
      child: Container(
        width: 327,
        height: 105,
        margin: const EdgeInsets.only(bottom: 20),
        decoration: ShapeDecoration(
          color: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 16,
              top: 14,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontFamily: 'Montserrat',
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            Positioned(
              right: 16,
              top: 14,
              child: const Icon(
                Icons.access_time,
                color: Colors.white,
                size: 18,
              ),
            ),
            Positioned(
              left: 16,
              top: 42,
              child: SizedBox(
                width: 250,
                child: Text(
                  description,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontFamily: 'Montserrat',
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PlusCircle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62,
      height: 62,
      decoration: const ShapeDecoration(
        color: Color(0xFFF76C6A),
        shape: CircleBorder(),
        shadows: [
          BoxShadow(
            color: Color(0x3F000000),
            blurRadius: 4,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: const Icon(Icons.add, color: Colors.white, size: 48),
    );
  }
}
