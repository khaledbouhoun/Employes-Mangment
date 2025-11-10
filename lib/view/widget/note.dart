import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tqyim_app/constant/color.dart';
import 'package:tqyim_app/controoler/home_controller.dart';
import 'package:tqyim_app/data/model/module.dart';

class NoteCart extends StatefulWidget {
  final int index;
  final Module module;

  const NoteCart({super.key, required this.index, required this.module});

  @override
  State<NoteCart> createState() => _NoteCartState();
}

class _NoteCartState extends State<NoteCart> with SingleTickerProviderStateMixin {
  late final HomeController controller;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    controller = Get.find<HomeController>();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColor.primaryColor.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(
            color: AppColor.primaryColor.withOpacity(0.1),
            width: 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Row(
            children: [
              // ====== زر الحذف ======
              Obx(() {
                bool canDelete = !controller.close.value && controller.droitDelete.value;

                return Container(
                  width: 65,
                  height: 75,
                  decoration: BoxDecoration(
                    color: canDelete ? AppColor.redColor : Colors.grey,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: canDelete
                          ? () {
                              HapticFeedback.mediumImpact();
                              if (widget.module.oldNote == -1) {
                                widget.module.textController.text = "";
                                widget.module.note = -1;
                                widget.module.isDeleted.value = false;
                                widget.module.isEdited.value = false;
                                widget.module.isAdded.value = false;
                              } else {
                                widget.module.note = -1;
                                widget.module.isDeleted.value = !widget.module.isDeleted.value;
                                widget.module.isEdited.value = false;
                                widget.module.isAdded.value = false;
                                widget.module.showError.value = "";
                              }
                              controller.chekSaveButton();
                            }
                          : null,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: canDelete ? AppColor.redColor : Colors.grey,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.delete_outline_outlined,
                          color: Colors.white,
                          size: 30,
                        ),
                      ),
                    ),
                  ),
                );
              }),

              // ====== حقل العلامة ======
              Expanded(
                flex: 2,
                child: Obx(() {
                  bool readOnly = controller.close.value;
                  Color borderColor = widget.module.isDeleted.value
                      ? AppColor.redColor
                      : widget.module.isAdded.value
                          ? AppColor.green
                          : widget.module.isEdited.value
                              ? AppColor.primaryColor
                              : Colors.transparent;

                  return Container(
                    height: 75,
                    padding: const EdgeInsets.all(12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: readOnly ? AppColor.grey.withOpacity(0.3) : AppColor.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: borderColor,
                          width: (widget.module.isDeleted.value || widget.module.isAdded.value || widget.module.isEdited.value) ? 2.5 : 1,
                        ),
                        boxShadow: [
                          if (!readOnly)
                            BoxShadow(
                              color: borderColor.withOpacity(0.2),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                        ],
                      ),
                      child: TextFormField(
                        controller: widget.module.textController,
                        readOnly: readOnly,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d{0,2}'),
                          ),
                        ],
                        onChanged: (val) {
                          HapticFeedback.selectionClick();
                          controller.textfeildchange(widget.module);
                        },
                        onTap: () {
                          if (!readOnly) {
                            _animationController.forward().then(
                                  (_) => _animationController.reverse(),
                                );
                          }
                        },
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: borderColor != Colors.transparent ? borderColor : AppColor.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                        cursorColor: AppColor.primaryColor,
                        enableInteractiveSelection: false,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          hintText: '-',
                          hintStyle: TextStyle(
                            color: widget.module.isDeleted.value ? AppColor.redColor.withOpacity(0.5) : Colors.grey.shade400,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),

              // ====== اسم المادة ======
              Expanded(
                flex: 5,
                child: Container(
                  height: 75,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColor.primaryColor,
                        AppColor.primaryColor.withOpacity(0.85),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      widget.module.moduleName ?? '',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColor.white,
                        fontSize: 18,
                        height: 1.2,
                      ),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
