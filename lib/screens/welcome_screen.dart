import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            // gradient: LinearGradient(
            //   begin: Alignment.topLeft,
            //   end: Alignment.bottomRight,
            //   colors: [Color(0xFF4FC3F7), Color(0xFF29B6F6)],
            // ),
            color: Color.fromARGB(255, 226, 218, 218)),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Column(
              children: [
                const Spacer(flex: 2),

                // Card with plants
                Center(
                  child: Image.asset(
                    "assets/images/root.jpg",
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const Spacer(flex: 2),

                // Buttons
                Column(
                  children: [
                    _buildButton(
                      context,
                      'Login',
                      true,
                      () => Navigator.pushNamed(context, '/login'),
                    ),
                    const SizedBox(height: 16),
                    _buildButton(
                      context,
                      'Register',
                      false,
                      () => Navigator.pushNamed(context, '/register'),
                    ),
                    const SizedBox(height: 24),
                    GestureDetector(
                      onTap: () {
                        // Guest mode action
                      },
                      child: const Text(
                        'Continue as a guest',
                        style: TextStyle(
                          color: Color.fromARGB(255, 29, 28, 28),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          decorationColor: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),

                const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // static Widget _buildPlantPot(Color potColor, double width, double height) {
  //   return Column(
  //     mainAxisSize: MainAxisSize.min,
  //     children: [
  //       // Plant leaves
  //       Container(
  //         width: width * 0.8,
  //         height: height * 0.6,
  //         decoration: BoxDecoration(
  //           color: const Color(0xFF4CAF50),
  //           borderRadius: BorderRadius.circular(40),
  //         ),
  //         child: CustomPaint(
  //           painter: PlantPainter(),
  //         ),
  //       ),
  //       // Pot
  //       Container(
  //         width: width,
  //         height: height * 0.4,
  //         decoration: BoxDecoration(
  //           color: potColor,
  //           borderRadius: const BorderRadius.only(
  //             bottomLeft: Radius.circular(12),
  //             bottomRight: Radius.circular(12),
  //           ),
  //           border: Border.all(
  //             color: Colors.black.withOpacity(0.1),
  //             width: 2,
  //           ),
  //         ),
  //       ),
  //     ],
  //   );
  // }

  static Widget _buildButton(
      BuildContext context, String text, bool isPrimary, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: isPrimary ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isPrimary ? const Color(0xFF1E1E1E) : Colors.white,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: isPrimary ? Colors.white : const Color(0xFF1E1E1E),
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class PlantPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF66BB6A)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(size.width / 2, size.height);
    path.quadraticBezierTo(
      size.width * 0.3,
      size.height * 0.5,
      size.width * 0.2,
      size.height * 0.2,
    );
    path.lineTo(size.width * 0.5, size.height);

    final path2 = Path();
    path2.moveTo(size.width / 2, size.height);
    path2.quadraticBezierTo(
      size.width * 0.7,
      size.height * 0.5,
      size.width * 0.8,
      size.height * 0.2,
    );
    path2.lineTo(size.width * 0.5, size.height);

    canvas.drawPath(path, paint);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
