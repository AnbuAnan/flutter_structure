import 'package:surgtest/core/enums/request_method.dart';
import 'package:surgtest/core/models/request_setting.dart';

class McqRequest {
  //*

  RequestSettings mcqDetail(int courseId) {
    return RequestSettings("/course/v1/course-details/$courseId/", RequestMethod.GET, params: null, authenticated: true);
  }

  RequestSettings mcqTopicsList(int courseId) {
    return RequestSettings("/course/v1/course-topic-info/$courseId/", RequestMethod.GET, params: null, authenticated: true);
  }

  RequestSettings mcqSubTopicList(int topicId) {
    return RequestSettings("/course/v1/course-topic-info/$topicId/", RequestMethod.GET, params: null, authenticated: true);
  }

  RequestSettings mcqAnalyticsData(int courseId) {
    return RequestSettings("/course/v1/course-static/$courseId/", RequestMethod.GET, params: null, authenticated: true);
  }

  RequestSettings mcqTopicAnalyticsData(int courseId, int topicId) {
    return RequestSettings("/course/v1/course-static/$courseId/?topic_id=$topicId", RequestMethod.GET, params: null, authenticated: true);
  }

  RequestSettings mcqSubtopicAnalyticsData(int courseId, int subTopicId) {
    return RequestSettings("/course/v1/course-static/$courseId/?sub_topic_id=$subTopicId", RequestMethod.GET, params: null, authenticated: true);
  }
}
