import '../../../constants/exports.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      appBar: appBarWidget("Home"),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              headerWidget(),
              10.heightBox,
              Divider(indent: 10, endIndent: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: BoldText(
                  text: "All Products",
                  textSize: 16,
                  textColor: fontGrey,
                ),
              ),
              20.heightBox,
              popularProductsWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
