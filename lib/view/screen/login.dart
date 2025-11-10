import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tqyim_app/constant/color.dart';
import 'package:tqyim_app/controoler/login_controller.dart';
import 'package:tqyim_app/data/model/anne_model.dart';
import 'package:tqyim_app/data/model/dossei_model.dart';
import 'package:tqyim_app/data/model/user_model.dart';
import 'package:tqyim_app/fonctions/alertexitapp.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(LoginController());
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        elevation: 0,
        backgroundColor: AppColor.background,
        centerTitle: true,
        title: Obx(
          () => AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: controller.connect.value == false ? AppColor.redColor.withOpacity(0.1) : Colors.green.withOpacity(0.1),
              border: Border.all(
                color: controller.connect.value == false ? AppColor.redColor : Colors.green,
                width: 2,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: controller.connect.value == false ? AppColor.redColor : Colors.green,
                    boxShadow: [
                      BoxShadow(
                        color: (controller.connect.value == false ? AppColor.redColor : Colors.green).withOpacity(0.5),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  controller.connect.value == false ? 'غير متصل' : 'متصل',
                  style: TextStyle(
                    color: controller.connect.value == false ? AppColor.redColor : Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: AppColor.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () => controller.prameterrouter(),
              icon: Icon(Icons.settings_rounded, color: AppColor.primaryColor, size: 26),
            ),
          ),
        ],
      ),
      body: GetBuilder<LoginController>(builder: (controller) {
        return WillPopScope(
          onWillPop: alertExitApp,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: controller.formState,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Connection Status Indicator

                      const SizedBox(height: 40),

                      // Welcome Icon/Logo
                      ClipRRect(
                        borderRadius: BorderRadius.circular(60),
                        child: Image.asset(
                          'assets/zaka.jpg',
                          width: Get.width * 0.5,
                          height: Get.width * 0.5,
                        ),
                      ),
                      const SizedBox(height: 40),

                      // // Dossier Dropdown (migrated to DropdownMenu)
                      // _buildDropdownCard(
                      //   child: DropdownMenu<DossierModel>(
                      //     initialSelection: controller.dossiesselcted,
                      //     dropdownMenuEntries: controller.dossierModels
                      //         .map((item) => DropdownMenuEntry<DossierModel>(
                      //               value: item,
                      //               label: '${item.dosNo} : ${item.dosNom}',
                      //             ))
                      //         .toList(),
                      //     onSelected: (DossierModel? item) async {
                      //       if (item == null) return;
                      //       controller.dossiesselcted = item;
                      //       controller.base = item.dosBdd;
                      //       await controller.getAnne(item.dosBdd!);
                      //       await controller.getuser(item);
                      //     },
                      //   ),
                      // ),
                      // const SizedBox(height: 16),

                      // // Anne Dropdown (migrated to DropdownMenu)
                      // _buildDropdownCard(
                      //   child: DropdownMenu<AnneModel>(
                      //     initialSelection: controller.anneselcted,
                      //     dropdownMenuEntries: controller.annes
                      //         .map((a) => DropdownMenuEntry<AnneModel>(value: a, label: '${a.aNEDEB} - ${a.aNEFIN}'))
                      //         .toList(),
                      //     onSelected: (AnneModel? value) {
                      //       if (value == null) return;
                      //       controller.anneselcted = value;
                      //       controller.update();
                      //     },
                      //   ),
                      // ),
                      // const SizedBox(height: 16),

                      // // User Dropdown (migrated to DropdownMenu)
                      // _buildDropdownCard(
                      //   child: DropdownMenu<User>(
                      //     initialSelection: controller.userselcted,
                      //     dropdownMenuEntries:
                      //         controller.users.map((u) => DropdownMenuEntry<User>(value: u, label: u.userName ?? '')).toList(),
                      //     onSelected: (User? value) {
                      //       if (value == null) return;
                      //       controller.userselcted = value;
                      //     },
                      //   ),
                      // ),
                      // const SizedBox(height: 16),
                      // ملف (Dossier)
                      // _buildDropdownCard(
                      //   child: DropdownMenu<DossierModel>(
                      //     width: double.infinity,
                      //     menuStyle: MenuStyle(
                      //       maximumSize: WidgetStatePropertyAll(Size(Get.width - 50, Get.height / 2)),
                      //       backgroundColor: WidgetStatePropertyAll(AppColor.white),
                      //       elevation: const WidgetStatePropertyAll(8),
                      //       shape: WidgetStatePropertyAll(
                      //         RoundedRectangleBorder(
                      //             side: BorderSide(color: AppColor.primaryColor), borderRadius: BorderRadius.circular(12)),
                      //       ),
                      //     ),
                      //     inputDecorationTheme: InputDecorationTheme(
                      //       suffixIconColor: AppColor.primaryColor,
                      //       filled: true,
                      //       fillColor: AppColor.white,
                      //       border: InputBorder.none,
                      //       enabledBorder: InputBorder.none,
                      //       focusedBorder: InputBorder.none,
                      //       contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
                      //     ),
                      //     hintText: "إختر الملف",
                      //     textStyle: TextStyle(color: AppColor.primaryColor.withOpacity(0.9), fontSize: 16, fontWeight: FontWeight.w600),
                      //     dropdownMenuEntries: controller.dossierModels
                      //         .map((item) => DropdownMenuEntry<DossierModel>(
                      //               value: item,
                      //               label: '${item.dosNo} : ${item.dosNom}',
                      //             ))
                      //         .toList(),
                      //     onSelected: (item) async {
                      //       if (item != null) {
                      //         controller.dossiesselcted = item;
                      //         controller.base = item.dosBdd;
                      //         await controller.myServices.sharedPreferences.setString('BaseData', item.dosBdd!);

                      //         await controller.getAnne(item.dosBdd!);
                      //         await controller.getuser(item);
                      //       }
                      //     },
                      //   ),
                      // ),

                      const SizedBox(height: 16),

// الموسم (Année)
                      ModernDropdownCard(
                        icon: Icons.work_rounded,
                        hint: "إختر الملف",
                        value: controller.dossiesselcted,
                        items: controller.dossierModels.map((item) {
                          return DropdownMenuItem<DossierModel>(
                            value: item,
                            child: Text(
                              '${item.dosNo} : ${item.dosNom}',
                              style: const TextStyle(
                                color: AppColor.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (item) async {
                          if (item != null) {
                            controller.dossiesselcted = item;
                            controller.update();
                          }
                          if (item != null) {
                            controller.dossiesselcted = item;
                            controller.base = item.dosBdd;
                            await controller.myServices.sharedPreferences.setString('BaseData', item.dosBdd!);

                            await controller.getAnne(item.dosBdd!);
                            await controller.getuser(item);
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                      ModernDropdownCard(
                        icon: Icons.work_rounded,
                        hint: 'اختر الوظيفة',
                        value: controller.anneselcted,
                        items: controller.annes.map((item) {
                          return DropdownMenuItem<AnneModel>(
                            value: item,
                            child: Text(
                              "${item.aNEDEB} - ${item.aNEFIN}" ?? '',
                              style: const TextStyle(
                                color: AppColor.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (item) {
                          if (item != null) {
                            controller.anneselcted = item;
                            controller.update();
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                      ModernDropdownCard(
                        icon: Icons.work_rounded,
                        hint: 'إختر المستخدم',
                        value: controller.userselcted,
                        items: controller.users.map((item) {
                          return DropdownMenuItem<User>(
                            value: item,
                            child: Text(
                              "${item.userName}" ?? '',
                              style: const TextStyle(
                                color: AppColor.black,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }).toList(),
                        onChanged: (item) {
                          if (item != null) {
                            controller.userselcted = item;
                            controller.update();
                          }
                        },
                      ),
                      const SizedBox(height: 16),
//                       _buildDropdownCard(
//                         child: DropdownMenu<AnneModel>(
//                           width: double.infinity,
//                           menuStyle: MenuStyle(
//                             maximumSize: WidgetStatePropertyAll(Size(Get.width - 50, Get.height / 2)),
//                             backgroundColor: WidgetStatePropertyAll(AppColor.white),
//                             elevation: const WidgetStatePropertyAll(8),
//                             shape: WidgetStatePropertyAll(
//                               RoundedRectangleBorder(
//                                   side: BorderSide(color: AppColor.primaryColor), borderRadius: BorderRadius.circular(12)),
//                             ),
//                           ),
//                           inputDecorationTheme: InputDecorationTheme(
//                             suffixIconColor: AppColor.primaryColor,
//                             filled: true,
//                             fillColor: AppColor.white,
//                             border: InputBorder.none,
//                             enabledBorder: InputBorder.none,
//                             focusedBorder: InputBorder.none,
//                             contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
//                           ),
//                           hintText: 'إختر الموسم',
//                           textStyle: TextStyle(color: AppColor.primaryColor.withOpacity(0.9), fontSize: 16, fontWeight: FontWeight.w600),
//                           dropdownMenuEntries: controller.annes
//                               .map((item) => DropdownMenuEntry<AnneModel>(
//                                     value: item,
//                                     label: '${item.aNEDEB} - ${item.aNEFIN}',
//                                   ))
//                               .toList(),
//                           onSelected: (item) {
//                             if (item != null) {
//                               controller.anneselcted = item;
//                               controller.update();
//                             }
//                           },
//                         ),
//                       ),

//                       const SizedBox(height: 16),

// // المستخدم (User)
//                       _buildDropdownCard(
//                         child: DropdownMenu<User>(
//                           width: double.infinity,
//                           menuStyle: MenuStyle(
//                             maximumSize: WidgetStatePropertyAll(Size(Get.width - 50, Get.height / 2)),
//                             backgroundColor: WidgetStatePropertyAll(AppColor.white),
//                             elevation: const WidgetStatePropertyAll(8),
//                             shape: WidgetStatePropertyAll(
//                               RoundedRectangleBorder(
//                                   side: BorderSide(color: AppColor.primaryColor), borderRadius: BorderRadius.circular(12)),
//                             ),
//                           ),
//                           inputDecorationTheme: InputDecorationTheme(
//                             suffixIconColor: AppColor.primaryColor,
//                             filled: true,
//                             fillColor: AppColor.white,
//                             border: InputBorder.none,
//                             enabledBorder: InputBorder.none,
//                             focusedBorder: InputBorder.none,
//                             contentPadding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
//                           ),
//                           hintText: 'إختر المستخدم',
//                           textStyle: TextStyle(color: AppColor.primaryColor.withOpacity(0.9), fontSize: 16, fontWeight: FontWeight.w600),
//                           dropdownMenuEntries: controller.users
//                               .map((item) => DropdownMenuEntry<User>(
//                                     value: item,
//                                     label: item.userName ?? '',
//                                   ))
//                               .toList(),
//                           onSelected: (item) {
//                             if (item != null) {
//                               controller.userselcted = item;
//                             }
//                           },
//                         ),
//                       ),

                      // Password Field
                      const SizedBox(height: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: AppColor.primaryColor.withOpacity(0.08),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: TextFormField(
                          controller: controller.paseword,
                          obscureText: controller.obscureText,
                          style: const TextStyle(
                            color: AppColor.black,
                            fontFamily: "Nunito",
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          onChanged: (value) {
                            controller.update();
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'يجب إدخال كلمة المرور';
                            } else if (controller.userselcted != null) {
                              if (!controller.chekPassword(controller.userselcted!.userPass!)) {
                                return 'كلمة المرور غير صحيحة';
                              }
                            }
                            return null;
                          },
                          cursorColor: AppColor.primaryColor,
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: AppColor.white,
                            labelStyle: TextStyle(
                              color: AppColor.primaryColor,
                              fontSize: 16,
                            ),
                            labelText: 'كلمة المرور',
                            prefixIcon: Icon(
                              Icons.lock_rounded,
                              color: AppColor.primaryColor,
                            ),
                            suffixIcon: IconButton(
                              onPressed: () {
                                controller.obscureText = !controller.obscureText;
                                controller.update();
                              },
                              icon: Icon(
                                controller.obscureText ? Icons.visibility_off_rounded : Icons.visibility_rounded,
                                color: AppColor.primaryColor,
                              ),
                            ),
                            focusColor: AppColor.primaryColor,
                            hoverColor: AppColor.primaryColor,
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.primaryColor,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.primaryColor.withOpacity(0.2),
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: AppColor.redColor,
                                width: 1.5,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: AppColor.redColor,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: AppColor.primaryColor.withOpacity(0.2),
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 18,
                              horizontal: 16,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Login Button
                      Container(
                        width: double.infinity,
                        height: 56,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              AppColor.primaryColor,
                              AppColor.primaryColor.withOpacity(0.8),
                            ],
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColor.primaryColor.withOpacity(0.4),
                              blurRadius: 16,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: MaterialButton(
                          elevation: 0,
                          highlightElevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          onPressed: () {
                            controller.login();
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.login_rounded,
                                color: Colors.white,
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'تسجيل الدخول',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                  color: Colors.white,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 50),

                      // by Sofetl
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            'by ',
                            style: TextStyle(
                              color: AppColor.black.withOpacity(0.6),
                              fontSize: 23,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Image.asset(
                            'assets/softel_logo.PNG',
                            height: 30,
                            fit: BoxFit.fitHeight,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildDropdownCard({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.08),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(8),
      child: child,
    );
  }
}

/// 🎨 Modern Dropdown Card Widget
class ModernDropdownCard<T> extends StatelessWidget {
  final IconData? icon;
  final String hint;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;
  final bool enabled;

  const ModernDropdownCard({
    super.key,
    this.icon,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColor.primaryColor.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: AppColor.primaryColor.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: DropdownButtonFormField<T>(
          isExpanded: true,
          initialValue: value,
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: enabled ? AppColor.primaryColor : Colors.grey,
            size: 28,
          ),
          decoration: InputDecoration(
            prefixIcon: icon != null
                ? Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: AppColor.primaryColor, size: 20),
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
          ),
          hint: Text(
            hint,
            style: TextStyle(
              color: AppColor.primaryColor,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
          items: items,
          onChanged: enabled ? onChanged : null,
          dropdownColor: AppColor.white,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
