import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:surgtest/api/mcq_request.dart';

class DioMcqRepository {
  McqRequest mcqRequest;

  DioMcqRepository({required this.mcqRequest});

  
}

final authRepositoryProvider = Provider<DioMcqRepository>((ref) {
  return DioMcqRepository(mcqRequest: McqRequest());
});
