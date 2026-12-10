import Std.Internal.Rat

namespace QuebecLaw.FinancialCooperatives.AdministrationCostsAndPenalties

open Std.Internal (Rat)

/-- Section 591. Classes bearing Authority administration costs. -/
def AdministrationCostsAllocatedTo
    (federation independentCreditUnion : Prop) : Prop :=
  federation ∨ independentCreditUnion

/-- Section 592. Literal minimum plus proportional amount for positive aggregate asset base. -/
def IndependentUnionAssessment
    (annualMinimum : Rat) (unionAverage totalAverage : Rat) : Option Rat :=
  if totalAverage > 0 then some (annualMinimum + totalAverage * (unionAverage / totalAverage)) else none

/-- Section 593. Literal sum of member minimums plus proportional amount for positive aggregate asset base. -/
def FederationAssessment
    (sumOfMemberMinimums : Rat) (membersAverage totalAverage : Rat) : Option Rat :=
  if totalAverage > 0 then some (sumOfMemberMinimums + totalAverage * (membersAverage / totalAverage)) else none

/-- Section 594. Average of opening and closing assets of preceding year. -/
def AverageAssets
    (beginningAssets endingAssets : Rat) : Rat :=
  (beginningAssets + endingAssets) / 2

/-- Section 595. Required reports from federation or independent union for assessment. -/
def AssessmentInformationDutySatisfied
    (federationOrIndependentUnion authorityRequiresInformation furnished : Prop) : Prop :=
  federationOrIndependentUnion ∧ authorityRequiresInformation → furnished

/-- Section 596. Federation request triggers member payment. -/
def MemberAssessmentPaymentRequired
    (memberCreditUnion federationRequested : Prop) : Prop :=
  memberCreditUnion ∧ federationRequested

/-- Section 599. Fee regulation power for formalities, measures and document services. -/
def GovernmentMayPrescribeFormalityFees
    (formalityOrMeasureUnderActOrRegulation examinationOrReproduction : Prop) : Prop :=
  formalityOrMeasureUnderActOrRegulation ∨ examinationOrReproduction

/-- Section 600. Substitution power after sixty days from formal notice. -/
def GovernmentMayAdoptFederationStandards
    (formalNoticeToFederation concernsMandatory369Standards : Prop) (daysElapsed : Nat) : Prop :=
  formalNoticeToFederation ∧ concernsMandatory369Standards ∧ 60 ≤ daysElapsed

/-- Section 601. Class-specific rules may be prescribed while exercising regulatory powers. -/
def GovernmentMayTailorRulesByClass
    (exercisingRegulatoryPowers : Prop) : Prop :=
  exercisingRegulatoryPowers

/-- Section 601.1. Authority regulation power over business and management practices. -/
def AuthorityMayRegulatePractices
    (financialServicesCooperativeBusinessOrManagementPractice : Prop) : Prop :=
  financialServicesCooperativeBusinessOrManagementPractice

/-- Section 601.2. Publication and thirty-day waiting period before submission or making regulation. -/
def DraftRegulationMayAdvance
    (publishedWithRequiredBulletinNotice : Prop) (daysSincePublication : Nat) : Prop :=
  publishedWithRequiredBulletinNotice ∧ 30 ≤ daysSincePublication

/-- Section 601.3. Government regulation prescribes Authority-regulation formality fees. -/
def AuthorityFormalityFeeSourceSatisfied
    (feePrescribedByGovernmentRegulation : Prop) : Prop :=
  feePrescribedByGovernmentRegulation

/-- Section 601.4. Statutory first-tier amounts in dollars. -/
def FirstTierPenalty
    (naturalPerson : Bool) : Nat :=
  if naturalPerson then 250 else 1000

/-- Section 601.5. Statutory second-tier amounts in dollars. -/
def SecondTierPenalty
    (naturalPerson : Bool) : Nat :=
  if naturalPerson then 500 else 2500

/-- Section 601.6. Statutory five-thousand-dollar amount. -/
def ThirdTierPenaltyAmount
    (amountDollars : Nat) : Prop :=
  amountDollars = 5000

/-- Section 601.7. Statutory amounts for noncompliance with Authority order or decision. -/
def OrderNonCompliancePenalty
    (naturalPerson : Bool) : Nat :=
  if naturalPerson then 2000 else 10000

/-- Section 601.8. One additional failure for each continuation day after the initial day. -/
def AdditionalDailyFailures
    (continuingDaysIncludingInitial : Nat) : Nat :=
  continuingDaysIncludingInitial - 1

/-- Section 601.9. Applicable section 601.7 ceiling for prescribed penalties. -/
def RegulatoryPenaltyWithinCeiling
    (naturalPerson : Bool) (amountDollars : Nat) : Prop :=
  amountDollars ≤ OrderNonCompliancePenalty naturalPerson

/-- Section 601.10. Notice urges immediate measures and identifies possible penalty. -/
def NoticeOfNonComplianceContentSatisfied
    (callsForImmediateRemedy mentionsPenaltyPossibility : Prop) : Prop :=
  callsForImmediateRemedy ∧ mentionsPenaltyPossibility

/-- Section 601.11. Two-year prescription measured from failure. -/
def PenaltyWithinPrescription
    (elapsedWithinTwoYearsFromFailure : Prop) : Prop :=
  elapsedWithinTwoYearsFromFailure

/-- Section 601.12. Bar after penal proceeding for matching party, provision, day and facts. -/
def ParallelPenaltyBarApplies
    (penalProceedingsCommenced sameParty sameProvision sameDay sameFacts : Prop) : Prop :=
  penalProceedingsCommenced ∧ sameParty ∧ sameProvision ∧ sameDay ∧ sameFacts

/-- Section 601.13. Default interest starts on day 31 after notification. -/
def DefaultClaimInterestMayAccrue
    (otherwiseProvided : Prop) (daysAfterNotice : Nat) : Prop :=
  ¬ otherwiseProvided ∧ 31 ≤ daysAfterNotice

/-- Section 601.14. Written request by responsible party within thirty days. -/
def AdministrativePenaltyReviewTimely
    (responsibleParty appliedInWriting : Prop) (daysAfterNotice : Nat) : Prop :=
  responsibleParty ∧ appliedInWriting ∧ daysAfterNotice ≤ 30

/-- Section 601.15. Opportunity for submissions and ordinary record-based decision rule. -/
def RecordBasedReviewProcedureSatisfied
    (opportunityForObservationsAndDocuments otherProcedureDeemedNecessary decisionBasedOnRecord : Prop) : Prop :=
  opportunityForObservationsAndDocuments ∧ (otherProcedureDeemedNecessary ∨ decisionBasedOnRecord)

/-- Section 601.16. Form, service and contest notice requirements. -/
def ReviewDecisionContentsSatisfied
    (clearConciseWritten reasoned notified contestRightAndDeadlineStated : Prop) : Prop :=
  clearConciseWritten ∧ reasoned ∧ notified ∧ contestRightAndDeadlineStated

/-- Section 601.17. Contest of confirmation by responsible party within sixty days. -/
def PenaltyReviewContestTimely
    (reviewConfirmsPenalty responsibleParty : Prop) (daysAfterNotification : Nat) : Prop :=
  reviewConfirmsPenalty ∧ responsibleParty ∧ daysAfterNotification ≤ 60

/-- Section 601.18. Solidary liability triggered by payment default for applicable roles, subject to diligence defence. -/
def SolidaryPenaltyLiabilityApplies
    (partyDefaulted cooperative : Prop) (director officer manager dueCareAndDiligenceEstablished : Prop) : Prop :=
  partyDefaulted ∧ (officer ∨ (cooperative ∧ manager) ∨ (¬ cooperative ∧ director)) ∧ ¬ dueCareAndDiligenceEstablished

end QuebecLaw.FinancialCooperatives.AdministrationCostsAndPenalties
