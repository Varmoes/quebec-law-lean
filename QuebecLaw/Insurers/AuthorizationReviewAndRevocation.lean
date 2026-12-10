namespace QuebecLaw.Insurers.AuthorizationReviewAndRevocation

/-- Compare the absolute variation with the positive preceding fiscal-year-end asset value. -/
def operationDeemedInsignificant (coveredOperation : Prop)
    (assetVariation precedingFiscalYearEndAssets : Nat) : Prop :=
  coveredOperation ∧ 0 < precedingFiscalYearEndAssets ∧
    100 * assetVariation ≤ 5 * precedingFiscalYearEndAssets

def reviewNoticeCompliant (daysBeforeFirstOperation : Nat)
    (authorityForm costsAndFeesFiled : Prop) : Prop :=
  30 ≤ daysBeforeFirstOperation ∧ authorityForm ∧ costsAndFeesFiled

structure AmalgamationNotice where
  partyNamesAndAddresses : Prop
  successorNameFormAndHeadOffice : Prop
  existingActivityClasses : Prop
  requiredStatementOfSuccessorActivityClasses : Prop
  otherRequiredInformation : Prop
  initialApplicationInformationAndDocuments : Prop

def amalgamationNoticeCompliant (n : AmalgamationNotice) : Prop :=
  n.partyNamesAndAddresses ∧ n.successorNameFormAndHeadOffice ∧ n.existingActivityClasses ∧
    n.requiredStatementOfSuccessorActivityClasses ∧ n.otherRequiredInformation ∧
    n.initialApplicationInformationAndDocuments

def jointAmalgamationNoticeAllowed (authorizedInsurers : Nat) : Prop := 1 < authorizedInsurers

def regulatorChangeNoticeCompliant (description nameAndAddress preciseApplicableActs
    changedHeadOfficeIfApplicable otherRequiredInformation : Prop) : Prop :=
  description ∧ nameAndAddress ∧ preciseApplicableActs ∧ changedHeadOfficeIfApplicable ∧
    otherRequiredInformation

def restructuringNoticeCompliant (description requiredFormActGroupsAndHeadOffice informationRequired
    initialApplicationInformationForEachQuebecSuccessor
    requestedDocumentsForEachQuebecSuccessor : Prop) : Prop :=
  description ∧ requiredFormActGroupsAndHeadOffice ∧ informationRequired ∧
    initialApplicationInformationForEachQuebecSuccessor ∧ requestedDocumentsForEachQuebecSuccessor

def renameNoticeCompliant (currentNameAndAddress proposedName : Prop) : Prop :=
  currentNameAndAddress ∧ proposedName

def assetTransactionNoticeCompliant (proposedTransactionAndAssetsDescribed
    partyNamesAndAddresses otherRequiredInformation : Prop) : Prop :=
  proposedTransactionAndAssetsDescribed ∧ partyNamesAndAddresses ∧ otherRequiredInformation

def federationWithdrawalNoticeCompliant (mutualCompanyNameAddress federationNameHeadOfficeAddress
    otherRequiredInformation : Prop) : Prop :=
  mutualCompanyNameAddress ∧ federationNameHeadOfficeAddress ∧ otherRequiredInformation

def reviewMustOccur (statutoryNoticeReceived : Prop) : Prop := statutoryNoticeReceived

def operationNoticePublished (statutoryNoticeReceived section146Paragraph5Operation : Prop) :
    Prop :=
  statutoryNoticeReceived ∧ ¬ section146Paragraph5Operation

def reviewTimingCompliant (earlyReceipt actedOnReceipt actedByThirtyDayCutoff : Prop) : Prop :=
  (earlyReceipt → actedByThirtyDayCutoff) ∧ (¬ earlyReceipt → actedOnReceipt)

def undertakingMayBeRequired (authorityConsidersNecessaryToEnsureCompliance : Prop) :
    Prop := authorityConsidersNecessaryToEnsureCompliance

def authorizationBecomesSuccessors (insurerResultsFromOperation authorityConsidersRevocationOrSuspensionNecessary :
    Prop) : Prop :=
  insurerResultsFromOperation ∧ ¬ authorityConsidersRevocationOrSuspensionNecessary

def applicationForRevocationStillRequired (operationInvolvesVoluntaryRevocation : Prop) :
    Prop := operationInvolvesVoluntaryRevocation

def applicationForAuthorizationStillRequired (activityRequiresAuthorization
    alreadyAuthorized : Prop) : Prop :=
  activityRequiresAuthorization ∧ ¬ alreadyAuthorized

inductive AuthorizationAction where
  | grant | revoke | suspend | attachConditionOrRestriction

def governingChapter : AuthorizationAction → Nat
  | .grant => 2
  | _ => 10

inductive RevocationRoute where
  | byLaw | authorityInitiative | grantedApplication

def revocationVoluntary : RevocationRoute → Bool
  | .grantedApplication => true
  | _ => false

def revocationFull : RevocationRoute → Bool → Bool
  | .byLaw, _ => true
  | _, expresslyPartial => !expresslyPartial

def revocationFinal (revoked stillBoundByAffectedContracts : Prop) : Prop :=
  revoked ∧ ¬ stillBoundByAffectedContracts

def authorizedPendingFinalRevocation (revoked stillBoundByAffectedContracts : Prop) : Prop :=
  revoked ∧ stillBoundByAffectedContracts

/-- Applies during suspension or pending final revocation, to post-revocation contracts,
offers or invitations within an affected class. -/
def coveredNewContractActivityAllowed (withinRestrictedClass
    honoursExistingPolicyholderOrParticipantRight : Prop) : Prop :=
  ¬ withinRestrictedClass ∨ honoursExistingPolicyholderOrParticipantRight

def revocationByLaw (dissolvedOrLiquidatedDueToExternalCause : Prop) : Prop :=
  dissolvedOrLiquidatedDueToExternalCause

def automaticRevocationNoticeCompliant (dissolvedOrLiquidated notifiedAuthorityWithoutDelay :
    Prop) : Prop :=
  dissolvedOrLiquidated → notifiedAuthorityWithoutDelay

structure Grounds where
  currentOrImminentBreachOfAdministeredAct : Prop
  repeatedUnsatisfactoryInsuranceContractPerformance : Prop
  seriousReasonForControllingInfluenceInterference : Prop
  noAuthorizedQuebecActivityForAtLeastThreeYears : Prop
  externalLawBreachReportedAndContraryToPrudentManagement : Prop
  complianceProgramOrReportFailure : Prop

def statutoryGroundPresent (g : Grounds) : Prop :=
  g.currentOrImminentBreachOfAdministeredAct ∨ g.repeatedUnsatisfactoryInsuranceContractPerformance ∨
    g.seriousReasonForControllingInfluenceInterference ∨ g.noAuthorizedQuebecActivityForAtLeastThreeYears ∨
    g.externalLawBreachReportedAndContraryToPrudentManagement ∨ g.complianceProgramOrReportFailure

def forcedActionPermitted (grounds : Grounds) (authorityConsidersPublicInterest : Prop) : Prop :=
  statutoryGroundPresent grounds ∧ authorityConsidersPublicInterest

def remedialConditionPermitted (grounds : Grounds) (supportsRemedy neededForCompliance : Prop) :
    Prop :=
  statutoryGroundPresent grounds ∧ supportsRemedy ∧ neededForCompliance

def priorNoticeCompliant (writtenSection5Notice : Prop) (daysToSubmitObservations : Nat) :
    Prop := writtenSection5Notice ∧ 10 ≤ daysToSubmitObservations

inductive TribunalResult where
  | confirm | quash

def tribunalChallengeTimely (section164Or165Decision : Prop) (daysSinceNotification : Nat) :
    Prop := section164Or165Decision ∧ daysSinceNotification ≤ 30

def revocationPublicationDue (revocation automaticRevocation contestPeriodExpired : Prop) :
    Prop := revocation ∧ (automaticRevocation ∨ contestPeriodExpired)

def voluntaryRevocationWithOutstandingContractsAllowed (remainsBound
    necessaryArrangementsForAuthorizedSuccessorAtPlannedCessation : Prop) : Prop :=
  remainsBound ∨ necessaryArrangementsForAuthorizedSuccessorAtPlannedCessation

def revocationApplicationFiledCompliantly (application writtenNotice prescribedDocuments fees :
    Prop) : Prop := application ∧ writtenNotice ∧ prescribedDocuments ∧ fees

def revocationApplicationContentsCompliant (fullOrPartialSpecified partialRequested classesListed
    successorArrangementsDescribedIfAny otherPrescribedInformation : Prop) : Prop :=
  fullOrPartialSpecified ∧ (partialRequested → classesListed) ∧ successorArrangementsDescribedIfAny ∧
    otherPrescribedInformation

def applicationNoticeContentsCompliant (activitiesToCease intendedCessationDate
    successorNamesAndAddressesIfApplicable : Prop) : Prop :=
  activitiesToCease ∧ intendedCessationDate ∧ successorNamesAndAddressesIfApplicable

def applicationPublicationCompliant (published successorNamed allAffectedContractHolders
    allAffectedGroupParticipants allAffectedSegregatedFundRightsHolders : Prop) : Prop :=
  published ∧ (successorNamed →
    allAffectedContractHolders ∧ allAffectedGroupParticipants ∧ allAffectedSegregatedFundRightsHolders)

def voluntaryRevocationGrantPermitted (noAffectedContracts canContinueThroughMaturityLawfully
    successorArrangementsAdequateAndProtectRecipients requiredNoticesSent
    federationMutualAndFederationWouldFailObligations : Prop) : Prop :=
  (noAffectedContracts ∨ canContinueThroughMaturityLawfully ∨
    (successorArrangementsAdequateAndProtectRecipients ∧ requiredNoticesSent)) ∧
    ¬ federationMutualAndFederationWouldFailObligations

def decisionAttestationCompliant (documentSentToInsurer publishedInBulletin : Prop) : Prop :=
  documentSentToInsurer ∧ publishedInBulletin

structure InsurerRegisterFields where
  nameAndApplicableOfficesOrReciprocalRepresentative : Prop
  attorneyIfApplicable : Prop
  authorizedClassesAndRestrictions : Prop
  recognizedCompensationBodies : Prop
  actuaryAndAuditorNamesAndAddresses : Prop
  financialGroupNameOrMembership : Prop
  otherInformationUsefulToPublic : Prop

def registerFieldsCompliant (row : InsurerRegisterFields) : Prop :=
  row.nameAndApplicableOfficesOrReciprocalRepresentative ∧ row.attorneyIfApplicable ∧
    row.authorizedClassesAndRestrictions ∧ row.recognizedCompensationBodies ∧
    row.actuaryAndAuditorNamesAndAddresses ∧ row.financialGroupNameOrMembership ∧
    row.otherInformationUsefulToPublic

def registerInformationOpposable (enteredByRelevantTime : Prop) : Prop :=
  enteredByRelevantTime

def registerInformationProvesContents (enteredByRelevantTime thirdPersonInGoodFaith : Prop) :
    Prop := enteredByRelevantTime ∧ thirdPersonInGoodFaith

end QuebecLaw.Insurers.AuthorizationReviewAndRevocation
