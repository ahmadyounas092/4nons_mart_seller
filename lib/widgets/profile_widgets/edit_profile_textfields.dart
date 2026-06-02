import '../../constants/exports.dart';

final GlobalKey<FormState> formKey = GlobalKey<FormState>();

Widget editProfileTextfields(BuildContext context) {
  final controller = Get.find<ProfileController>();

  return Form(
    key: formKey,
    child: Column(
      children: [
        // Username Text Field
        TextFormField(
          controller: controller.userNameController,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Please enter a vendor name";
            } else if (value.length < 8) {
              return "Vendor name must be at least 8 characters long";
            }
            return null;
          },
          style: TextStyle(color: whiteColor, fontFamily: semibold),
          cursorColor: whiteColor,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade400, width: 1.5),
            ),
            label: SemiBoldText(text: "Username"),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: whiteColor, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: whiteColor, width: 1.5),
            ),
            hintText: "e.g vendor name",
            hintStyle: TextStyle(color: lightGrey),
          ),
        ),
        15.heightBox,

        // Change Password Section
        Align(
          alignment: Alignment.centerLeft,
          child: BoldText(text: "Change your password"),
        ),
        7.5.heightBox,

        // Old Password
        TextFormField(
          controller: controller.oldPassController,
          obscureText: true,
          validator: (value) {
            if (value != null && value.isNotEmpty && value.length < 8) {
              return "Old password must be at least 8 characters";
            }
            return null;
          },
          style: TextStyle(color: whiteColor, fontFamily: semibold),
          cursorColor: whiteColor,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade400, width: 1.5),
            ),
            label: SemiBoldText(text: "Enter old password"),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: whiteColor, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: whiteColor, width: 1.5),
            ),
            hintText: "********",
            hintStyle: TextStyle(color: lightGrey),
          ),
        ),
        15.heightBox,

        // New Password
        TextFormField(
          controller: controller.newPassController,
          obscureText: true,
          validator: (value) {
            if (value != null && value.isNotEmpty && value.length < 8) {
              return "New password must be at least 8 characters";
            }
            return null;
          },
          style: TextStyle(color: whiteColor, fontFamily: semibold),
          cursorColor: whiteColor,
          decoration: InputDecoration(
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade400, width: 1.5),
            ),
            label: SemiBoldText(text: "Enter New Password"),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: whiteColor, width: 1.5),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: whiteColor, width: 1.5),
            ),
            hintText: "New Password",
            hintStyle: TextStyle(color: lightGrey),
          ),
        ),
        20.heightBox,

        // Save Button
        Obx(
          () =>
              controller.isLoading.value
                  ? CircularProgressIndicator(color: whiteColor)
                  : MyButton(
                    buttonName: "Save",
                    style: TextStyle(
                      color: whiteColor,
                      fontFamily: bold,
                      fontSize: 16,
                    ),
                    padding: EdgeInsets.all(12),
                    width: double.infinity,
                    buttonColor: green,
                    borderRadius: BorderRadius.circular(12.5),
                    onTap: () async {
                      if (formKey.currentState != null &&
                          formKey.currentState!.validate()) {
                        controller.isLoading.value = true;

                        try {
                          // Upload image if a new one is selected
                          if (controller.profileImagePath.value.isNotEmpty) {
                            await controller.uploadImage();
                          } else {
                            controller.profileImageLink =
                                controller.snapshotData["imageUrl"];
                          }

                          // Change password only if both old and new are provided
                          if (controller.oldPassController.text.isNotEmpty &&
                              controller.newPassController.text.isNotEmpty) {
                            await controller.changeAuthPassword(
                              oldPassword: controller.oldPassController.text,
                              newPassword: controller.newPassController.text,
                            );
                          }

                          // Update profile
                          await controller.updateProfile(
                            name: controller.userNameController.text,
                            // Only update password if new password is provided; otherwise, don't send the password field.
                            password:
                                controller.newPassController.text.isNotEmpty
                                    ? controller.newPassController.text
                                    : null,
                            imageUrl: controller.profileImageLink,
                          );

                          if (context.mounted) {
                            VxToast.show(
                              context,
                              msg: "Profile updated successfully",
                            );
                          }

                          controller.oldPassController.clear();
                          controller.newPassController.clear();
                        } catch (e) {
                          Get.snackbar(
                            "Error",
                            e.toString(),
                            backgroundColor: red,
                            colorText: whiteColor,
                          );
                        } finally {
                          controller.isLoading.value = false;
                        }
                      } else {
                        Get.snackbar("Error", "Please check your fields");
                      }
                    },
                  ),
        ),
      ],
    ),
  );
}
