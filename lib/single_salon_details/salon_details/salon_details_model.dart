import '/components/salons_card/salons_card_widget.dart';
import '/components/team_card/team_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/single_salon_details/review_card/review_card_widget.dart';
import '/index.dart';
import 'salon_details_widget.dart' show SalonDetailsWidget;
import 'package:flutter/material.dart';

class SalonDetailsModel extends FlutterFlowModel<SalonDetailsWidget> {
  ///  Local state fields for this page.

  String status = 'Open';

  String selectedCategory = '0';

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Models for TeamCard dynamic component.
  late FlutterFlowDynamicModels<TeamCardModel> teamCardModels;
  // Models for ReviewCard dynamic component.
  late FlutterFlowDynamicModels<ReviewCardModel> reviewCardModels;
  // Models for SalonsCard dynamic component.
  late FlutterFlowDynamicModels<SalonsCardModel> salonsCardModels;

  @override
  void initState(BuildContext context) {
    teamCardModels = FlutterFlowDynamicModels(() => TeamCardModel());
    reviewCardModels = FlutterFlowDynamicModels(() => ReviewCardModel());
    salonsCardModels = FlutterFlowDynamicModels(() => SalonsCardModel());
  }

  @override
  void dispose() {
    teamCardModels.dispose();
    reviewCardModels.dispose();
    salonsCardModels.dispose();
  }
}
