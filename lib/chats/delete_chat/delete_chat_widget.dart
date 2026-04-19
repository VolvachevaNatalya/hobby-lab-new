import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'delete_chat_model.dart';
export 'delete_chat_model.dart';

class DeleteChatWidget extends StatefulWidget {
  const DeleteChatWidget({super.key});

  @override
  State<DeleteChatWidget> createState() => _DeleteChatWidgetState();
}

class _DeleteChatWidgetState extends State<DeleteChatWidget> {
  late DeleteChatModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DeleteChatModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Container(
        width: MediaQuery.sizeOf(context).width * 0.85,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).whiteSecondary,
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );
  }
}
