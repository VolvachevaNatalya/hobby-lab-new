import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'upcoming_client_bookings_model.dart';
export 'upcoming_client_bookings_model.dart';

class UpcomingClientBookingsWidget extends StatefulWidget {
  const UpcomingClientBookingsWidget({super.key});

  @override
  State<UpcomingClientBookingsWidget> createState() =>
      _UpcomingClientBookingsWidgetState();
}

class _UpcomingClientBookingsWidgetState
    extends State<UpcomingClientBookingsWidget> {
  late UpcomingClientBookingsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UpcomingClientBookingsModel());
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
