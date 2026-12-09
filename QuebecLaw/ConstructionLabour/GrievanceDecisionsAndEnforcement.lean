namespace QuebecLaw.ConstructionLabour

def grievanceInquiryEvidenceExclusive (contraryAgreement : Bool) : Bool := !contraryAgreement

def grievanceDisciplinaryVariationAvailable (disciplinary contraryAgreement : Bool) : Bool :=
  disciplinary && !contraryAgreement

def settledGrievanceIssueMustBeRecordedAndExcluded (partiesAgreed : Bool) : Bool :=
  partiesAgreed

def grievanceDecisionFormComplies (written givesReasons : Bool) : Bool :=
  written && givesReasons

/-- The extension is supplied only when previously agreed in writing for a precise duration. -/
def grievanceDecisionDeadline (agreementDeadline writtenExtension : Option Nat) : Nat :=
  agreementDeadline.getD (60 + writtenExtension.getD 0)

def lateGrievanceDecisionOrderAvailable (deadline elapsed : Nat) (partyMotion : Bool) : Bool :=
  deadline < elapsed && partyMotion

def grievanceDecisionBindsPartiesAndHasNoAppeal : Bool := true

def grievanceDecisionEffective (filed : Bool) : Bool := filed

def grievanceDecisionDispatchComplies (duplicateOriginalsOrTrueCopies : Nat)
    (eachPartySentCopyAtFiling : Bool) : Bool :=
  duplicateOriginalsOrTrueCopies = 2 && eachPartySentCopyAtFiling

def grievanceDecisionDispatchOrderAvailable (partyMotion filed allPartiesSentCopy : Bool) :
    Bool :=
  partyMotion && (!filed || !allPartiesSentCopy)

def secretaryMayCertifyArbitrationDecision (properlyFiled : Bool) : Bool := properlyFiled

def grievanceHomologationAvailable (authenticCopyAtDistrictClerk eligibleApplicant
    labourCourt judicialVacation labourCourtNotSitting superiorCourtJudge : Bool) : Bool :=
  authenticCopyAtDistrictClerk && eligibleApplicant &&
    (labourCourt || (superiorCourtJudge && (judicialVacation || labourCourtNotSitting)))

def homologatedGrievanceExecutory (homologated : Bool) (fullFollowingDays : Nat) : Bool :=
  homologated && fullFollowingDays ≥ 15

def commissionExclusiveWorkforceNormComplaintReceiver (coveredNorm section107_5Exception : Bool) :
    Bool :=
  coveredNorm && !section107_5Exception

inductive ConstructionCommissionDecision where
  | refuseCredentialIssueOrRenewal
  | inappropriateCredentialIssueOrRenewal
  | refuseReinstatementAfterRegulatoryCancellation
  | denyRegionalHiringAuthorization
  | refuseEmployerApplicationForEmployeeCredential
  | refuseCancelOrInappropriatelyConditionExemption
  | refuseSection36Card
  | denyExaminationAdmission
  | inappropriateEmployeeTrainingLevel
  deriving DecidableEq

def constructionCommissionDecisionContestAvailable (decision : ConstructionCommissionDecision)
    (contestantIsEmployer employerMustApplyForExemption : Bool) : Bool :=
  match decision with
  | .denyRegionalHiringAuthorization | .refuseEmployerApplicationForEmployeeCredential =>
    contestantIsEmployer
  | .refuseCancelOrInappropriatelyConditionExemption =>
    !employerMustApplyForExemption || contestantIsEmployer
  | _ => true

def contractorDisregardApplicationTimely (qualifyingConviction : Bool)
    (filingElapsed noticeElapsed : Nat) : Bool :=
  qualifyingConviction && filingElapsed ≤ 30 && noticeElapsed ≤ 30

def contractorDisregardOrderAvailable (applicationTimely provedGoodFaithMisinterpretation
    provedNoIntentToEvade : Bool) : Bool :=
  applicationTimely && (provedGoodFaithMisinterpretation || provedNoIntentToEvade)

def regulatoryDecisionContestAvailable (aggrieved section123_1RegulatoryDecision
    regulationProvidesRemedy : Bool) : Bool :=
  aggrieved && section123_1RegulatoryDecision && regulationProvidesRemedy

def commissionMayStartEmployeeClaim (eligibleClaim noSuitServedByDeadline : Bool)
    (elapsedFromDueDate : Nat) : Bool :=
  eligibleClaim && noSuitServedByDeadline && elapsedFromDueDate ≥ 15

def commissionMayContinueEmployeeClaim (eligibleClaim employeeServedSuit : Bool)
    (inactiveDays : Nat) : Bool :=
  eligibleClaim && employeeServedSuit && inactiveDays ≥ 15

def commissionMonthlyReportAdditionPercent (firstFailure : Bool) : Nat :=
  if firstFailure then 20 else 40

def commissionRemittanceAdditionPercent (daysLate : Nat) : Nat :=
  if daysLate = 0 then 0 else if daysLate ≤ 7 then 7 else if daysLate ≤ 14 then 11 else 20

def commissionInvestigatorMustIdentifyAndProduceCertificate (exercise81eOrF requested : Bool) :
    Bool :=
  exercise81eOrF && requested

def commissionWrittenInformationResponseClearDays : Nat := 10

def commissionSection81_0_1RequestAvailable
    (writtenRequest section7_2Person association necessaryForDuties : Bool) : Bool :=
  writtenRequest && (section7_2Person || association) && necessaryForDuties

def certifiedCommissionCopyHasOriginalProbativeForce
    (examined filed certifiedByChairOrDesignee : Bool) : Bool :=
  (examined || filed) && certifiedByChairOrDesignee

inductive CommissionRecoveryAllocation where
  | representativeAssociations | employersAssociation | commission | designatedFund
  deriving DecidableEq

inductive CommissionRecoveryComponent where
  | unionDues | employerContribution | section81c2LevyOrAddition | remainder
  deriving DecidableEq

def allocateSection81c1OrC2Recovery : CommissionRecoveryComponent → CommissionRecoveryAllocation
  | .unionDues => .representativeAssociations
  | .employerContribution => .employersAssociation
  | .section81c2LevyOrAddition => .commission
  | .remainder => .designatedFund

def section82RegulationFormComplies (approvedByGovernment publishedInGazette : Bool) : Bool :=
  approvedByGovernment && publishedInGazette

def section82OrdinaryLevyCapPercent : Nat := 1

def employerLiableForCompulsoryPayrollLevyOrAssessment (requiredToWithhold : Bool) : Bool :=
  requiredToWithhold

def section82_2InterestApplies (section82cLevy section82fContributionOrAssessment : Bool) : Bool :=
  section82cLevy || section82fContributionOrAssessment

def section82_2InterestCapitalized : Bool := false

inductive ConstructionInspectionOffence where
  | refuseOrNeglectRegisterInformation | denyOrDelayRecordAccess | failRequiredRetention
  | denyOrDelaySiteOrEstablishmentAccess
  deriving DecidableEq

def section83InspectionOffence (conduct : ConstructionInspectionOffence)
    (employer employee : Bool) : Bool :=
  match conduct with
  | .refuseOrNeglectRegisterInformation => employer || employee
  | .denyOrDelayRecordAccess | .failRequiredRetention => employer
  | .denyOrDelaySiteOrEstablishmentAccess => true

def constructionInspectionFineRange (individual : Bool) : Nat × Nat :=
  if individual then (1000, 10000) else (3000, 60000)

def section83_1ContinuingOffence (employer employee validSection81fRequest failedToComply : Bool) :
    Bool :=
  (employer || employee) && validSection81fRequest && failedToComply

def section83_2ContinuingOffence (validSection81_0_1Request failedToComply : Bool) : Bool :=
  validSection81_0_1Request && failedToComply

end QuebecLaw.ConstructionLabour
