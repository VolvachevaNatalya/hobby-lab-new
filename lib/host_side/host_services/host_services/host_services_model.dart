import '/flutter_flow/flutter_flow_util.dart';
import '/host_side/host_services/host_service_card/host_service_card_widget.dart';
import 'host_services_widget.dart' show HostServicesWidget;
import 'package:flutter/material.dart';

class HostServicesModel extends FlutterFlowModel<HostServicesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for HostServiceCard component.
  late HostServiceCardModel hostServiceCardModel;

  @override
  void initState(BuildContext context) {
    hostServiceCardModel = createModel(context, () => HostServiceCardModel());
  }

  @override
  void dispose() {
    hostServiceCardModel.dispose();
  }
}
