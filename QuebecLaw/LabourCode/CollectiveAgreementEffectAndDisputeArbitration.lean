namespace QuebecLaw.LabourCode

/-- Section 66. The result is a statutory presumption when a definite term is absent. -/
def collectiveAgreementPresumedOneYearTerm (hasFixedDefiniteTerm : Bool) : Bool :=
  !hasFixedDefiniteTerm

/-- Section 67. The coverage includes present and future employees in the certification. -/
def collectiveAgreementBindsEmployee (employeeCoveredByCertification : Bool) : Bool :=
  employeeCoveredByCertification

def certifiedPartiesMayConcludeAnotherAgreementForSameGroup
    (agreementAlreadyConcludedForCertifiedGroup : Bool) : Bool :=
  !agreementAlreadyConcludedForCertifiedGroup

inductive EmployerAssociationAgreementKind where
  | ordinary (employerMemberOrSubsequentlyJoined agreementCanApply : Bool)
  | schoolServicesOrBoards (gaveExclusiveMandateUnderSection11 : Bool)

/-- Section 68. The school-service and school-board association route is distinct. -/
def EmployerAssociationAgreementKind.bindsEmployer : EmployerAssociationAgreementKind → Bool
  | .ordinary member applies => member && applies
  | .schoolServicesOrBoards exclusive => exclusive

/-- Section 69. The association need not prove an assignment of claim. -/
def certifiedAssociationMayExerciseEmployeesAgreementRecourse
    (associationCertified representsEmployee recourseGrantedByCollectiveAgreement : Bool) :
    Bool :=
  associationCertified && representsEmployee && recourseGrantedByCollectiveAgreement

/-- Section 70. Aggregate claim controls jurisdiction both at first instance and on appeal. -/
def severalEmployeesMayCombineRecourses
    (multipleEmployees allRecoursesAgainstSameEmployer : Bool) : Bool :=
  multipleEmployees && allRecoursesAgainstSameEmployer

def combinedEmployeeClaimTotal (claims : List Nat) : Nat := claims.sum

/-- Section 71. Calendar computation and the effect of any interruption are supplied. -/
def collectiveAgreementRecourseUnprescribed
    (arisesFromAgreementOrSubstituteAward withinApplicableSixMonthPeriod : Bool) : Bool :=
  arisesFromAgreementOrSubstituteAward && withinApplicableSixMonthPeriod

def grievanceProcedureInterruptsCollectiveAgreementPrescription (grievanceProcedureInvoked : Bool) :
    Bool :=
  grievanceProcedureInvoked

structure CollectiveAgreementFiling where
  filedWithMinister : Bool
  twoDuplicateOriginalsOrTwoTrueCopiesIncludingSchedules : Bool
  employeesCoveredNumberIndicated : Bool
  applicableSection138RulesMet : Bool

/-- Section 72. The same requirements apply to amendments. -/
def CollectiveAgreementFiling.meetsSection72 (facts : CollectiveAgreementFiling) : Bool :=
  facts.filedWithMinister && facts.twoDuplicateOriginalsOrTwoTrueCopiesIncludingSchedules &&
    facts.employeesCoveredNumberIndicated && facts.applicableSection138RulesMet

def collectiveAgreementRetroactiveEffectiveDate {Date : Type}
    (filingEffective : Bool) (specifiedEffectiveDate : Option Date) (signingDate : Date) :
    Option Date :=
  if filingEffective then some (specifiedEffectiveDate.getD signingDate) else none

def anotherAssociationAcquiresCertificationAfterFilingDefault
    (noFilingWithinSixtyDaysOfSigning appliedAfterSixtyDaysBeforeFiling
      subsequentlyGrantedCertification : Bool) : Bool :=
  noFilingWithinSixtyDaysOfSigning && appliedAfterSixtyDaysBeforeFiling &&
    subsequentlyGrantedCertification

inductive CollectiveAgreementAffiliationWindow where
  | awardExpiration (withinPrecedingNinetyDays : Bool)
  | agreementAtMostThreeYears (withinNinetyDaysBeforeExpirationOrRenewal : Bool)
  | agreementOverThreeYears (withinFirstOneHundredEightyDaysOfCertificationWindow : Bool)

/-- Section 73. Applies where the association or employee group is subject to the prohibition. -/
def CollectiveAgreementAffiliationWindow.permitsSteps : CollectiveAgreementAffiliationWindow → Bool
  | .awardExpiration withinWindow | .agreementAtMostThreeYears withinWindow
  | .agreementOverThreeYears withinWindow => withinWindow

/-- Sections 74–75. Referral follows a joint written application addressed to the Minister. -/
def disputeMustBeSubmittedToArbitrator (partiesAppliedInWritingToMinister : Bool) : Bool :=
  partiesAppliedInWritingToMinister

def ministerMustNotifyPartiesOfDisputeReferral (referringDisputeToArbitration : Bool) : Bool :=
  referringDisputeToArbitration

/-- Section 76. The previous role must be in the same dispute. -/
def labourDisputeArbitratorEligible
    (pecuniaryInterest priorRoleAsAgentAttorneyAdviserOrRepresentative : Bool) : Bool :=
  !pecuniaryInterest && !priorRoleAsAgentAttorneyAdviserOrRepresentative

inductive LabourDisputeArbitratorAppointment where
  | partiesChoice
  | exOfficioFromMinisterialList
  deriving DecidableEq

/-- Section 77. The parties must consult within ten days of notice receipt. -/
def arbitratorConsultationWithinSection77Limit (daysFromNoticeReceipt : Nat) : Bool :=
  decide (daysFromNoticeReceipt ≤ 10)

def labourDisputeArbitratorAppointmentRoute (partiesAgreeOnChoice : Bool) :
    LabourDisputeArbitratorAppointment :=
  if partiesAgreeOnChoice then .partiesChoice else .exOfficioFromMinisterialList

def exOfficioLabourArbitratorListRequirementMet
    (appointeeOnMinisterialList listDrawnOrAmendedAfterCommitteeConsultation : Bool) : Bool :=
  appointeeOnMinisterialList && listDrawnOrAmendedAfterCommitteeConsultation

/-- Section 78. Assessors assist and represent their appointing parties
    during hearing and deliberation. -/
def labourArbitratorOrdinarilyProceedsWithAssessors
    (partiesAgreeOtherwiseWithinFifteenDaysOfAppointment : Bool) : Bool :=
  !partiesAgreeOtherwiseWithinFifteenDaysOfAppointment

def labourAssessorDesignationTimely (daysFromArbitratorAppointment : Nat) : Bool :=
  decide (daysFromArbitratorAppointment ≤ 15)

def labourArbitratorMayProceedWithoutPartysAssessor
    (notDesignatedWithinLimit dulyConvenedButAbsent : Bool) : Bool :=
  notDesignatedWithinLimit || dulyConvenedButAbsent

inductive LabourDisputeAwardComparator where
  | similarUndertakings
  | similarCircumstances
  | otherEmployeesOfUndertaking

/-- Section 79. Comparators are permitted and non-exhaustive. -/
def labourDisputeAwardUsesRequiredStandard (equityAndGoodConscience : Bool) : Bool :=
  equityAndGoodConscience

def labourDisputeArbitratorMayConsiderComparator (_category : LabourDisputeAwardComparator) : Bool :=
  true

/-- Section 80. Assessors are replaced by their appointing parties. -/
def labourDisputeArbitratorReplacedByOriginalProcedure
    (resignedRefusedOrUnableToAct : Bool) : Bool :=
  resignedRefusedOrUnableToAct

def appointingPartyMustReplaceAssessor (resignedRefusedOrUnableToAct : Bool) : Bool :=
  resignedRefusedOrUnableToAct

def labourArbitratorMayContinueAfterAssessorVacancy
    (partyDidNotAppointReplacementWithinTimeSetByArbitrator : Bool) : Bool :=
  partyDidNotAppointReplacementWithinTimeSetByArbitrator

/-- Section 81. -/
def labourDisputeInquiryMeetsSection81
    (proceedsDiligently procedureAndProofModeArbitratorDeemsAppropriate : Bool) : Bool :=
  proceedsDiligently && procedureAndProofModeArbitratorDeemsAppropriate

end QuebecLaw.LabourCode
