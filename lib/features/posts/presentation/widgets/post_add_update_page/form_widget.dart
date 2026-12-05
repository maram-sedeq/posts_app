// Purpose: يجهز الحقول بالقيم القديمة للمنشور الذي نريد تعديله، ويقوم بإرسال طلب التحديث عند الضغط على زر الحفظ. 

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../domain/entities/post.dart';
import '../../providers/posts_notifier.dart';
import '../text_from_field_widget.dart';
import 'form_submit_btn.dart';

class FormWidget extends ConsumerStatefulWidget {
  const FormWidget({super.key, required this.isUpdatePost, this.post});

  final bool isUpdatePost;
  final Post? post;

  @override
  ConsumerState<FormWidget> createState() => _FormWidgetState();
}

class _FormWidgetState extends ConsumerState<FormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _textController = TextEditingController();
  final _bodyController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.isUpdatePost) {
      _textController.text = widget.post!.title;
      _bodyController.text = widget.post!.body;
    }
  }

  @override
  void dispose() {
    _textController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextFromFieldWidget(
            name: "Title",
            multiLines: false,
            controller: _textController,
          ),
          TextFromFieldWidget(
            name: "Body",
            multiLines: false,
            controller: _bodyController,
          ),
          FormSubmitBtn(isUpdatePost: widget.isUpdatePost, onPressed: _submit),
        ],
      ),
    );
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final post = Post(
      id: widget.isUpdatePost ? widget.post!.id : null,
      //Note: إذا كان المستخدم يقوم بتحديث منشور موجود، فإننا نحتفظ بالمعرف الأصلي للمنشور. 
      //أما إذا كان المستخدم يقوم بإنشاء منشور جديد، فإننا نترك المعرف فارغًا (null) ليتم إنشاؤه تلقائيًا من قبل النظام.
      title: _textController.text,
      body: _bodyController.text,
    );
    final actions = ref.read(postActionsProvider.notifier); 
    //Note: هنا نستخدم ref.read للوصول إلى الـ Notifier الذي يحتوي على العمليات， 
    //وليس لمراقبة حالة الواجهة.
    if (widget.isUpdatePost) {
      //تحديد العملية
      actions.update(post);
    } else {
      actions.add(post);
    }
  }
}
 