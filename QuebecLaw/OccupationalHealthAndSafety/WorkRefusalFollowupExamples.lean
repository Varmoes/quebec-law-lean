import QuebecLaw.OccupationalHealthAndSafety.WorkRefusalFollowup

namespace QuebecLaw.OccupationalHealthAndSafety

example : inspectorWorkRefusalDecisionEffectiveImmediately = true := rfl
example : finalWorkRefusalDecisionContinuesToApply false = false := rfl
example : employerMayTemporarilyAssignWorkerWhoRefusedWork true false = false := rfl
example : inspectorMustAttendWithinSixHours true 2 = true := by decide
example : employerMayAssignReplacementAfterInspectorDelay 2 true true false false true =
    false := by decide
example : employerMayAssignReplacementAfterInspectorDelay 2 true true false true true =
    true := by decide
example : sharedDangerCasesQualifyForJointDecision 2 false = false := by decide
example : affectedOtherWorkerDeemedAtWorkDuringStoppage true = true := rfl
example : employerMayRequireAffectedOtherWorkerToStayAvailableOnSite true false = false := rfl
example : representativeDeemedWorkingWhileExercisingRefusalFunctions true true = true := rfl
example : employerMeasureProhibitedBecauseWorkerExercisedRefusalRight .dismissal
    true true true 10 = false := by decide
example : employerMeasureProhibitedBecauseWorkerExercisedRefusalRight .dismissal
    true true true 11 = true := by decide
example : employerMeasureProhibitedBecauseRepresentativeExercisedFunction .reprisals
    true true true 5 = true := by decide

end QuebecLaw.OccupationalHealthAndSafety
