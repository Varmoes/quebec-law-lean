import QuebecLaw.IndustrialAccidents.BodilyInjuryAndDeathBenefits

namespace QuebecLaw.IndustrialAccidents.ReviewEffectsAndReconsideration

open Std.Internal

inductive Section360Matter where
  | bureauMedicalOpinion | specialCommitteeOpinion | oncologicalDiseaseCommitteeReport
  | chapterIX | chapterX | other
  deriving DecidableEq

structure ReviewRoutes where
  commissionReview : Bool
  directTribunalContest : Bool
  deriving DecidableEq

/-- Section 360. Days are elapsed from notification as counted under the applicable rules. -/
def section360Routes (believesWronged : Bool) (matter : Section360Matter)
    (daysSinceNotification : Nat) : ReviewRoutes :=
  let eligible := believesWronged && decide (matter ≠ .other)
  ⟨eligible && daysSinceNotification ≤ 30, eligible && daysSinceNotification ≤ 60⟩

def mayDecideOtherQuestionInDecision : Section360Matter → Bool
  | .bureauMedicalOpinion | .specialCommitteeOpinion | .oncologicalDiseaseCommitteeReport => true
  | _ => false

def tribunalMustReferToCommission (pendingReview alsoContestedBeforeTribunal : Bool) : Bool :=
  pendingReview && alsoContestedBeforeTribunal

inductive DecisionEffect where
  | immediately | uponFinality
  deriving DecidableEq

/-- Section 361. The exception concerns a decision awarding the specified amounts. -/
def originalDecisionEffect (awardsBodilyInjuryCompensation awardsListedLumpSumDeathBenefit :
    Bool) : DecisionEffect :=
  if awardsBodilyInjuryCompensation || awardsListedLumpSumDeathBenefit then .uponFinality
  else .immediately

/-- Section 362. A section 358.3 decision may concern the compensation even if it does
not award it. Chapter IX and X decisions are also deferred. -/
def reviewDecisionEffect (concernsBodilyInjuryCompensation concernsListedLumpSumDeathBenefit
    renderedUnderChapterIXOrX : Bool) : DecisionEffect :=
  if concernsBodilyInjuryCompensation || concernsListedLumpSumDeathBenefit ||
      renderedUnderChapterIXOrX then .uponFinality else .immediately

/-- Section 362.1. Finality is not required for this assessment consideration. -/
def mayCountForEmployerAssessment (awardsBodilyInjuryCompensation
    paysListedLumpSumDeathBenefit : Bool) : Bool :=
  awardsBodilyInjuryCompensation || paysListedLumpSumDeathBenefit

/-- Section 363. Applied to a benefit reduced or cancelled on statutory review or contest. -/
def paidBenefitRecoverable (reducedOrCancelledByQualifiedDecision badFaith section60Wages :
    Bool) : Bool :=
  reducedOrCancelledByQualifiedDecision && (badFaith || section60Wages)

/-- Section 364. The caller supplies prescribed daily rates starting at the claim date. -/
def indemnityInterest (benefitGrantedAfterRefusal amountIncreased : Bool)
    (interestBearingAmount : Rat) (dailyRates : List Rat) : Rat :=
  if benefitGrantedAfterRefusal || amountIncreased then
    BodilyInjuryAndDeathBenefits.capitalizeDaily interestBearingAmount dailyRates -
      interestBearingAmount
  else 0

/-- Section 365. The ordinary error route checks administrative review, and the
section 360 route also checks whether the matter is before the Tribunal. -/
def errorReconsiderationAvailable (chapterIX errorToCorrect section358_3Decision
    withinSection360 contestedBeforeTribunal : Bool) (daysSinceDecision : Nat) : Bool :=
  !chapterIX && errorToCorrect && !section358_3Decision &&
    !(withinSection360 && contestedBeforeTribunal) && daysSinceDecision ≤ 90

def newFactReconsiderationAvailable (chapterIX essentialFactUnknownWhenDecided : Bool)
    (daysSinceFactBecameKnown : Nat) : Bool :=
  !chapterIX && essentialFactUnknownWhenDecided && daysSinceFactBecameKnown ≤ 90

def priorNoticeComplies (priorNotifiedPersons allInformedBeforeReconsideration : Bool) : Bool :=
  !priorNotifiedPersons || allInformedBeforeReconsideration

/-- Section 366. Apply these provisions with necessary modifications. -/
def provisionsApplyingToReconsideration : List Nat := [361, 363, 364]

/-- Section 366.1. Only Tribunal expenses for proceedings under this Act are in scope. -/
def tribunalExpenseWithinContributionScope (proceedingUnderThisAct expenseIncurredByTribunal :
    Bool) : Bool :=
  proceedingUnderThisAct && expenseIncurredByTribunal

end QuebecLaw.IndustrialAccidents.ReviewEffectsAndReconsideration
