namespace QuebecLaw.OccupationalHealthAndSafety

/-- Section 20. An application for review does not stay the inspector's decision. -/
def inspectorWorkRefusalDecisionEffectiveImmediately : Bool := true

def inspectorWorkRefusalDecisionMayBeReviewedAndContested
    (conditionsOfSections191_1Through193Met : Bool) : Bool :=
  conditionsOfSections191_1Through193Met

/-- Section 24. -/
def finalWorkRefusalDecisionContinuesToApply (circumstancesUnchanged : Bool) : Bool :=
  circumstancesUnchanged

/-- Section 25. -/
def employerMayRequireWorkerWhoRefusedWorkToRemainOnSite
    (workerExercisedRightOfRefusal : Bool) : Bool :=
  workerExercisedRightOfRefusal

def employerMayTemporarilyAssignWorkerWhoRefusedWork
    (workerExercisedRightOfRefusal reasonablyAbleToPerformOtherDuties : Bool) : Bool :=
  workerExercisedRightOfRefusal && reasonablyAbleToPerformOtherDuties

/-- Section 26. The six-hour clock begins when intervention is requested. -/
def inspectorMustAttendWithinSixHours
    (interventionRequested : Bool) (otherWorkersPreventedFromWorking : Nat) : Bool :=
  interventionRequested && decide (2 ≤ otherWorkersPreventedFromWorking)

def employerMayAssignReplacementAfterInspectorDelay
    (otherWorkersPreventedFromWorking : Nat)
    (interventionRequested sixHourPeriodExpired inspectorAttendedInTime
      replacementInformedOfRefusalAndReasons replacementAgrees : Bool) : Bool :=
  inspectorMustAttendWithinSixHours interventionRequested otherWorkersPreventedFromWorking &&
    sixHourPeriodExpired && !inspectorAttendedInTime &&
    replacementInformedOfRefusalAndReasons && replacementAgrees

/-- Section 27. The two language texts agree on eligibility for a joint decision.
    This predicate does not settle whether joint examination is required. -/
def sharedDangerCasesQualifyForJointDecision
    (numberRefusing : Nat) (sameParticularWorkAndSameDanger : Bool) : Bool :=
  decide (2 ≤ numberRefusing) && sameParticularWorkAndSameDanger

/-- Section 28. The deemed work period is the work stoppage. -/
def affectedOtherWorkerDeemedAtWorkDuringStoppage
    (deprivedOfWorkByExerciseOfRefusalRight : Bool) : Bool :=
  deprivedOfWorkByExerciseOfRefusalRight

def employerMayAssignAffectedOtherWorker
    (deprivedOfWorkByExerciseOfRefusalRight reasonablyAbleToPerformOtherDuties : Bool) :
    Bool :=
  deprivedOfWorkByExerciseOfRefusalRight && reasonablyAbleToPerformOtherDuties

def employerMayRequireAffectedOtherWorkerToStayAvailableOnSite
    (deprivedOfWorkByExerciseOfRefusalRight duringRemuneratedPeriod : Bool) : Bool :=
  deprivedOfWorkByExerciseOfRefusalRight && duringRemuneratedPeriod

/-- Section 29. -/
def employerMustAllowRepresentativeToExerciseWorkRefusalFunctions
    (healthAndSafetyRepresentativeOrReplacement functionsUnderSection16Or18 : Bool) : Bool :=
  healthAndSafetyRepresentativeOrReplacement && functionsUnderSection16Or18

def representativeDeemedWorkingWhileExercisingRefusalFunctions
    (healthAndSafetyRepresentativeOrReplacement exercisingFunctionsUnderSection16Or18 : Bool) :
    Bool :=
  healthAndSafetyRepresentativeOrReplacement && exercisingFunctionsUnderSection16Or18

inductive WorkRefusalEmployerMeasure where
  | dismissal
  | suspension
  | transfer
  | discrimination
  | reprisals
  | otherPenalty

/-- Sections 30–31. The exception lists dismissal, suspension, transfer or another
    penalty. Discrimination and reprisals remain distinct categories. -/
def WorkRefusalEmployerMeasure.withinAbuseException : WorkRefusalEmployerMeasure → Bool
  | .discrimination | .reprisals => false
  | _ => true

/-- Section 30. The 10-day exception runs from a final decision. -/
def employerMeasureProhibitedBecauseWorkerExercisedRefusalRight
    (measure : WorkRefusalEmployerMeasure)
    (actionBasedOnExerciseOfSection12Right workerAbusedRight finalDecisionMade : Bool)
    (daysAfterFinalDecision : Nat) : Bool :=
  actionBasedOnExerciseOfSection12Right &&
    !(measure.withinAbuseException && workerAbusedRight && finalDecisionMade &&
      decide (daysAfterFinalDecision ≤ 10))

/-- Section 31. The final decision must concern a worker's exercise of refusal. -/
def employerMeasureProhibitedBecauseRepresentativeExercisedFunction
    (measure : WorkRefusalEmployerMeasure)
    (basedOnRepresentativeOrReplacementsExerciseOfActFunction abusedFunction
      finalDecisionOnWorkersRefusalMade : Bool) (daysAfterFinalDecision : Nat) : Bool :=
  basedOnRepresentativeOrReplacementsExerciseOfActFunction &&
    !(measure.withinAbuseException && abusedFunction && finalDecisionOnWorkersRefusalMade &&
      decide (daysAfterFinalDecision ≤ 10))

end QuebecLaw.OccupationalHealthAndSafety
