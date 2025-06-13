import 'package:sellerside_mart_app/constants/exports.dart';


Widget loginTextFieldWidget(BuildContext context) {
  final formKey = GlobalKey<FormState>();
  final controller = Get.put(LoginController());

  return Form(
    key: formKey,
    child:
        Column(
              children: [
                TextFormField(
                  controller: controller.emailController,
                  validator: (value) {
                    final emailRegex = RegExp(
                      r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
                    );
                    if (value == null || value.isEmpty) {
                      return "Please enter email address";
                    } else if (!emailRegex.hasMatch(value)) {
                      return "Please enter valid email address!";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.only(top: 12.5),
                    prefixIcon: Icon(Icons.email, color: indigoColor),
                    hintText: "Email",
                    hintStyle: TextStyle(
                      color: indigoColor,
                      fontFamily: regular,
                    ),
                    border: InputBorder.none,
                  ),
                ),
                5.heightBox,
                Divider(color: Colors.grey[300], indent: 10, endIndent: 10),
                5.heightBox,
                Obx(
                  () => TextFormField(
                    controller: controller.passwordController,
                    obscureText: controller.obsText.value,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter password";
                      } else if (value.length < 8) {
                        return "Password must be at least 8 characters";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(top: 12.5),
                      prefixIcon: Icon(Icons.lock, color: indigoColor),
                      suffixIcon: Icon(
                        Icons.visibility,
                        color:
                            controller.obsText.value
                                ? Colors.grey
                                : Colors.blue,
                      ).onTap(() {
                        controller.obsText.value = !controller.obsText.value;
                      }),
                      hintText: "********",
                      hintStyle: TextStyle(
                        color: indigoColor,
                        fontFamily: regular,
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
                Divider(color: Colors.grey[300], indent: 10, endIndent: 10),
                5.heightBox,
                Padding(
                  padding: const EdgeInsets.only(right: 8.5),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: SemiBoldText(
                      text: forgotPassword,
                      textColor: tealColor,
                    ).onTap(() {
                      Get.to(() => ForgotScreen());
                    }),
                  ),
                ),
                20.heightBox,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Obx(
                    () => MyButton(
                      borderRadius: BorderRadius.circular(12.5),
                      elevation: 1.0,
                      buttonName:
                          controller.isLoading.value
                              ? "Logging in..."
                              : "Login",
                      padding: EdgeInsets.all(10),
                      width: double.infinity,
                      buttonColor: indigoColor,
                      style: TextStyle(color: whiteColor, fontFamily: bold),
                      onTap: () {
                        if (formKey.currentState != null &&
                            formKey.currentState!.validate()) {
                          controller.login(context);
                        } else {
                          Get.snackbar("Error", "Please check your fields");
                        }
                      },
                    ),
                  ),
                ),
              ],
            ).box.white
            .padding(EdgeInsets.all(8))
            .margin(EdgeInsets.symmetric(horizontal: 8))
            .customRounded(BorderRadius.circular(12.5))
            .outerShadowMd
            .make(),
  );
}
