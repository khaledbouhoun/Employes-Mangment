import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tqyim_app/test_controller.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('my app'),
      ),
      body: GetBuilder<TestController>(builder: (controller) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('press'),
              ElevatedButton(onPressed: controller.ontap, child: Text('data')),
            ],
          ),
        );
      }),
    );
  }
}
