// Purpose: يعرض تفاصيل المنشور الذي يختاره المستخدم
import 'package:flutter/material.dart';

import '../../../domain/entities/post.dart';
import 'delete_post_btn_widget.dart';
import 'update_post_btn_widget.dart';

class PostDetailWidget extends StatelessWidget {
  const new({super.key, required this.post});
  final Post post;
//Study: هذا الودجت يحتاج object Post 
//لكي يعرض بياناته  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Text(
            post.title,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Divider(height: 50),
          Text(post.body, style: TextStyle(fontSize: 16)),
          Divider(height: 60),
          if (post.id != null)
          //Note:لا يظهر زر التعديل والحذف إلا إذا كان للمنشور معرف لأن عملية التحديث والحذف تحتاج معرفة المنشور المستهدف.
          // لا يمكننا إرسال طلب تحديث دون معرفة أي منشور نريد تحديثه.
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                UpdatePostBtnWidget(post: post),
                DeletePostBtnWidget(postId: post.id!),
              ],
            ),
        ],
      ),
    );
  }
}
 