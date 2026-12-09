namespace QuebecLaw.LabourStandards

def section93StandardOfPublicOrder (standardUnderActOrRegulations
    statutoryDerogationPermitted : Bool) : Bool :=
  standardUnderActOrRegulations && !statutoryDerogationPermitted

def section93ClauseAbsolutelyNull (clauseInAgreementOrDecree
    contravenesApplicableStandard statutoryDerogationPermitted : Bool) : Bool :=
  clauseInAgreementOrDecree && contravenesApplicableStandard && !statutoryDerogationPermitted

def section94MoreAdvantageousTermPermitted (termInAgreementOrDecree
    conditionMoreAdvantageousForEmployee : Bool) : Bool :=
  termInAgreementOrDecree && conditionMoreAdvantageousForEmployee

inductive Section95ObligationRoute where
  | employerContractedWithSubcontractor (throughIntermediary : Bool)
  | placementAgencyContractAndClientUsesEmployeeServices
  deriving Repr, DecidableEq

inductive Section95SolidaryDebtor where
  | employer
  | subcontractor
  | intermediary
  | personnelPlacementAgency
  | clientEnterprise
  deriving Repr, DecidableEq

def section95SolidaryDebtors (pecuniaryObligationUnderActOrRegulation : Bool)
    (route : Section95ObligationRoute) : List Section95SolidaryDebtor :=
  if !pecuniaryObligationUnderActOrRegulation then []
  else
    match route with
    | .employerContractedWithSubcontractor true => [.employer, .subcontractor, .intermediary]
    | .employerContractedWithSubcontractor false => [.employer, .subcontractor]
    | .placementAgencyContractAndClientUsesEmployeeServices => [.personnelPlacementAgency, .clientEnterprise]

def section96ClaimSurvivesWithSolidarity (alienationOrConcessionOfAllOrPart
    civilClaimArisesUnderActOrRegulation unpaidAtTransfer : Bool) : Bool :=
  alienationOrConcessionOfAllOrPart && civilClaimArisesUnderActOrRegulation && unpaidAtTransfer

inductive Section97EnterpriseChange where
  | alienationOrConcessionInWholeOrPart
  | modificationOfJuridicalStructure
  deriving Repr, DecidableEq

def section97LabourStandardsContinue (_change : Section97EnterpriseChange) : Bool :=
  true

def section97_1PriorDisciplineMayBeConsideredDespiteClause (agreementOrDecreeWouldPreventConsideration
    currentMeasureForQualifyingViolenceMisconduct sameEmployeeDisciplinedPreviouslyForQualifyingViolence :
    Bool) : Bool :=
  agreementOrDecreeWouldPreventConsideration && currentMeasureForQualifyingViolenceMisconduct &&
    sameEmployeeDisciplinedPreviouslyForQualifyingViolence

def section98CommissionMayClaimUnpaidWage (employerFailedToPayWageOwing : Bool) : Bool :=
  employerFailedToPayWageOwing

structure Section99PecuniaryClaimBasis (Amount : Type) where
  usualHourlyWage : Amount
  tipsDeclaredAndAttributedUnderTaxationAct : Amount
  deriving Repr, DecidableEq

def section99CommissionClaimBasis (employerFailedToPayOtherPecuniaryBenefitUnderActOrRegulation :
    Bool) (usualHourlyWage tipsDeclaredAndAttributedUnderTaxationAct : Amount) :
    Option (Section99PecuniaryClaimBasis Amount) :=
  if employerFailedToPayOtherPecuniaryBenefitUnderActOrRegulation then
    some ⟨usualHourlyWage, tipsDeclaredAndAttributedUnderTaxationAct⟩
  else none

def section101SettlementAbsolutelyNull (betweenEmployerAndEmployee reducesAmountClaimed : Bool) :
    Bool :=
  betweenEmployerAndEmployee && reducesAmountClaimed

inductive Section102Complainant where
  | employee
  | employeeRightsNonprofit (employeeConsentedInWriting : Bool)
  | other
  deriving Repr, DecidableEq

def section102ComplaintRouteAvailable (subjectToAndConsistentWith123And123_1
    employeeBelievesStatutoryOrRegulatoryRightViolated complaintInWriting : Bool)
    (complainant : Section102Complainant) : Bool :=
  subjectToAndConsistentWith123And123_1 && employeeBelievesStatutoryOrRegulatoryRightViolated &&
    complaintInWriting &&
    match complainant with
    | .employee => true
    | .employeeRightsNonprofit consent => consent
    | .other => false

inductive Section102CollectiveRecourse where
  | noCollectiveAgreementOrDecree
  | subjectToAgreementOrDecree (exhausted : Bool)
  | section87_1ConditionUnderAgreementOrDecree (noRecourseExercised
      discontinuedBeforeFinalDecision : Bool)
  deriving Repr, DecidableEq

def section102CollectiveRecourseCondition : Section102CollectiveRecourse → Bool
  | .noCollectiveAgreementOrDecree => true
  | .subjectToAgreementOrDecree exhausted => exhausted
  | .section87_1ConditionUnderAgreementOrDecree noRecourse discontinued => noRecourse || discontinued

def section103IdentityDisclosureBarApplies (duringInquiry identityOfEmployeeConcernedByComplaint
    employeeConsents : Bool) : Bool :=
  duringInquiry && identityOfEmployeeConcernedByComplaint && !employeeConsents

def section104InquiryDutyCompliant (complaintReceived inquiryMadeWithDueDispatch : Bool) : Bool :=
  !complaintReceived || inquiryMadeWithDueDispatch

end QuebecLaw.LabourStandards
