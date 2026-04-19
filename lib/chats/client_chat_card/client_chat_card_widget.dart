import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'client_chat_card_model.dart';
export 'client_chat_card_model.dart';

class ClientChatCardWidget extends StatefulWidget {
  const ClientChatCardWidget({
    super.key,
    required this.chatData,
  });

  final dynamic chatData;

  @override
  State<ClientChatCardWidget> createState() => _ClientChatCardWidgetState();
}

class _ClientChatCardWidgetState extends State<ClientChatCardWidget> {
  late ClientChatCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ClientChatCardModel());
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
