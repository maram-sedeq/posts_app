// Purpose: زر التعديل الذي يظهر في صفحة تفاصيل المنشور، عند الضغط عليه يتم الانتقال إلى صفحة تعديل المنشور مع تمرير بيانات المنشور المراد تعديله.
import 'package:flutter/material.dart';

import '../../../../../core/app_theme.dart';
import '../../../domain/entities/post.dart';
import '../../pages/post_add_update_page.dart';

class UpdatePostBtnWidget extends StatelessWidget {
  const new({super.key, required this.post});
  final Post post;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PostAddUpdatePage(
              isUpdatePost: true,
              post: post
              //يرسل بيانات المنشور الذي نريد تعديله.
              ), 
          ),
        );
      },
      icon: Icon(Icons.edit),
      label: Text("Edit", style: TextStyle(color: Colors.white)),
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(buttonsColor),
        iconColor: WidgetStateProperty.all(Colors.white),
      ),
    );
  }
}
