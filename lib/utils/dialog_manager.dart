import 'package:draggable_fab/draggable_fab.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:surgtest/locator.dart';
import 'package:surgtest/app/constants/app_sizes.dart';
import 'package:surgtest/app/constants/images.dart';
import 'package:surgtest/app/styles/colors.dart';
import 'package:surgtest/app/styles/text_styles.dart';
import 'package:surgtest/services/dialog_service/alert_request.dart';
import 'package:surgtest/services/dialog_service/alert_response.dart';
import 'package:surgtest/services/event_bus_service.dart';

class DialogManager extends StatefulWidget {
  final Widget child;

  const DialogManager({Key? key, required this.child}) : super(key: key);

  @override
  _DialogManagerState createState() => _DialogManagerState();
}

class _DialogManagerState extends State<DialogManager> {
  final _dialogService = dialogService;

  @override
  void initState() {
    super.initState();
    _dialogService.registerDialogListener(
      _showInfoDialog,
      _showCustomAlertDialog,
      _showConfirmationDialog,
      _bottomSheet,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(left: 0, right: 0, top: 0, bottom: 0, child: widget.child),
        Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: StreamBuilder(
                stream: eventBusService.eventBus.on<GlobalMessageHandler>(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    GlobalMessageHandler data = snapshot.data as GlobalMessageHandler;
                    if (data.show == true) {
                      return Material(
                        color: Colors.transparent,
                        child: Container(
                          color: Colors.black,
                          width: double.infinity,
                          child: SafeArea(
                              top: false,
                              child: Container(
                                  padding: const EdgeInsets.only(left: 15),
                                  child: Row(
                                    children: [
                                      Expanded(
                                          child: Text(
                                        (snapshot.data as GlobalMessageHandler).message,
                                        textScaler: TextScaler.linear(1),
                                        style: AppTextStyle.bodyMedium.copyWith(color: Colors.white),
                                      )),
                                      TextButton(
                                          onPressed: () {
                                            eventBusService.eventBus.fire(GlobalMessageHandler("Success", show: false));
                                          },
                                          child: const Text("Close"))
                                    ],
                                  ))),
                        ),
                      );
                    }
                  }
                  return Container();
                })),
        if (appConfigService.envString != "PROD")
          DraggableFab(
            initPosition: Offset(MediaQuery.of(context).size.width, 0),
            child: FloatingActionButton(
              backgroundColor: Colors.white,
              onPressed: () {
                _showLogModelBottomSheet();
              },
              child: Image.asset(
                Images.surgtestIcon,
              ),
            ),
          ),
      ],
    );
  }

  void _showInfoDialog(AlertRequest request) {
    showCupertinoDialog(
        context: context,
        barrierDismissible: request.dismissable,
        builder: (context) {
          return PopScope(
              onPopInvoked: (didPop) {
                if (!didPop) _dialogService.dialogComplete(AlertResponse(status: false));
              },
              child: CupertinoAlertDialog(
                title: Text(
                  request.title ?? '',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: AppColor.textOnBackground, letterSpacing: 0.5),
                ),
                content: Text(request.description ?? '', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.normal, color: AppColor.textOnBackground, letterSpacing: 0.5)),
                actions: <Widget>[
                  CupertinoDialogAction(
                    child: Text(
                      request.buttonTitle ?? '',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColor.primary, letterSpacing: 0.5),
                    ),
                    onPressed: () {
                      _dialogService.dialogComplete(AlertResponse(status: true));
                    },
                  ),
                ],
              ));
        });
  }

  void _showConfirmationDialog(AlertRequest request) {
    showCupertinoDialog(
        context: context,
        builder: (context) {
          return PopScope(
              onPopInvoked: (didPop) {
                if (!didPop) _dialogService.dialogComplete(AlertResponse(status: false));
              },
              child: CupertinoAlertDialog(
                title: Text(
                  request.title ?? '',
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w500, color: AppColor.textOnBackground, letterSpacing: 0.5),
                ),
                content: Text(request.description ?? '', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.normal, color: AppColor.textOnBackground, letterSpacing: 0.5)),
                actions: <Widget>[
                  if (request.secondaryButtonTitle != null)
                    CupertinoDialogAction(
                      child: Text(
                        request.secondaryButtonTitle ?? '',
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.normal, color: AppColor.primary, letterSpacing: 0.5),
                      ),
                      onPressed: () {
                        _dialogService.dialogComplete(AlertResponse(status: false));
                      },
                    ),
                  CupertinoDialogAction(
                    child: Text(
                      request.buttonTitle ?? '',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: AppColor.primary, letterSpacing: 0.5),
                    ),
                    onPressed: () {
                      _dialogService.dialogComplete(AlertResponse(status: true));
                    },
                  ),
                ],
              ));
        });
  }

  void _showCustomAlertDialog(AlertRequest request) {
    showDialog(
        context: context,
        builder: (context) {
          return PopScope(
            onPopInvoked: (didPop) {
              if (!didPop) _dialogService.dialogComplete(AlertResponse(status: false));
            },
            child: AlertDialog(
              contentPadding: const EdgeInsets.all(20),
              shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(24.0))),
              content: Container(
                height: 340,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      Images.surgtestIcon,
                      width: 100,
                      height: 100,
                    ),
                    gapH30,
                    Text(
                      request.title ?? '',
                      textScaler: TextScaler.linear(1),
                      style: AppTextStyle.headlineMedium,
                    ),
                    gapH20,
                    Text(
                      request.description ?? '',
                      textAlign: TextAlign.center,
                      textScaler: TextScaler.linear(1),
                      style: AppTextStyle.titleMedium,
                    ),
                    gapH20,
                    // TODO Button
                    // Button(request.buttonTitle ?? '', width: double.infinity, key: const Key('btnPrimary'), onPressed: () {
                    //   _dialogService.dialogComplete(AlertResponse(status: true));
                    // }),
                    request.secondaryButtonTitle != null
                        ? MaterialButton(
                            onPressed: () {
                              _dialogService.dialogComplete(AlertResponse(status: false));
                            },
                            child: Text(
                              request.secondaryButtonTitle ?? '',
                              textScaler: TextScaler.linear(1),
                              style: AppTextStyle.bodyMedium.copyWith(color: AppColor.primary),
                            ))
                        : Container()
                  ],
                ),
              ),
            ),
          );
        });
  }

  void _bottomSheet(AlertRequest request) {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: request.dismissable,
        enableDrag: request.dismissable,
        backgroundColor: Colors.transparent,
        useRootNavigator: true,
        builder: (context) => Container(
              padding: MediaQuery.of(context).viewInsets,
              margin: EdgeInsets.only(top: MediaQuery.of(context).viewPadding.bottom > 0 ? MediaQuery.of(context).viewPadding.bottom : 25),
              decoration: const BoxDecoration(
                color: AppColor.background,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(24), topRight: Radius.circular(15)),
              ),
              child: Wrap(
                children: [
                  if (request.showActionBar == true)
                    Align(
                      alignment: Alignment.center,
                      child: Container(
                        height: 4.0,
                        width: 63.0,
                        margin: const EdgeInsets.only(top: 8.0),
                        decoration: const BoxDecoration(
                          color: AppColor.textOnBackground,
                          borderRadius: BorderRadius.all(Radius.circular(25.0)),
                        ),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(left: 15, right: 5, top: 5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (request.iconWidget != null)
                          Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: request.iconWidget,
                          ),
                        Expanded(
                            child: request.title == null
                                ? Container()
                                : Padding(
                                    padding: const EdgeInsets.only(top: 10, bottom: 10),
                                    child: Text(
                                      request.title ?? '',
                                      textScaler: TextScaler.linear(1),
                                      style: AppTextStyle.titleMedium.copyWith(
                                        fontSize: 17,
                                      ),
                                    ),
                                  )),
                        if (request.showCloseIcon == true)
                          IconButton(
                            onPressed: () {
                              _dialogService.dialogComplete(AlertResponse(status: false));
                            },
                            icon: Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black12,
                              ),
                              padding: const EdgeInsets.all(5),
                              child: const Icon(
                                Icons.close,
                                size: 20,
                                color: Colors.black54,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  SingleChildScrollView(
                      child: Wrap(
                    children: [
                      SafeArea(child: request.contentWidget ?? Container()),
                    ],
                  )),
                ],
              ),
            ));
  }

  void _showLogModelBottomSheet() {
    showModalBottomSheet(
        context: context,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15))),
        builder: (context) => SafeArea(
              child: SizedBox(
                height: MediaQuery.of(context).size.height - 20,
                child: ListView.separated(
                    itemCount: loggerService.logHistory.length,
                    primary: false,
                    shrinkWrap: true,
                    separatorBuilder: (context, index) {
                      return const Divider();
                    },
                    itemBuilder: (context, index) {
                      return Container(
                          padding: EdgeInsets.only(left: 15, right: 15, top: 5, bottom: 5),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      loggerService.logHistory[index].type,
                                      textScaler: TextScaler.linear(1),
                                      style: AppTextStyle.titleMedium.copyWith(color: loggerService.logHistory[index].color),
                                    ),
                                  ),
                                  Text(
                                    loggerService.logHistory[index].time,
                                    textScaler: TextScaler.linear(1),
                                    style: AppTextStyle.headlineSmall,
                                  ),
                                ],
                              ),
                              gapH5,
                              InkWell(
                                  onTap: () {
                                    showCupertinoModalPopup(
                                        context: context,
                                        builder: (context) => Scaffold(
                                              appBar: AppBar(
                                                automaticallyImplyLeading: false,
                                                elevation: 0,
                                                actions: [
                                                  IconButton(
                                                      icon: Icon(Icons.close),
                                                      onPressed: () {
                                                        Navigator.pop(context);
                                                      })
                                                ],
                                              ),
                                              body: SafeArea(
                                                child: ListView(
                                                  padding: EdgeInsets.all(5),
                                                  children: [
                                                    InkWell(
                                                        onLongPress: () {
                                                          Clipboard.setData(ClipboardData(text: loggerService.logHistory[index].message));
                                                          Fluttertoast.showToast(
                                                              msg: "Copied to Clipboard",
                                                              toastLength: Toast.LENGTH_SHORT,
                                                              gravity: ToastGravity.BOTTOM,
                                                              timeInSecForIosWeb: 1,
                                                              backgroundColor: Colors.black54,
                                                              textColor: Colors.white,
                                                              fontSize: 14.0);
                                                        },
                                                        child: Text(loggerService.logHistory[index].message))
                                                  ],
                                                ),
                                              ),
                                            ));
                                  },
                                  child: Text(
                                    loggerService.logHistory[index].message,
                                    textScaler: TextScaler.linear(1),
                                    maxLines: loggerService.logHistory[index].expanded ? null : 3,
                                    style: AppTextStyle.bodyMedium.copyWith(),
                                  ))
                            ],
                          ));
                    }),
              ),
            ));
  }
}
