import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:tqyim_app/constant/color.dart';
import 'package:tqyim_app/controoler/home_controller.dart';
import 'package:tqyim_app/data/model/employee.dart';
import 'package:tqyim_app/fonctions/alertexitapp.dart';
import 'package:tqyim_app/view/widget/note.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HomeController());

    return Scaffold(
      backgroundColor: AppColor.background,
      body: WillPopScope(
        onWillPop: alertExitHome,
        child: Obx(
          () => controller.isLoading.value ? const LoadingView() : _buildBody(controller),
        ),
      ),
      floatingActionButton: Obx(() => AnimatedScale(
            scale: controller.ischekSaveButton!.value ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 200),
            child: FloatingActionButton.extended(
              onPressed: controller.ischekSaveButton!.value ? controller.save : null,
              backgroundColor: AppColor.primaryColor,
              elevation: 8,
              icon: controller.isSaving.value
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2,
                      ),
                    )
                  : const Icon(Icons.save_rounded, color: Colors.white),
              label: Text(
                controller.isSaving.value ? 'جاري الحفظ...' : 'حفظ التغييرات',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          )),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildBody(HomeController controller) {
    return CustomScrollView(
      slivers: [
        _buildSliverAppBar(controller),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
            child: GetBuilder<HomeController>(
              builder: (controller) {
                return Column(
                  children: [
                    const SizedBox(height: 8),
                    _buildSelectionCards(controller),
                    const SizedBox(height: 24),
                    GradesListView(controller: controller),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSliverAppBar(HomeController controller) {
    return SliverAppBar(
      expandedHeight: 100,
      floating: false,
      pinned: true,
      backgroundColor: AppColor.primaryColor,
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: Text(
          controller.user?.userName ?? '',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColor.primaryColor,
                AppColor.primaryColor.withOpacity(0.8),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -30,
                top: -30,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
              Positioned(
                left: -20,
                bottom: -20,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.only(left: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
            onPressed: () async {
              HapticFeedback.lightImpact();
              await controller.onRefrech();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSelectionCards(HomeController controller) {
    return Column(
      children: [
        ModernDropdownCard(
          icon: Icons.work_rounded,
          hint: 'اختر الوظيفة',
          value: controller.jobModuleselcted?.jobId,
          items: controller.jobs.map((item) {
            return DropdownMenuItem<String>(
              value: item.jobId,
              child: Text(
                item.jobName ?? '',
                style: const TextStyle(
                  color: AppColor.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }).toList(),
          onChanged: controller.onchangjobById,
        ),
        const SizedBox(height: 16),
        ModernDropdownCard(
          icon: Icons.person_rounded,
          hint: controller.jobModuleselcted == null ? 'اختر الوظيفة أولا' : 'اختر الموظف',
          value: controller.employeeselcted,
          enabled: controller.jobModuleselcted != null,
          items: controller.employee.map((item) {
            return DropdownMenuItem<Employee>(
              value: item,
              child: Text(
                item.employeeName ?? '',
                style: const TextStyle(
                  color: AppColor.black,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }).toList(),
          onChanged: controller.onchangemployee,
        ),
        const SizedBox(height: 16),
        ModernDropdownCard(
          icon: Icons.calendar_today_rounded,
          hint: 'اختر الفصل',
          value: controller.perselcted?.periodId,
          items: controller.periods.map((item) {
            return DropdownMenuItem<String>(
              value: item.periodId,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.periodName ?? '',
                    style: TextStyle(
                      color: item.isClosed == '1' ? AppColor.redColor : AppColor.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (item.isClosed == '1')
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.redColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: AppColor.redColor.withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                      child: const Text(
                        'مقفل',
                        style: TextStyle(
                          color: AppColor.redColor,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            );
          }).toList(),
          onChanged: controller.onchangperiodById,
        ),
      ],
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

/// 🕓 Modern Loading View
class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColor.primaryColor.withOpacity(0.1),
            AppColor.background,
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColor.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColor.primaryColor.withOpacity(0.2),
                    blurRadius: 30,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: CircularProgressIndicator(
                color: AppColor.primaryColor,
                strokeWidth: 3,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'جاري التحميل...',
              style: TextStyle(
                color: AppColor.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// 📋 Modern Grades List View
class GradesListView extends StatelessWidget {
  final HomeController controller;
  const GradesListView({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16, right: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Row(
                children: [
                  Text(
                    'العلامة',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.check_box_rounded,
                      color: AppColor.primaryColor,
                      size: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 24),
              Row(
                children: [
                  Text(
                    'المعيار',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColor.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.assignment_rounded,
                      color: AppColor.primaryColor,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Obx(
          () => controller.isLoadingModules.value
              ? Center(
                  heightFactor: 10,
                  child: CircularProgressIndicator(
                    color: AppColor.primaryColor,
                    strokeWidth: 1.5,
                  ),
                )
              : ListView.builder(
                  itemCount: controller.modules.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final module = controller.modules[index];

                    if (module.moduleName.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Column(
                        children: [
                          NoteCart(
                            module: module,
                            index: index,
                          ),
                          Obx(() {
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              height: module.showError.value != '' ? 28 : 0,
                              alignment: Alignment.center,
                              child: module.showError.value != ''
                                  ? Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.error_outline_rounded,
                                          color: AppColor.redColor,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          module.showError.value,
                                          style: TextStyle(
                                            color: AppColor.redColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    )
                                  : const SizedBox.shrink(),
                            );
                          }),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
