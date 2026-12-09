namespace QuebecLaw.LabourCode

def section111_3_publicCertificationApplicationPermitted (publicOrParapublicGroup : Prop)
    (daysBeforeExpiry : Nat) : Prop :=
  publicOrParapublicGroup ∧ 240 ≤ daysBeforeExpiry ∧ daysBeforeExpiry ≤ 270

def section111_3_newAssociationBoundAndSubstituted
    (newAssociationCertified coveredAgreementStillInTerm
      boundAsIfNamed replacesFormerAssociationInRelatedProceedings : Prop) : Prop :=
  (newAssociationCertified ∧ coveredAgreementStillInTerm) →
    boundAsIfNamed ∧ replacesFormerAssociationInRelatedProceedings

def section111_3_decisionTiming (filingPeriodEnd decisionDate expiryDate : Nat) : Prop :=
  filingPeriodEnd ≤ decisionDate ∧ decisionDate ≤ expiryDate

def section111_3_section39_1SecondParagraphApplies (decisionUnderThisSection : Prop) : Prop :=
  decisionUnderThisSection

def section111_4_affiliationMeasuresPermitted (coveredAssociationOrEmployeeGroup : Prop)
    (daysBeforeExpiry : Nat) : Prop :=
  coveredAssociationOrEmployeeGroup ∧ 180 ≤ daysBeforeExpiry ∧ daysBeforeExpiry ≤ 270

def section111_6_nationalCoordinationActCompliance
    (coveredEmployerInEducationHigherEducationOrHealthAndSocialServices
      agreementNegotiatedAndAgreedUnderCoordinationAct : Prop) : Prop :=
  coveredEmployerInEducationHigherEducationOrHealthAndSocialServices →
    agreementNegotiatedAndAgreedUnderCoordinationAct

def section111_7_negotiationsBeginOneHundredEightyDaysBeforeExpiry
    (negotiationStart expiryDate : Nat) : Prop :=
  negotiationStart + 180 = expiryDate

def section111_10_essentialService (interruptionMayEndangerPublicHealthOrSafety : Prop) : Prop :=
  interruptionMayEndangerPublicHealthOrSafety

def section111_10_dutyToMaintainEssentialServices (institutionEmployeesOnStrike
    essentialServicesMaintained : Prop) : Prop :=
  institutionEmployeesOnStrike → essentialServicesMaintained

structure InstitutionEssentialServiceCriteria where
  distributedByCareUnitAndTypeOfCareOrService : Prop
  normalIntensiveCareAndEmergencyOperationsWhereApplicable : Prop
  freeAccessToInstitutionServices : Prop

def InstitutionEssentialServiceCriteria.satisfied (criteria : InstitutionEssentialServiceCriteria) :
    Prop :=
  criteria.distributedByCareUnitAndTypeOfCareOrService ∧
    criteria.normalIntensiveCareAndEmergencyOperationsWhereApplicable ∧
    criteria.freeAccessToInstitutionServices

def section111_10_1_negotiationRequired (certifiedAssociationAndInstitutionNegotiate : Prop) :
    Prop :=
  certifiedAssociationAndInstitutionNegotiate

def section111_10_1_agreedNegotiationParametersAllowed
    (agreedByAssociationOrItsGroupAndInstitutionOrRepresentative : Prop) : Prop :=
  agreedByAssociationOrItsGroupAndInstitutionOrRepresentative

def section111_10_1_agreementRequirements (criteria : InstitutionEssentialServiceCriteria)
    (sentToTribunalForApproval : Prop) : Prop :=
  criteria.satisfied ∧ sentToTribunalForApproval

def section111_10_1_tribunalMayDesignateFacilitator (ownInitiative orPartyRequest : Prop) : Prop :=
  ownInitiative ∨ orPartyRequest

def section111_10_2_informationRequestRequirements
    (tribunalOrCertifiedAssociationRequested specifiesInformationRequired : Prop) : Prop :=
  tribunalOrCertifiedAssociationRequested ∧ specifiesInformationRequired

def section111_10_2_informationCommunicationDuty (qualifyingRequest receivedRelevantInformationBoth
    : Prop) (workingDaysAfterReceipt : Nat) : Prop :=
  qualifyingRequest → receivedRelevantInformationBoth ∧ workingDaysAfterReceipt ≤ 10

def section111_10_3_listSubmissionDuty (noAgreement
    associationSentListToTribunalForApproval : Prop) (criteria : InstitutionEssentialServiceCriteria) :
    Prop :=
  noAgreement → associationSentListToTribunalForApproval ∧ criteria.satisfied

def section111_10_3_excessStaffingMakesListAbsolutelyNull
    (employeesSpecified usualEmployeeCountRequired : Nat) : Prop :=
  usualEmployeeCountRequired < employeesSpecified

def section111_10_4_sufficiencyAssessmentDuty (agreementOrListReceived
    tribunalAssessedSufficiencyUnderApplicableCriteria : Prop) : Prop :=
  agreementOrListReceived → tribunalAssessedSufficiencyUnderApplicableCriteria

def section111_10_4_attendanceDuty (tribunalConvenedParties partiesAttend : Prop) : Prop :=
  tribunalConvenedParties → partiesAttend

inductive NonCompliantInstitutionServicesResponse where
  | recommendAmendment | approveWithAmendments

def section111_10_5_tribunalResponseGround (tribunalFindsAgreementOrListNonCompliant : Prop)
    (_response : NonCompliantInstitutionServicesResponse) : Prop :=
  tribunalFindsAgreementOrListNonCompliant

def section111_10_6_approvedListAmendmentRequirement (approvedListAmended
    tribunalRequestedAmendment : Prop) : Prop :=
  approvedListAmended → tribunalRequestedAmendment

def section111_10_6_laterAgreementPrevails (agreementReachedAfterListFiled
    laterAgreementApprovedByTribunal : Prop) : Prop :=
  agreementReachedAfterListFiled ∧ laterAgreementApprovedByTribunal

def section111_10_7_deemedApprovedAsFiled (ninetyDaysFromTribunalReceiptElapsed
    tribunalRuledOnSufficiencyWithinPeriod : Prop) : Prop :=
  ninetyDaysFromTribunalReceiptElapsed ∧ ¬ tribunalRuledOnSufficiencyWithinPeriod

def section111_10_7_tribunalMayAmendDeemedApproval (deemedApproved
    amendmentNeededForComplianceWithApplicableCriteria : Prop) : Prop :=
  deemedApproved ∧ amendmentNeededForComplianceWithApplicableCriteria

def section111_10_8_derogationProhibited (approvedListOrAgreement derogatesFromItsProvisions : Prop) :
    Prop :=
  approvedListOrAgreement ∧ derogatesFromItsProvisions

def section111_11_priorNoticeRequirements (writtenStatesPlannedStrikeOrLockoutTime
    ministerAndOtherPartyNotified tribunalNoticeApplicable tribunalNotified : Prop)
    (clearWorkingDaysNotice : Nat) : Prop :=
  writtenStatesPlannedStrikeOrLockoutTime ∧ ministerAndOtherPartyNotified ∧
    (tribunalNoticeApplicable → tribunalNotified) ∧ 7 ≤ clearWorkingDaysNotice

def section111_11_noticeRenewalTiming (priorIndicatedDay renewalDay : Nat) : Prop :=
  priorIndicatedDay < renewalDay

def section111_11_essentialWorkerConditionChangeProhibited (employerChangesConditions
    affectedEmployeesProvideEssentialServices partiesAgreed : Prop) : Prop :=
  employerChangesConditions ∧ affectedEmployeesProvideEssentialServices ∧ ¬ partiesAgreed

def section111_12_institutionalStrikeThresholdsMet
    (tribunalApproved listOrAgreementDeemedApproved : Prop)
    (daysSinceTransmissionToEmployer : Nat) : Prop :=
  (tribunalApproved ∨ listOrAgreementDeemedApproved) ∧ 90 ≤ daysSinceTransmissionToEmployer

def section111_13_institutionalLockoutProhibited (institutionDeclaresLockout : Prop) : Prop :=
  institutionDeclaresLockout

def section111_13_usualServiceDuty (providesUsualServices accessAndDeliveryNormsUnchanged : Prop)
    (_apprehendedStrike : Prop) : Prop :=
  providesUsualServices ∧ accessAndDeliveryNormsUnchanged

def section111_13_tribunalMayExerciseDivisionFourPowers (contravenesSection111_13 : Prop) : Prop :=
  contravenesSection111_13

def section111_14_strikeAndLockoutProhibited (concernsLocalArrangementUnderNationalCoordinationAct :
    Prop) : Prop :=
  concernsLocalArrangementUnderNationalCoordinationAct

end QuebecLaw.LabourCode
