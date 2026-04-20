import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'hostedit_booking_model.dart';
export 'hostedit_booking_model.dart';

class HosteditBookingWidget extends StatefulWidget {
  const HosteditBookingWidget({super.key});

  @override
  State<HosteditBookingWidget> createState() => _HosteditBookingWidgetState();
}

class _HosteditBookingWidgetState extends State<HosteditBookingWidget> {
  late HosteditBookingModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HosteditBookingModel());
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
