import '../../constants/exports.dart';

class ForgotScreen extends StatelessWidget {
  const ForgotScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child:
                "Email us: 4nons@4nons.mart to reset your password!".text.white
                    .fontFamily(bold)
                    .size(24)
                    .makeCentered(),
          ),
        ],
      ),
    );
  }
}
