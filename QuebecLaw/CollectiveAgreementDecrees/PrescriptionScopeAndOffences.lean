namespace QuebecLaw.CollectiveAgreementDecrees

/-- Section 27. The appointed liquidator alone exercises the committee's powers and duties. -/
def ministerMayAppointParityCommitteeLiquidator (decreeCeasedToBeInForce : Bool) : Bool :=
  decreeCeasedToBeInForce

def parityCommitteePropertyMustBeDeliveredToMinister
    (committeeExtinct liquidatorHasRemainingProperty : Bool) : Bool :=
  committeeExtinct || liquidatorHasRemainingProperty

def ministerMayDevoteLiquidationPropertyToSimilarWork
    (remainingPropertyDelivered governmentDesignatedSimilarWork : Bool) : Bool :=
  remainingPropertyDelivered && governmentDesignatedSimilarWork

inductive DecreeCivilPrescriptionOrigin where
  | eachDueDate
  | committeesKnowledgeOfFraud
  deriving DecidableEq

/-- Section 28. One year from the applicable starting event. -/
def decreeCivilPrescriptionOrigin (committeeRecourse qualifyingFraud : Bool) :
    DecreeCivilPrescriptionOrigin :=
  if committeeRecourse && qualifyingFraud then .committeesKnowledgeOfFraud else .eachDueDate

def decreeCivilActionWithinOrdinaryPrescription (withinYearOfApplicableStartingEvent : Bool) :
    Bool :=
  withinYearOfApplicableStartingEvent

/-- Section 28.1. Six months run from mailing the registered notice. -/
def decreePrescriptionInterruptedByComplaintNotice
    (committeeMailedRegisteredNoticeToProfessionalEmployer
      noticeConcernsSection24ComplaintUnderExamination employeeOfEmployer
      withinSixMonthsFromMailing : Bool) : Bool :=
  committeeMailedRegisteredNoticeToProfessionalEmployer &&
    noticeConcernsSection24ComplaintUnderExamination && employeeOfEmployer &&
    withinSixMonthsFromMailing

def decreePrescriptionInterruptedByArbitration
    (arbitrationApplicationMade employeeOfProfessionalEmployer
      finalSection11_4ArbitratorDecisionRendered : Bool) : Bool :=
  arbitrationApplicationMade && employeeOfProfessionalEmployer &&
    !finalSection11_4ArbitratorDecisionRendered

/-- Section 28.2. -/
def governmentMayRegulateDecreeExpensesFeesAndAmounts : Bool := true

inductive UnpaidRehabilitationTrainingSupervisor where
  | santeQuebecForPublicRehabilitationCentre
  | privateRehabilitationCentreUnderGovernanceAct
  | inuitAndNaskapiRehabilitationInstitution
  | creeReceptionCentreClassifiedAsRehabilitationCentre
  | governmentBody
  | other

inductive CollectiveAgreementDecreesActivity where
  | agriculture
  | railwayOperation (underFederalJurisdiction : Bool)
  | railwayOrDependentBuildingConstructionOrReconstruction
  | railwayHotelOperation
  | studentTraining (unpaid underQualifyingEducationalAuthority : Bool)
  | rehabilitationTraining (unpaid : Bool) (supervisor : UnpaidRehabilitationTrainingSupervisor)
  | other

/-- Section 29. The railway exemptions do not extend to construction or hotel operation. -/
def CollectiveAgreementDecreesActivity.excludedBySection29 :
    CollectiveAgreementDecreesActivity → Bool
  | .agriculture => true
  | .railwayOperation federal => federal
  | .studentTraining unpaid responsibleAuthority => unpaid && responsibleAuthority
  | .rehabilitationTraining unpaid supervisor =>
    unpaid && match supervisor with | .other => false | _ => true
  | _ => false

inductive DecreeEmployeeAdverseMeasure where
  | dismissal | suspension | transfer

inductive DecreeProhibitedEmployerReason where
  | gaveCommitteeRepresentativesCoveredInformation
  | coveredComplaintDisclosureStatementOrTestimony
  | intentToRehireInInferiorJobAndEvadeDecreeByLowerWage

/-- Section 30. The employer bears the burden of a good and sufficient reason. -/
def decreeEmployerRetaliationConstitutesOffence
    (_measure : DecreeEmployeeAdverseMeasure) (_reason : DecreeProhibitedEmployerReason)
    (actionBasedOnProhibitedReason employerProvedGoodAndSufficientReason : Bool) : Bool :=
  actionBasedOnProhibitedReason && !employerProvedGoodAndSufficientReason

def decreeRetaliationOrRecordsOffenceFineBounds (secondOrSubsequentConviction : Bool) :
    Nat × Nat :=
  if secondOrSubsequentConviction then (500, 3000) else (200, 500)

inductive DecreeRetaliationComplaintRecipient where
  | tribunal
  | concernedCommittee
  | other

/-- Section 30.1. Filing with the committee on time defeats objection based
    on failure to file with the Administrative Labour Tribunal. -/
def decreeRetaliationComplaintTimely
    (recipient : DecreeRetaliationComplaintRecipient) (daysSinceMeasure : Nat) : Bool :=
  decide (daysSinceMeasure ≤ 45) && match recipient with
    | .other => false
    | _ => true

def tribunalMustSendRetaliationComplaintCopyToCommittee (hasComplaint : Bool) : Bool :=
  hasComplaint

def decreeCommitteeMayAppointComplaintMediator (partiesConsent : Bool) : Bool :=
  partiesConsent

/-- Section 31. Employer has the burden of showing the employee does not qualify. -/
def decreeDismissalPunitiveDamagesMonths
    (dismissedContraryToSection30 dismissedToCompelLowerWageClassification
      employerProvedConditionsNotMet : Bool) : Option Nat :=
  if (dismissedContraryToSection30 || dismissedToCompelLowerWageClassification) &&
      !employerProvedConditionsNotMet then some 3 else none

/-- Section 32. -/
def committeeMemberDutyOffenceFineMaximum
    (committeeMember refusedOrNeglectedOfficeDuties : Bool) : Option Nat :=
  if committeeMember && refusedOrNeglectedOfficeDuties then some 25 else none

inductive DecreeRecordsAndAccessViolation where
  | professionalEmployerFailsToKeepCompulsoryRecords
  | coveredEmployerOrEmployeeFailsToGiveRequiredInformation
  | coveredEmployerOrEmployeeFailsOrDelaysGrantingRequiredAccess
  | coveredEmployerOrEmployeeObstructsOrMistreatsCommitteeRepresentatives
  | other

/-- Section 33. -/
def DecreeRecordsAndAccessViolation.constitutesOffence : DecreeRecordsAndAccessViolation → Bool
  | .other => false
  | _ => true

inductive DecreeFalsificationViolation where
  | destroysAltersOrFalsifiesCoveredRecords (knowingly : Bool)
  | sendsFalseOrInexactInformation (knowingly : Bool)
  | falseWageDesignation (toPayLowerWage : Bool)
  | other

/-- Section 34. -/
def DecreeFalsificationViolation.constitutesOffence : DecreeFalsificationViolation → Bool
  | .destroysAltersOrFalsifiesCoveredRecords condition | .sendsFalseOrInexactInformation condition
  | .falseWageDesignation condition => condition
  | .other => false

/-- Section 35. -/
def decreeQualificationCertificateOffence
    (professionalEmployerOrEmployee contravenedCompulsoryCertificateRegulation : Bool) : Bool :=
  professionalEmployerOrEmployee && contravenedCompulsoryCertificateRegulation

/-- Section 36. -/
def mandatoryWageRebateConstitutesOffence
    (givesAcceptsOrParticipatesInRebate usesBenefitWithPecuniaryValue reducesMandatoryWage :
      Bool) : Bool :=
  givesAcceptsOrParticipatesInRebate && usesBenefitWithPecuniaryValue && reducesMandatoryWage

def decreeCertificateOrWageRebateOffenceFineBounds (secondOrSubsequentConviction : Bool) :
    Nat × Nat :=
  if secondOrSubsequentConviction then (200, 500) else (50, 200)

inductive DecreeIndustrialAction where
  | strike | lockout | slowdown | picketing

/-- Section 37. -/
def decreeIndustrialActionContravenesProhibition
    (_act : DecreeIndustrialAction) (decreeProhibitsAct restrictionViolated : Bool) : Bool :=
  decreeProhibitsAct && restrictionViolated

inductive DecreeIndustrialActionOffenceHistory where
  | firstOffence
  | subsequentWithinTwelveMonths
  | other

def decreeIndustrialActionFineMaximum : DecreeIndustrialActionOffenceHistory → Option Nat
  | .firstOffence => some 100
  | .subsequentWithinTwelveMonths => some 1000
  | .other => none

/-- Section 37.1. -/
def decreeOfficialObstructionOffence
    (obstructedOrHinderedProvisionalAdministratorInvestigatorOrVerifier
      officialWasExercisingActPowersOrFunctions : Bool) : Bool :=
  obstructedOrHinderedProvisionalAdministratorInvestigatorOrVerifier &&
    officialWasExercisingActPowersOrFunctions

inductive DecreeObstructionOffender where
  | naturalPerson
  | legalPerson

def decreeOfficialObstructionFineBounds
    (offender : DecreeObstructionOffender) (subsequentOffence : Bool) : Nat × Nat :=
  let base := match offender with
    | .naturalPerson => (500, 5000)
    | .legalPerson => (1000, 10000)
  if subsequentOffence then (2 * base.1, 2 * base.2) else base

end QuebecLaw.CollectiveAgreementDecrees
