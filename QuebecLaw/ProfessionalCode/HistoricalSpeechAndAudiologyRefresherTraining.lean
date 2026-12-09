/-! Partial historical models of C-26, r. 191. -/

namespace QuebecLaw.ProfessionalCode.HistoricalSpeechAndAudiologyRefresherTraining

structure HistoricalContext where
  date : Nat
  archivedVersionApplies : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20120901 ≤ c.date ∧ c.date < 20261102 ∧ c.archivedVersionApplies

/-- Section 1.01. A trainee is a member subject to a training requirement. -/
def isTrainee (c : HistoricalContext) (enteredOnRoll trainingRequired : Prop) : Prop :=
  c.applies ∧ enteredOnRoll ∧ trainingRequired

/-- Section 1.01. A tutor is a member responsible for verifying conformity. -/
def isTutor (c : HistoricalContext) (enteredOnRoll responsibleForConformity : Prop) : Prop :=
  c.applies ∧ enteredOnRoll ∧ responsibleForConformity

/-- Section 1.01. The regulated Order and membership on its roll, with trainees and tutors identified by role. -/
def isMember (c : HistoricalContext)
    (enteredOnOrderRoll : Prop) : Prop :=
  c.applies ∧ (enteredOnOrderRoll)

/-- Section 1.02. Interpretation Act applies. -/
def interpretationActApplies (c : HistoricalContext) : Prop :=
  c.applies

/-- Section 2.01. Public-protection competence threshold and five alternative eligibility grounds. -/
def refresherTrainingMayBeRequired (c : HistoricalContext)
    (belowPublicProtectionStandard enteredOnRoll reenteredOnRoll : Prop)
    (yearsAfterPermitOrEntitlement yearsOffRoll yearsStruckOff : Nat)
    (qualifyingRecommendation priorTrainingNoncompliant : Prop) : Prop :=
  c.applies ∧ belowPublicProtectionStandard ∧
    ((enteredOnRoll ∧ 5 < yearsAfterPermitOrEntitlement) ∨
      (reenteredOnRoll ∧ (5 < yearsOffRoll ∨ 5 < yearsStruckOff)) ∨
      qualifyingRecommendation ∨ priorTrainingNoncompliant)

/-- Section 2.02. Prescription within 90 days after liability arises. -/
def prescriptionTimely (c : HistoricalContext)
    (daysAfterBecomingLiable : Nat) : Prop :=
  c.applies ∧ (daysAfterBecomingLiable ≤ 90)

/-- Section 2.03. Nonexclusive list of practical training, study, courses and research. -/
def trainingIncludesListedActivity (c : HistoricalContext)
    (practicalTraining studies courses research : Prop) : Prop :=
  c.applies ∧ (practicalTraining ∨ studies ∨ courses ∨ research)

/-- Section 2.04. Maximum 1,000 hours and 12 consecutive months. -/
def trainingWithinLimits (c : HistoricalContext)
    (hours consecutiveMonths : Nat) : Prop :=
  c.applies ∧ (hours ≤ 1000 ∧ consecutiveMonths ≤ 12)

/-- Section 2.05. Decision specifies objectives, duration and conditions. -/
def prescriptionContentsCompliant (c : HistoricalContext)
    (objectives duration conditionsSpecified : Prop) : Prop :=
  c.applies ∧ (objectives ∧ duration ∧ conditionsSpecified)

/-- Section 2.06. Board sets venue and time and designates tutors if needed. -/
def trainingArrangementsCompliant (c : HistoricalContext)
    (venue time tutorsNecessary tutorsDesignated : Prop) : Prop :=
  c.applies ∧ (venue ∧ time ∧ (tutorsNecessary → tutorsDesignated))

/-- Section 2.07. Reasoned tutor report to board within five days after end of mandate. -/
def tutorReportCompliant (c : HistoricalContext)
    (daysAfterEndOfMandate : Nat) (sentToBoard reasonedConformityFinding : Prop) : Prop :=
  c.applies ∧ (daysAfterEndOfMandate ≤ 5 ∧ sentToBoard ∧ reasonedConformityFinding)

/-- Section 2.08. Board may require trainee or tutor to submit additional reports on set dates. -/
def additionalReportMayBeRequired (c : HistoricalContext)
    (boardRequiresReport boardSetsSubmissionDate : Prop) : Prop :=
  c.applies ∧ (boardRequiresReport ∧ boardSetsSubmissionDate)

/-- Section 2.09. Tutor sends trainee copy simultaneously with board delivery. -/
def traineeCopyCompliant (c : HistoricalContext)
    (sentAtSameTimeAsBoard : Prop) : Prop :=
  c.applies ∧ (sentAtSameTimeAsBoard)

/-- Section 2.10. Board evaluates all required reports and decides conformity within twenty days. -/
def conformityFindingTimely (c : HistoricalContext)
    (daysAfterTrainingEnd : Nat) (allRequiredReportsConsidered : Prop) : Prop :=
  c.applies ∧ (daysAfterTrainingEnd ≤ 20 ∧ allRequiredReportsConsidered)

/-- Section 3.01. Public-protection restrictions during training, including time or place, acts or supervision. -/
def practiceRestrictionMayBeImposed (c : HistoricalContext)
    (protectingPublicRequiresRestriction duringTraining : Prop) : Prop :=
  c.applies ∧ (protectingPublicRequiresRestriction ∧ duringTraining)

/-- Section 3.02. Convey restriction decision to employer where applicable. -/
def employerNotificationCompliant (c : HistoricalContext)
    (employerExists conveyedToEmployer : Prop) : Prop :=
  c.applies ∧ (employerExists → conveyedToEmployer)

/-- Section 4.01. Opportunity to be heard before prescription, restriction or adverse conformity decision. -/
def priorHearingCompliant (c : HistoricalContext)
    (coveredAdverseDecision priorOpportunityToBeHeard : Prop) : Prop :=
  c.applies ∧ (coveredAdverseDecision → priorOpportunityToBeHeard)

/-- Section 4.02. Written reasons and service under Code or registered mail. -/
def reasonsAndDeliveryCompliant (c : HistoricalContext)
    (writtenReasons servedUnderCode sentRegisteredMail : Prop) : Prop :=
  c.applies ∧ (20160101 ≤ c.date ∧ writtenReasons ∧ (servedUnderCode ∨ sentRegisteredMail))

/-- Section 4.03. Prescription or restriction takes effect 30 days after dispatch or service. -/
def prescriptionOrRestrictionEffective (c : HistoricalContext)
    (daysFromDispatchOrService : Nat) (prescriptionOrRestriction : Prop) : Prop :=
  c.applies ∧ (30 ≤ daysFromDispatchOrService ∧ prescriptionOrRestriction)

/-- Section 4.04. Board may reduce training duration, requirements or restrictions on justified request during training. -/
def boardMayReduceTrainingOrRestrictions (c : HistoricalContext)
    (duringTraining reasonedTraineeRequest communicatedToTutor : Prop) : Prop :=
  c.applies ∧ (duringTraining ∧ reasonedTraineeRequest ∧ communicatedToTutor)

/-- Section 4.05. Member must comply with valid board decisions under regulation. -/
def memberMustComply (c : HistoricalContext)
    (validBoardDecision : Prop) : Prop :=
  c.applies ∧ (validBoardDecision)

end QuebecLaw.ProfessionalCode.HistoricalSpeechAndAudiologyRefresherTraining
