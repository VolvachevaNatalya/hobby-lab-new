import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'edit_chat_model.dart';
export 'edit_chat_model.dart';

class EditChatWidget extends StatefulWidget {
  const EditChatWidget({super.key});

  @override
  State<EditChatWidget> createState() => _EditChatWidgetState();
}

class _EditChatWidgetState extends State<EditChatWidget> {
  late EditChatModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditChatModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
