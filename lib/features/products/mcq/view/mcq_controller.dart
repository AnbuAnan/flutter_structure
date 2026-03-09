import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'mcq_controller.g.dart';

@riverpod
class McqController extends _$McqController {
  @override
  AsyncValue<void> build() {
    return AsyncValue.data(null);
  }

  

  List<TopicText> example = [
    TopicText(isExpanded: false, name: "example 1"),
    TopicText(isExpanded: false, name: "example 2"),
    TopicText(isExpanded: false, name: "example 3"),
    TopicText(isExpanded: false, name: "example 4"),
    TopicText(isExpanded: false, name: "example 5"),
    TopicText(isExpanded: false, name: "example 6"),
  ];
}

class TopicText {
  String name;

  bool isExpanded = false;


  TopicText({required this.isExpanded, required this.name});
}


