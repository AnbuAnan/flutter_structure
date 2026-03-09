import 'package:event_bus/event_bus.dart';
class EventBusService{
  EventBus eventBus = EventBus();
}

class GlobalMessageHandler {
  String message;
  bool show;
  GlobalMessageHandler(this.message, { this.show = true });
}