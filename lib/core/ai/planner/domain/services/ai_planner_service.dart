import '../models/planner_request.dart';
import '../models/planner_workout_plan.dart';

abstract class AiPlannerService {
  Future<PlannerWorkoutPlan> generatePlan({
    required PlannerRequest request,
    PlannerServiceConfig? configOverride,
  });

  Future<PlannerTestResult> runTestRequest({
    PlannerTestRequest? request,
    PlannerServiceConfig? configOverride,
  });
}
