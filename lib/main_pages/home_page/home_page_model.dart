import '/components/navbar/navbar_widget.dart';
import '/components/notification/notification_widget.dart';
import '/components/salons_card/salons_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Notification component.
  late NotificationModel notificationModel;
  // Model for SalonsCard component.
  late SalonsCardModel salonsCardModel1;
  // Model for SalonsCard component.
  late SalonsCardModel salonsCardModel2;
  // Model for Navbar component.
  late NavbarModel navbarModel;

  @override
  void initState(BuildContext context) {
    notificationModel = createModel(context, () => NotificationModel());
    salonsCardModel1 = createModel(context, () => SalonsCardModel());
    salonsCardModel2 = createModel(context, () => SalonsCardModel());
    navbarModel = createModel(context, () => NavbarModel());
  }

  @override
  void dispose() {
    notificationModel.dispose();
    salonsCardModel1.dispose();
    salonsCardModel2.dispose();
    navbarModel.dispose();
  }
}
