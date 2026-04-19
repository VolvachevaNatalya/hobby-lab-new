import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'host_chat_card_model.dart';
export 'host_chat_card_model.dart';

class HostChatCardWidget extends StatefulWidget {
  const HostChatCardWidget({
    super.key,
    required this.chatData,
  });

  final dynamic chatData;

  @override
  State<HostChatCardWidget> createState() => _HostChatCardWidgetState();
}

class _HostChatCardWidgetState extends State<HostChatCardWidget> {
  late HostChatCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HostChatCardModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(8.0),
      ),
    );
  }
}
