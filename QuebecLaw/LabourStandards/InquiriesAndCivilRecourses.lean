namespace QuebecLaw.LabourStandards

def section105_commissionMayInquireOnOwnInitiative : Prop := True

def section106_mayDeclineInquiry (complaintFrivolous madeInBadFaith : Prop) : Prop :=
  complaintFrivolous ∨ madeInBadFaith

def section107_refusalOrGroundlessNoticeDuty
    (refusedUnder106 orFoundGroundless noticeToComplainantByRegisteredMail statesReasons
      informsOfReviewRight : Prop) : Prop :=
  (refusedUnder106 ∨ orFoundGroundless) →
    noticeToComplainantByRegisteredMail ∧ statesReasons ∧ informsOfReviewRight

def section107_1_reviewRequestRequirements (complainantRequestedInWriting : Prop)
    (daysFromReceipt : Nat) : Prop :=
  complainantRequestedInWriting ∧ daysFromReceipt ≤ 30

def section107_1_reviewDecisionRequirement (finalDecisionByRegisteredMail : Prop)
    (daysFromReceivingApplication : Nat) : Prop :=
  finalDecisionByRegisteredMail ∧ daysFromReceivingApplication ≤ 30

inductive PublicInquiryPowerOrImmunity where
  | applicablePowerOrImmunityOtherThanImprisonment | imposeImprisonment

def section108_inquiryPowerOrImmunity (commissionOrDesignee inquiryUnder104Or105 : Prop) :
    PublicInquiryPowerOrImmunity → Prop
  | .applicablePowerOrImmunityOtherThanImprisonment => commissionOrDesignee ∧ inquiryUnder104Or105
  | .imposeImprisonment => False

def section108_authorityCertificateDuty (commissionAuthorizedInquiryIntoActOrRegulation
    certificateRequested producesChairSignedCertificate : Prop) : Prop :=
  (commissionAuthorizedInquiryIntoActOrRegulation ∧ certificateRequested) →
    producesChairSignedCertificate

def section109_mayInspect (commissionOrDesignee inquiryOngoing workplaceOrEmployerEstablishment
    reasonableTime : Prop) : Prop :=
  commissionOrDesignee ∧ inquiryOngoing ∧ workplaceOrEmployerEstablishment ∧ reasonableTime

def section109_mayRequireInformationOrDocument
    (commissionOrDesignee inquiryOngoing relatesToActOrRegulationApplication : Prop) : Prop :=
  commissionOrDesignee ∧ inquiryOngoing ∧ relatesToActOrRegulationApplication

def section110_mayCopy (section109Document examinedByOrProducedToCommissionOrDesignee : Prop) :
    Prop :=
  section109Document ∧ examinedByOrProducedToCommissionOrDesignee

def section110_copyAdmissibleWithOriginalProbativeValue
    (copyOfQualifyingDocument certifiedTrueByChairOrDesignee : Prop) : Prop :=
  copyOfQualifyingDocument ∧ certifiedTrueByChairOrDesignee

def section111_demandAndNoticeDuty (commissionAfterInquiryConsidersAmountOwedUnderActOrRegulation
    writtenDemandForPaymentToCommission simultaneousNoticeToEmployeeStatesAmountClaimed : Prop) :
    Prop :=
  commissionAfterInquiryConsidersAmountOwedUnderActOrRegulation →
    writtenDemandForPaymentToCommission ∧ simultaneousNoticeToEmployeeStatesAmountClaimed

def section111_paymentDeadlineDaysFromSending : Nat := 20

def section112_commissionMayPay (employerFailedToPayWithinDemandPeriod
    caseWithinRegulationUnder29_6 paymentWithinSection39_6Limits : Prop) : Prop :=
  employerFailedToPayWithinDemandPeriod ∧ caseWithinRegulationUnder29_6 ∧ paymentWithinSection39_6Limits

def section112_subrogationAmountLimit (commissionPaidAmount subrogatedAmount : Nat) : Prop :=
  subrogatedAmount ≤ commissionPaidAmount

def section113_commissionMayActForEmployee (section111PeriodExpired : Prop) : Prop :=
  section111PeriodExpired

def section113_commissionMayExerciseDirectorRecourse (employeeHasRecourseAgainstDirector : Prop) :
    Prop := employeeHasRecourseAgainstDirector

def section114_additionalClaim (exercisesSection112Or113Recourse : Prop)
    (amountDue additionalAmount : Nat) : Prop :=
  exercisesSection112Or113Recourse ∧ 5 * additionalAmount = amountDue

def section114_additionalAmountBelongsEntirelyToCommission : Prop := True

def section114_interestStart (demandNoticeSentOn : Nat) : Nat := demandNoticeSentOn

def section114_interestUsesTaxAdministrationAct28Rate (usesApplicableRate : Prop) : Prop :=
  usesApplicableRate

def section115_prescriptionStart (loggingEmployee : Bool)
    (dueDate firstMayAfterWorkPerformed : Nat) : Nat :=
  if loggingEmployee then firstMayAfterWorkPerformed else dueDate

def section115_civilActionPrescriptionYears : Nat := 1

def section116_inquiryNoticeSuspendsForAllEmployerEmployees (commissionSentRegisteredInquiryNotice
    toEmployer : Prop) : Prop :=
  commissionSentRegisteredInquiryNotice ∧ toEmployer

def section116_suspensionMonthsFromMailing : Nat := 6

inductive LabourStandardsFraudGround where
  | falseRequiredRegisterEntry | falseRegistrationSystemEntry | secretRebate | otherFraud

def section118_commissionRecoursePrescriptionStart (_ground : LabourStandardsFraudGround)
    (commissionLearnedOfFraudOn : Nat) : Nat :=
  commissionLearnedOfFraudOn

def section119_employeeRecoursesMayBeJoined (severalEmployees sameEmployerOrDirectorsOfSameEntity
    employeesOrCommissionBroughtSuit : Prop) : Prop :=
  severalEmployees ∧ sameEmployerOrDirectorsOfSameEntity ∧ employeesOrCommissionBroughtSuit

def section119_amountForJurisdiction {Claim : Type} (claims : List Claim) (amount : Claim → Nat) :
    Nat :=
  (claims.map amount).sum

def section119_1_heardAndDecidedByPreference (civilCourtProceedingUnderAct : Prop) : Prop :=
  civilCourtProceedingUnderAct

def section120_employerMustRemitToCommission (commissionDemandReceived employeeBroughtOwnAction :
    Prop) : Prop :=
  commissionDemandReceived ∧ ¬ employeeBroughtOwnAction

def section121_employeeRemittanceDuty (collectionInExerciseOfEmployeeRecourse
    subjectToSection112And114FirstParagraph satisfiedApplicableEmployeeRemittance : Prop) : Prop :=
  (collectionInExerciseOfEmployeeRecourse ∧ subjectToSection112And114FirstParagraph) →
    satisfiedApplicableEmployeeRemittance

def section121_assistanceRepaymentDeductionDuty (responsibleMinisterRequested
    section90RepayableAmountDeducted amountRemittedToMinister : Prop) : Prop :=
  responsibleMinisterRequested → section90RepayableAmountDeducted ∧ amountRemittedToMinister

def section121_1_writtenComplaintRequirements (employeeBelievesCoveredDistinction
    inWriting filedWithinTwelveMonthsOfKnowledge employeeFiledOrEligibleNonprofitWithWrittenConsent :
    Prop) : Prop :=
  employeeBelievesCoveredDistinction ∧ inWriting ∧ filedWithinTwelveMonthsOfKnowledge ∧
    employeeFiledOrEligibleNonprofitWithWrittenConsent

def section121_1_tribunalFilingPreventsCommissionFilingObjection
    (timelyFiledAtAdministrativeLabourTribunal : Prop) : Prop :=
  timelyFiledAtAdministrativeLabourTribunal

def section121_2_agreementOrDecreeRecourseRequirement
    (employeeSubjectToCollectiveAgreementOrDecree provedNoRecourseUsed
      provedDiscontinuedBeforeFinalDecision : Prop) : Prop :=
  employeeSubjectToCollectiveAgreementOrDecree →
    provedNoRecourseUsed ∨ provedDiscontinuedBeforeFinalDecision

def section121_3_diligentInquiryDuty (complaintReceived inquiryMadeWithDueDispatch
    appliesAdaptedSections103Through110And123_3 : Prop) : Prop :=
  complaintReceived → inquiryMadeWithDueDispatch ∧ appliesAdaptedSections103Through110And123_3

def section121_4_postRefusalReferralRequestRequirements
    (refusalUnder107Or107_1 writtenRequestToCommission
    byEmployeeOrOrganizationWithEmployeeWrittenConsent : Prop) (daysFromDecision : Nat) : Prop :=
  refusalUnder107Or107_1 ∧ writtenRequestToCommission ∧
    byEmployeeOrOrganizationWithEmployeeWrittenConsent ∧ daysFromDecision ≤ 30

def section121_5_commissionMustRefer
    (inquiryEnded noSettlement commissionAgreesToPursue referredWithoutDelay : Prop) : Prop :=
  (inquiryEnded ∧ noSettlement ∧ commissionAgreesToPursue) → referredWithoutDelay

def section121_6_commissionMayRepresentEmployee (proceedingUnderDivisionBeforeLabourTribunal : Prop) :
    Prop :=
  proceedingUnderDivisionBeforeLabourTribunal

def section121_7_adaptedTribunalRulesAndLabourCode100_12Apply
    (usesApplicableLabourTribunalActProvisions usesLabourCode100_12WithAdaptations : Prop) : Prop :=
  usesApplicableLabourTribunalActProvisions ∧ usesLabourCode100_12WithAdaptations

inductive ProhibitedDistinctionRemedy where
  | endDistinction | pensionOrOtherBenefits | indemnityForResultingLoss | other

def section121_8_tribunalMayOrderRemedy (foundProhibitedDistinction tribunalFindsFairAndReasonable
    allCircumstancesConsidered : Prop) (_remedy : ProhibitedDistinctionRemedy) : Prop :=
  foundProhibitedDistinction ∧ tribunalFindsFairAndReasonable ∧ allCircumstancesConsidered

end QuebecLaw.LabourStandards
