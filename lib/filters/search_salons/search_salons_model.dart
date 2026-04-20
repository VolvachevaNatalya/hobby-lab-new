import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'search_salons_widget.dart' show SearchSalonsWidget;
import 'package:flutter/material.dart';

class SearchSalonsModel extends FlutterFlowModel<SearchSalonsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  List<SalonsRecord> simpleSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();
  }
}
