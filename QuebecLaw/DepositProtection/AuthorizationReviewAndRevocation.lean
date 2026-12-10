namespace QuebecLaw.DepositProtection.AuthorizationReviewAndRevocation

def operationNoticeRequired (reviewableOperation alsoAuthorizedInsurerOrTrust
    equivalentStatutoryNoticeFiled : Prop) : Prop :=
  reviewableOperation ∧ ¬ (alsoAuthorizedInsurerOrTrust ∧ equivalentStatutoryNoticeFiled)

def operationNoticeCompliant (daysBeforeFirstOperation : Nat)
    (authorityForm prescribedCostsAndFeesFiled : Prop) : Prop :=
  30 ≤ daysBeforeFirstOperation ∧ authorityForm ∧ prescribedCostsAndFeesFiled

def amalgamationNoticeCompliant (partiesNamesAddresses successorNameFormAndHeadOffice
    otherRequiredInformation initialApplicationInformationAndDocuments : Prop) : Prop :=
  partiesNamesAddresses ∧ successorNameFormAndHeadOffice ∧ otherRequiredInformation ∧
    initialApplicationInformationAndDocuments

def jointAmalgamationNoticePermitted (authorizedInstitutionCount : Nat) : Prop :=
  1 < authorizedInstitutionCount

def homeRegulatorNoticeCompliant (operationDescription nameAndAddress preciseGoverningActs
    changedHeadOfficeIfApplicable otherRequiredInformation : Prop) : Prop :=
  operationDescription ∧ nameAndAddress ∧ preciseGoverningActs ∧ changedHeadOfficeIfApplicable ∧
    otherRequiredInformation

def structuralOperationNoticeCompliant (description legalFormActGroupsAndHeadOfficeIfApplicable
    otherRequiredInformation initialApplicationInformationForEachQuebecSuccessor
    requiredDocumentsForEachQuebecSuccessor : Prop) : Prop :=
  description ∧ legalFormActGroupsAndHeadOfficeIfApplicable ∧ otherRequiredInformation ∧
    initialApplicationInformationForEachQuebecSuccessor ∧ requiredDocumentsForEachQuebecSuccessor

def renameNoticeCompliant (currentNameAddress proposedName : Prop) : Prop :=
  currentNameAddress ∧ proposedName

def assetOperationNoticeCompliant (acquisitionOrTransferAndAssetsDescribed partiesNamedAndAddressed
    otherRequiredInformation : Prop) : Prop :=
  acquisitionOrTransferAndAssetsDescribed ∧ partiesNamedAndAddressed ∧ otherRequiredInformation

def operationNoticeMustBePublished (receivedNotice section29Paragraph5 : Prop) : Prop :=
  receivedNotice ∧ ¬ section29Paragraph5

def operationReviewRequired (receivedNotice : Prop) : Prop := receivedNotice

def authorizationTransfers (successorFromOperation authorityConsidersSuspensionOrRevocationNeeded :
    Prop) : Prop :=
  successorFromOperation ∧ ¬ authorityConsidersSuspensionOrRevocationNeeded

def separateRevocationApplicationRequired (operationInvolvesVoluntaryRevocation : Prop) :
    Prop := operationInvolvesVoluntaryRevocation

def separateAuthorizationApplicationRequired (operationInvolvesAuthorizedActivity
    currentlyHasRequiredAuthorization : Prop) : Prop :=
  operationInvolvesAuthorizedActivity ∧ ¬ currentlyHasRequiredAuthorization

inductive AuthorizationDisposition where
  | grant | revoke | suspend | attachConditionsOrRestrictions

def governingChapter : AuthorizationDisposition → Nat
  | .grant => 2
  | _ => 11

inductive RevocationRoute where
  | operationOfLaw | authorityInitiative | grantedApplication

def voluntaryRevocation : RevocationRoute → Bool
  | .grantedApplication => true
  | _ => false

def revocationFinal (revoked stillOwesCoveredDeposits : Prop) : Prop :=
  revoked ∧ ¬ stillOwesCoveredDeposits

def stillAuthorizedDuringRevocation (revoked stillOwesCoveredDeposits : Prop) : Prop :=
  revoked ∧ stillOwesCoveredDeposits

def newDepositActivityPermittedDuringRestriction (honoursDepositorRightUnderExistingContract :
    Prop) : Prop := honoursDepositorRightUnderExistingContract

def revokedByLaw (dissolvedLiquidatedOrWoundUpFromExternalCause
    forcedRevocationOfInsurerOrTrustAuthorization : Prop) : Prop :=
  dissolvedLiquidatedOrWoundUpFromExternalCause ∨ forcedRevocationOfInsurerOrTrustAuthorization

def immediateInstitutionNoticeRequired (dissolvedLiquidatedOrWoundUpFromExternalCause : Prop) :
    Prop := dissolvedLiquidatedOrWoundUpFromExternalCause

structure ForcedActionGrounds where
  currentOrImminentNoncomplianceWithAdministeredAct : Prop
  unjustifiedMaturityRepaymentOrInterestDefault : Prop
  seriousReasonToExpectControllingInfluenceInterference : Prop
  noQuebecDepositActivitiesForThreeYears : Prop
  reportedOutsideActBreachContraryToPrudentManagement : Prop
  complianceProgramOrReportFailure : Prop

def forcedActionGroundPresent (g : ForcedActionGrounds) : Prop :=
  g.currentOrImminentNoncomplianceWithAdministeredAct ∨
  g.unjustifiedMaturityRepaymentOrInterestDefault ∨
  g.seriousReasonToExpectControllingInfluenceInterference ∨ g.noQuebecDepositActivitiesForThreeYears ∨
  g.reportedOutsideActBreachContraryToPrudentManagement ∨ g.complianceProgramOrReportFailure

def forcedRevocationOrSuspensionPermitted (authorityConsidersPublicInterest : Prop)
    (grounds : ForcedActionGrounds) : Prop :=
  authorityConsidersPublicInterest ∧ forcedActionGroundPresent grounds

def remedialConditionsPermitted (grounds : ForcedActionGrounds)
    (supportsRemedy requiredForCompliance : Prop) : Prop :=
  forcedActionGroundPresent grounds ∧ supportsRemedy ∧ requiredForCompliance

def writtenPriorNoticeCompliant (section5NoticeGivenInWriting : Prop)
    (daysToMakeObservations : Nat) : Prop :=
  section5NoticeGivenInWriting ∧ 10 ≤ daysToMakeObservations

def tribunalContestTimely (decisionUnder31Or31_1 : Prop) (daysSinceNotification : Nat) :
    Prop := decisionUnder31Or31_1 ∧ daysSinceNotification ≤ 30

inductive TribunalDisposition where
  | confirm | quash

def depositorDisclosureAndPublicityRemovalRequired (authorizationSuspendedOrRevoked
    section34PolicySuspendedCancelledOrRescinded : Prop) : Prop :=
  authorizationSuspendedOrRevoked ∨ section34PolicySuspendedCancelledOrRescinded

def authorityRevocationPublicationDue (suspensionOrRevocation operationOfLaw
    contestTimeExpired : Prop) : Prop :=
  suspensionOrRevocation ∧ (operationOfLaw ∨ contestTimeExpired)

def voluntaryRevocationAllowedWhileDepositsOwed (continuesToOweDeposits
    successorArrangedToAssumeAtPlannedCessation : Prop) : Prop :=
  continuesToOweDeposits ∨ successorArrangedToAssumeAtPlannedCessation

def voluntaryApplicationPackageCompliant (applicationFiled writtenNotice prescribedDocuments
    costsAndFees : Prop) : Prop :=
  applicationFiled ∧ writtenNotice ∧ prescribedDocuments ∧ costsAndFees

def voluntaryApplicationContentsCompliant (successorArrangementsDescribedIfAny
    otherPrescribedInformation : Prop) : Prop :=
  successorArrangementsDescribedIfAny ∧ otherPrescribedInformation

def voluntaryApplicationNoticeCompliant (cessationDate successorNamesAddressesIfApplicable :
    Prop) : Prop := cessationDate ∧ successorNamesAddressesIfApplicable

def voluntaryApplicationPublicationCompliant (bulletinPublished successorExists
    institutionSentPublishedNoticeToEachDepositor : Prop) : Prop :=
  bulletinPublished ∧ (successorExists → institutionSentPublishedNoticeToEachDepositor)

def voluntaryRevocationMayBeGranted (noDepositsOwed
    canRetainUntilMaturityLawfullyWithoutNewDeposits adequateProtectiveSuccessorArrangements
    noticeSentToDepositors : Prop) : Prop :=
  noDepositsOwed ∨ canRetainUntilMaturityLawfullyWithoutNewDeposits ∨
    (adequateProtectiveSuccessorArrangements ∧ noticeSentToDepositors)

def decisionNoticeCompliant (attestingDocumentSentToInstitution publishedInBulletin : Prop) :
    Prop := attestingDocumentSentToInstitution ∧ publishedInBulletin

structure RegisterEntryFacts where
  namesAndApplicableOfficeAddresses : Prop
  attorneyIfApplicable : Prop
  restrictionsIfAny : Prop
  designatedAuditorNameAndAddress : Prop
  groupNameOrMembers : Prop
  otherUsefulPublicInformation : Prop

def registerEntryCompliant (f : RegisterEntryFacts) : Prop :=
  f.namesAndApplicableOfficeAddresses ∧ f.attorneyIfApplicable ∧ f.restrictionsIfAny ∧
    f.designatedAuditorNameAndAddress ∧ f.groupNameOrMembers ∧ f.otherUsefulPublicInformation

def registerEntryOpposable (enteredByRelevantDate : Prop) : Prop := enteredByRelevantDate

def registerEntryProvesContents (enteredByRelevantDate thirdPersonInGoodFaith : Prop) :
    Prop := enteredByRelevantDate ∧ thirdPersonInGoodFaith

def changeDeclarationRequired (registerChangeRequired authorityOtherwiseInformedUnderAct :
    Prop) : Prop := registerChangeRequired ∧ ¬ authorityOtherwiseInformedUnderAct

def changeDeclarationTimely (daysAfterTriggeringEvent : Nat) : Prop :=
  daysAfterTriggeringEvent ≤ 30

end QuebecLaw.DepositProtection.AuthorizationReviewAndRevocation
