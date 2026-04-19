import '/flutter_flow/flutter_flow_util.dart';
import '/host_side/host_team/host_team_card/host_team_card_widget.dart';
import 'host_my_team_widget.dart' show HostMyTeamWidget;
import 'package:flutter/material.dart';

class HostMyTeamModel extends FlutterFlowModel<HostMyTeamWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for HostTeamCard component.
  late HostTeamCardModel hostTeamCardModel;

  @override
  void initState(BuildContext context) {
    hostTeamCardModel = createModel(context, () => HostTeamCardModel());
  }

  @override
  void dispose() {
    hostTeamCardModel.dispose();
  }
}
