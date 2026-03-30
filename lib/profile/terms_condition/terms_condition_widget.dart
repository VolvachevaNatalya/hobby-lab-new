import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'terms_condition_model.dart';
export 'terms_condition_model.dart';

class TermsConditionWidget extends StatefulWidget {
  const TermsConditionWidget({super.key});

  static String routeName = 'TermsCondition';
  static String routePath = '/termsCondition';

  @override
  State<TermsConditionWidget> createState() => _TermsConditionWidgetState();
}

class _TermsConditionWidgetState extends State<TermsConditionWidget> {
  late TermsConditionModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TermsConditionModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: FlutterFlowIconButton(
              borderRadius: 50.0,
              buttonSize: 40.0,
              fillColor: FlutterFlowTheme.of(context).primaryBackground,
              icon: Icon(
                FFIcons.karrowLeft,
                color: FlutterFlowTheme.of(context).primaryText,
                size: 24.0,
              ),
              onPressed: () async {
                context.safePop();
              },
            ),
          ),
          title: Text(
            'Terms & Conditions',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.poppins(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).primaryText,
                  fontSize: 20.0,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                ),
          ),
          actions: [],
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primaryBackground,
              ),
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(15.0, 0.0, 15.0, 20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    RichText(
                      textScaler: MediaQuery.of(context).textScaler,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:
                                'Terms and Conditions for SheBeauty\nEffective Date: 06.08.2025',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  fontSize: 17.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                  lineHeight: 1.7,
                                ),
                          ),
                          TextSpan(
                            text: '\n\n1. Introduction',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).primaryText,
                              fontWeight: FontWeight.w600,
                              fontSize: 17.0,
                            ),
                          ),
                          TextSpan(
                            text:
                                '\n\nWelcome to SheBeauty, the mobile application (“App”) operated by [Your Company Name] (“we”, “us”, “our”). These Terms and Conditions govern your use of SheBeauty as a Client (user booking services) or Worker (salon or independent beauty professional).\n\nBy downloading, accessing, or using the app, you agree to these Terms. If you do not agree, do not use the app.',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontSize: 14.0,
                            ),
                          ),
                          TextSpan(
                            text: '\n\n2. Account Registration',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).primaryText,
                              fontWeight: FontWeight.w600,
                              fontSize: 17.0,
                            ),
                          ),
                          TextSpan(
                            text:
                                '\n\nYou must be at least 18 years old to use SheBeauty.\n\nYou agree to provide accurate, current, and complete information during sign-up.\n\nYou are responsible for maintaining the confidentiality of your account and password.',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontSize: 14.0,
                            ),
                          ),
                          TextSpan(
                            text: '\n\n3. User Roles',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 17.0,
                            ),
                          ),
                          TextSpan(
                            text:
                                '\n\nClient: You can browse salons, book services, chat with salons, and leave reviews.\n\nWorker (Seller): You may offer beauty services, manage appointments, and communicate with clients.',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontSize: 14.0,
                            ),
                          ),
                          TextSpan(
                            text: '\n\n4. Bookings & Payments',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 17.0,
                            ),
                          ),
                          TextSpan(
                            text:
                                '\n\nAll bookings made through SheBeauty are subject to availability.\n\nSome salons may require upfront or full payment.\n\nCancellation and refund policies are determined by the salon or worker and must be clearly communicated.',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontSize: 14.0,
                            ),
                          ),
                          TextSpan(
                            text: '\n\n5. Conduct Guidelines',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 17.0,
                            ),
                          ),
                          TextSpan(
                            text:
                                '\n\nYou agree not to:\n\nUse false information or impersonate another person.\n\nPost harmful, offensive, or abusive content.\n\nViolate any laws or third-party rights.\n\nWe reserve the right to suspend or terminate accounts for violating these rules.',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontSize: 14.0,
                            ),
                          ),
                          TextSpan(
                            text: '\n\n6. Reviews and Ratings',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 17.0,
                            ),
                          ),
                          TextSpan(
                            text:
                                '\n\nClients may leave reviews and ratings after appointments. Reviews must be honest and respectful. We may remove reviews that violate our policies.',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontSize: 14.0,
                            ),
                          ),
                          TextSpan(
                            text: '\n\nContact Us',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 17.0,
                            ),
                          ),
                          TextSpan(
                            text:
                                '\n\nFor questions or support:\n📧 support@shebeauty.app',
                            style: TextStyle(),
                          )
                        ],
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                              lineHeight: 1.5,
                            ),
                      ),
                    ),
                  ]
                      .addToStart(SizedBox(height: 20.0))
                      .addToEnd(SizedBox(height: 20.0)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
