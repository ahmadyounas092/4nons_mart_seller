import '../../constants/exports.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: purpleColor,
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: SafeArea(
          child: Center(
            // Ensuring centered content
            child:
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    RegularText(text: welcome, textSize: 18),
                    15.heightBox,
                    Image.asset(icLogo, height: 70, width: 70).box
                        .border(color: whiteColor, width: 1)
                        .padding(const EdgeInsets.all(8))
                        .rounded
                        .make(),
                    10.heightBox,
                    BoldText(text: appname, textSize: 18),
                    55.heightBox,
                    RegularText(text: "Login to your account"),
                    10.heightBox,
                    loginTextFieldWidget(context), // Ensure this function exists
                    10.heightBox,
                    RegularText(text: anyProblem, textColor: lightGrey),
                    150.heightBox,
                    Align(
                      alignment: Alignment.center,
                      child: BoldText(text: credit, textColor: tealColor),
                    ),
                  ],
                ).box.margin(const EdgeInsets.all(12)).make(),
          ),
        ),
      ),
    );
  }
}
