import '../../../constants/exports.dart';

class ProductDetailsScreen extends StatelessWidget {
  final dynamic data;

  const ProductDetailsScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.arrow_back, color: fontGrey).onTap(() {
          Get.back();
        }),
        title: BoldText(text: "${data["p_name"]}", textColor: fontGrey),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: VxSwiper.builder(
                aspectRatio: 16 / 9,
                viewportFraction: 1.0,
                autoPlay: true,
                autoPlayAnimationDuration: const Duration(seconds: 1),
                autoPlayInterval: const Duration(seconds: 6),
                height: 300,
                itemCount: data["p_imgs"].length,
                itemBuilder: (context, index) {
                  return Image.network(
                        data["p_imgs"][index],
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ).box
                      .customRounded(BorderRadius.circular(12.5))
                      .margin(EdgeInsets.symmetric(horizontal: 12))
                      .clip(Clip.antiAlias)
                      .make();
                },
              ),
            ),
            7.5.heightBox,
            // title and details of the product
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child:
                  "${data["p_name"]}".text
                      .size(18)
                      .color(darkGrey)
                      .fontFamily(bold)
                      .make(),
            ),
            10.heightBox,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  BoldText(
                    text: "${data["p_category"]}",
                    textColor: fontGrey,
                    textSize: 16,
                  ),
                  15.widthBox,
                  RegularText(
                    text: "${data["p_subcategory"]}",
                    textColor: fontGrey,
                    textSize: 16,
                  ),
                ],
              ),
            ),
            5.heightBox,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: VxRating(
                onRatingUpdate: (value) {},
                isSelectable: false,
                value: double.parse(data["p_rating"]),
                normalColor: textfieldGrey,
                selectionColor: golden,
                count: 5,
                maxRating: 5,
                size: 22.5,
                stepInt: true,
              ),
            ),
            5.heightBox,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child:
                  "${data["p_price"]}".numCurrency.text
                      .color(indigoColor)
                      .fontFamily(bold)
                      .size(18)
                      .make(),
            ),
            15.heightBox,
            colorSectionWidget(data),
            10.heightBox,
            descriptionSectionWidget(data),
          ],
        ),
      ),
    );
  }
}
