import '/components/salons_card/salons_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'search_archive_widget.dart' show SearchArchiveWidget;
import 'package:flutter/material.dart';

class SearchArchiveModel extends FlutterFlowModel<SearchArchiveWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SalonsCard component.
  late SalonsCardModel salonsCardModel;

  @override
  void initState(BuildContext context) {
    salonsCardModel = createModel(context, () => SalonsCardModel());
  }

  @override
  void dispose() {
    salonsCardModel.dispose();
  }
}
