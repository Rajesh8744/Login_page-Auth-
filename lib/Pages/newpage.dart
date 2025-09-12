
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../View/Login_Page.dart';

class newpage extends StatefulWidget {
  const newpage({super.key});

  @override
  State<newpage> createState() => _newpageState();
}

class _newpageState extends State<newpage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Get.to(()=>LoginPage());
          },
          icon:  Icon(Icons.logout),
        ),
      ),


      body: Center(
        child: Text("Welcome"),

      ),



    );
  }
}

