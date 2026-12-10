namespace QuebecLaw.FinancialDistribution.FirmRecordsComplaintsAndOversight

inductive CommissionRecipient where
  | firm | independentRepresentative | independentPartnership | regulatedRealEstateBrokerOrAgency
  | regulatedSecuritiesDealerOrAdviser | authorizedDepositInstitution | bank
  | authorizedForeignBank | authorizedTrustCompany | insurer | financialServicesFederation | other

inductive InspectionPower where
  | enterEstablishment | examineOrCopyFirmRecords | requireActivityDocument

/-- Section 90. Minimum client information retention period. -/
def clientRetentionCompliant
    (requiredMinimum actualPeriod : Nat) : Prop :=
  requiredMinimum ≤ actualPeriod

/-- Section 91. Limit representative and employee access to necessary information. -/
def internalInformationAccessCompliant
    (representativeOrEmployee canAccess informationNecessaryForActivities : Prop) : Prop :=
   (representativeOrEmployee ∧ canAccess) → informationNecessaryForActivities

/-- Section 92. Purpose-unrelated access requires specific consent even with legacy consent. -/
def unrelatedFileAccessCompliant
    (representativeOrEmployee canAccess unrelatedPurpose specificConsent : Prop) : Prop :=
   (representativeOrEmployee ∧ canAccess ∧ unrelatedPurpose) → specificConsent

/-- Section 93. Prescribed notice that consent is freely given and revocable at any time. -/
def specificConsentRequestCompliant
    (seeksSpecificConsent givesPrescribedNotice statingFreeChoiceAndRevocableAnyTime : Prop) : Prop :=
  seeksSpecificConsent → (givesPrescribedNotice ∧ statingFreeChoiceAndRevocableAnyTime)

/-- Section 94. Firm cannot refuse business solely for withholding specific consent. -/
def soleConsentRefusalBar
    (firmRefusesToDoBusiness soleGroundClientRefusesSpecificConsent : Prop) : Prop :=
  firmRefusesToDoBusiness ∧ soleGroundClientRefusesSpecificConsent

/-- Section 95. Firm may collect noncash deposits for qualifying institution through insurance representative, with onward deposit duty. -/
def depositCollectionCompliant
    (viaInsuranceRepresentative forAuthorizedInstitutionOrCDICMemberBank cash depositedWithSameInstitutionOrBank : Prop) : Prop :=
  viaInsuranceRepresentative ∧ forAuthorizedInstitutionOrCDICMemberBank ∧ ¬ cash ∧ depositedWithSameInstitutionOrBank

/-- Section 97. Franchise concession only between firms in grantor’s registered sector. -/
def franchiseConcessionAllowed
    (grantorFirm registeredInSector granteeFirm : Prop) : Prop :=
  grantorFirm ∧ registeredInSector ∧ granteeFirm

/-- Section 100. Sharing requires listed recipients, regulated manner and register. -/
def commissionSharingCompliant
    (firmReceivedCommission : Prop) (recipient : CommissionRecipient) (sharedAsPrescribed enteredInRegister : Prop) : Prop :=
  firmReceivedCommission ∧ recipient ≠ .other ∧ sharedAsPrescribed ∧ enteredInRegister

/-- Section 101. Financial planning firm or partnership designation and separate service-description route. -/
def financialPlanningBrandingAllowed
    (singleSectorFirmOrIndependentPartnership allRepresentativesFinancialPlanners : Prop) : Prop :=
  singleSectorFirmOrIndependentPartnership ∧ allRepresentativesFinancialPlanners

/-- Section 102. Premium payment deemed directly to insurer; payment by insurer to firm does not discharge until rightful recipient receives it. -/
def premiumDeemedPaidToInsurer
    (paidToFirmOrFirmRepresentative forAccountOfInsurer : Prop) : Prop :=
  paidToFirmOrFirmRepresentative ∧ forAccountOfInsurer

/-- Section 103. Fair processing, policy and register, with firm adoption where not fully prescribed. -/
def firmComplaintHandlingCompliant
    (fairlyProcesses followsPolicy maintainsRegister policyFullySpecifiedByRegulation firmAdoptedPolicy : Prop) : Prop :=
  fairlyProcesses ∧ followsPolicy ∧ maintainsRegister ∧ (¬ policyFullySpecifiedByRegulation → firmAdoptedPolicy)

/-- Section 103.1. Policy criteria, record creation and rules, public summary and appropriate dissemination. -/
def complaintPolicyPublicationCompliant
    (specifiesRegisterableComplaintCharacteristics providesRecordsAndRules summaryCoversRequiredElements hasWebsite postsSummaryOnline disseminatesAppropriately : Prop) : Prop :=
  specifiesRegisterableComplaintCharacteristics ∧ providesRecordsAndRules ∧ summaryCoversRequiredElements ∧ (hasWebsite → postsSummaryOnline) ∧ disseminatesAppropriately

/-- Section 103.2. Ten-day registration notice stating date and examination right. -/
def complaintNoticeCompliant
    (daysAfterRegistration : Nat) (sentNotice statesRegistrationDate statesReviewRight : Prop) : Prop :=
  daysAfterRegistration ≤ 10 ∧ sentNotice ∧ statesRegistrationDate ∧ statesReviewRight

/-- Section 103.3. Complainant may request examination. Firm must transfer to Authority or qualifying mutual federation. -/
def complaintReviewRequestAvailable
    (complaintRegistered dissatisfiedWithProcessingOrOutcome : Prop) : Prop :=
  complaintRegistered ∧ dissatisfiedWithProcessingOrOutcome

/-- Section 103.4. Authority examination and consensual no-fee dispute resolution with combined 60-day limit unless extended by consent. -/
def mediationOrConciliationCompliant
    (daysFromFirstSession : Nat) (initialPartyConsent consentToExtension freeOfCharge : Prop) : Prop :=
  initialPartyConsent ∧ freeOfCharge ∧ (daysFromFirstSession ≤ 60 ∨ consentToExtension)

/-- Section 103.5. Default evidentiary bar, with separate mediator noncompellability and access restriction. -/
def sessionMaterialInadmissible
    (saidOrWrittenInSession judicialOrAdministrativeAdjudication partiesAgreeOtherwise : Prop) : Prop :=
  saidOrWrittenInSession ∧ judicialOrAdministrativeAdjudication ∧ ¬ partiesAgreeOtherwise

/-- Section 103.6. Sender authorization needed notwithstanding Access Act sections 9 and 83. -/
def authorityComplaintRecordDisclosureCompliant
    (authorityCommunicatesComplaintRecord sendingFirmAuthorized : Prop) : Prop :=
  authorityCommunicatesComplaintRecord → sendingFirmAuthorized

/-- Section 103.7. Report number and nature of complaints on prescribed date for designated period. -/
def complaintReportCompliant
    (sentOnAuthorityDate coversAuthorityPeriod reportsNumber reportsNature : Prop) : Prop :=
  sentOnAuthorityDate ∧ coversAuthorityPeriod ∧ reportsNumber ∧ reportsNature

/-- Section 104. Prompt written termination notice, with activity reasons where applicable. -/
def representativeTerminationNoticeCompliant
    (terminatedAssociation promptlyNotifiedAuthorityInWriting activityRelatedReasons transmittedReasons : Prop) : Prop :=
  terminatedAssociation → (promptlyNotifiedAuthorityInWriting ∧ (activityRelatedReasons → transmittedReasons))

/-- Section 105. Notify Authority of covered activity-related reasons for ending business. -/
def businessTerminationReasonsDisclosureCompliant
    (ceasesBusinessWithCoveredFirmRepresentativeOrPartnership forCoveredActivityReasons informsAuthorityOfReasons : Prop) : Prop :=
   (ceasesBusinessWithCoveredFirmRepresentativeOrPartnership ∧ forCoveredActivityReasons) → informsAuthorityOfReasons

/-- Section 106. Firm produces required material relating to activities on AMF request. -/
def authorityInformationProductionCompliant
    (authorityRequestsInformationAboutFirmActivities informationForwarded : Prop) : Prop :=
  authorityRequestsInformationAboutFirmActivities → informationForwarded

/-- Section 107. Firm inspection frequency as Authority considers necessary for compliance. -/
def inspectionAuthorized
    (authorityConsidersNecessaryToEnsureActAndRegulationCompliance : Prop) : Prop :=
  authorityConsidersNecessaryToEnsureActAndRegulationCompliance

/-- Section 108. Identification and credential on request. -/
def inspectorIdentificationCompliant
    (requested producesIdentification showsAuthorityCredential : Prop) : Prop :=
  requested → (producesIdentification ∧ showsAuthorityCredential)

/-- Section 109. Establishment access, records review and copies, and document requirement. -/
def inspectorPowers
    (authorizedInspector : Prop) (power : InspectionPower) (firmEstablishmentAtReasonableTime firmRecord concernsFirmActivity : Prop) : Prop :=
  authorizedInspector ∧ (match power with | .enterEstablishment => firmEstablishmentAtReasonableTime | .examineOrCopyFirmRecords => firmRecord | .requireActivityDocument => concernsFirmActivity)

/-- Section 110. Inspector may verify access rights for authorized-only access. -/
def accessRightsVerificationAllowed
    (inspector checksAuthorizedAccessOnly : Prop) : Prop :=
  inspector ∧ checksAuthorizedAccessOnly

/-- Section 111. Bars hindrance including misleading that hinders. -/
def inspectionObstructionProhibited
    (inspectorPerformingWork hindrance : Prop) : Prop :=
  inspectorPerformingWork ∧ hindrance

/-- Section 112. Required records produced independent of storage medium and access means. -/
def requiredRecordsProductionCompliant
    (authorityOrInspectorValidlyRequiresRecords recordsProduced : Prop) : Prop :=
  authorityOrInspectorValidlyRequiresRecords → recordsProduced

/-- Section 113. Inspector reports client personal information protection findings to Access Commission. -/
def privacyInspectionReportingCompliant
    (findingsConcernProtectionOfClientPersonalInformation reportedToAccessCommission : Prop) : Prop :=
  findingsConcernProtectionOfClientPersonalInformation → reportedToAccessCommission

/-- Section 114.1. AMF order triggers firm-funded auditor review and prompt delivery. -/
def directedAuditCompliance
    (authorityOrdersFirm toAuditOrReviewAtFirmExpense deliveredToAuthorityAsSoonAsPracticable : Prop) : Prop :=
  authorityOrdersFirm → (toAuditOrReviewAtFirmExpense ∧ deliveredToAuthorityAsSoonAsPracticable)

/-- Section 115. Tribunal registration or certificate measures for established misconduct or public protection. -/
def tribunalRegistrationMeasureAllowed
    (factsEstablished coveredActorContravenedOrAided publicProtectionNecessitates : Prop) : Prop :=
  factsEstablished ∧ (coveredActorContravenedOrAided ∨ publicProtectionNecessitates)

/-- Section 115.1. Tribunal may prohibit firm director/officer role for up to five years on specified grounds. -/
def directorOfficerProhibitionAllowed
    (years : Nat) (civilCode329Ground sanctionUnderDistributionDerivativesOrSecuritiesAct : Prop) : Prop :=
  years ≤ 5 ∧ (civilCode329Ground ∨ sanctionUnderDistributionDerivativesOrSecuritiesAct)

/-- Section 92. Consent is specific only with a dedicated form and scoped authorization. -/
def specificConsent (givenOnDedicatedForm authorizesRepresentativeOrEmployeeAccess : Prop) :
    Prop :=
  givenOnDedicatedForm ∧ authorizesRepresentativeOrEmployeeAccess

/-- Section 101. Service-description eligibility is distinct from the firm designation. -/
def mayDescribeAsOfferingFinancialPlanning (firmOrIndependentPartnershipActsThroughPlanner
    firmActsWithoutNaturalPersonIntermediary employsPlanner : Prop) : Prop :=
  firmOrIndependentPartnershipActsThroughPlanner ∨
    (firmActsWithoutNaturalPersonIntermediary ∧ employsPlanner)

/-- Section 102. Payment routed through a firm discharges only at final receipt. -/
def insurerDischargedForPaymentViaFirm (paysFirmForInsuredOrBeneficiary recipientReceivedMoney :
    Prop) : Prop :=
  paysFirmForInsuredOrBeneficiary ∧ recipientReceivedMoney

/-- Section 103.3. A qualifying mutual federation receives the file in place of the AMF. -/
def requestedReviewRoutedCorrectly (validRequest authorizedInsurerInMutualFederationGroup
    sentToAuthority sentToFederation : Prop) : Prop :=
  validRequest → ((authorizedInsurerInMutualFederationGroup → sentToFederation) ∧
    (¬ authorizedInsurerInMutualFederationGroup → sentToAuthority))

/-- Section 103.4. AMF must examine the records routed to it. -/
def authorityExaminationRequired (complaintRecordSentToAuthority : Prop) : Prop :=
  complaintRecordSentToAuthority

/-- Section 103.5. The mediator or conciliator is not compellable for protected matter. -/
def mediationCompulsionBar (conciliatorOrMediator judicialOrAdministrativeAdjudication
    informationLearnedOrDocumentObtainedInRole : Prop) : Prop :=
  conciliatorOrMediator ∧ judicialOrAdministrativeAdjudication ∧
    informationLearnedOrDocumentObtainedInRole

def mediationRecordNotAccessible (documentInConciliationOrMediationRecord : Prop) : Prop :=
  documentInConciliationOrMediationRecord

/-- Sections 104–105. An authorized disclosure of the reasons does not itself incur civil liability. -/
def terminationDisclosureCivilProtection (informedAuthorityOfReasonsUnder104Or105 : Prop) :
    Prop :=
  informedAuthorityOfReasonsUnder104Or105

/-- Section 109. A qualifying custodian must produce records and permit inspection on request. -/
def inspectionCustodianCompliant (custodyPossessionOrControl inspectorRequests
    producedRecords permittedExamination : Prop) : Prop :=
  (custodyPossessionOrControl ∧ inspectorRequests) →
    producedRecords ∧ permittedExamination

/-- Section 115. Mortgage ethics penalties have a distinct minimum and maximum. -/
def tribunalPenaltyAllowed (amountDollars : Nat) (factsEstablished contravenedOrAided
    mortgageEthicsRuleUnder202One : Prop) : Prop :=
  factsEstablished ∧ contravenedOrAided ∧
    (mortgageEthicsRuleUnder202One → 2000 ≤ amountDollars ∧ amountDollars ≤ 50000) ∧
    (¬ mortgageEthicsRuleUnder202One → amountDollars ≤ 2000000)

def continuingContraventionCount (daysContinued : Nat) : Nat := daysContinued

/-- Section 115.1. A person concerned can request lifting on terms the Tribunal considers appropriate. -/
def tribunalMayLiftProhibition (requestFromPersonConcerned : Prop) : Prop :=
  requestFromPersonConcerned

end QuebecLaw.FinancialDistribution.FirmRecordsComplaintsAndOversight
