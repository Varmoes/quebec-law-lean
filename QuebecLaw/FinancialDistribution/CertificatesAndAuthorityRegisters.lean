namespace QuebecLaw.FinancialDistribution.CertificatesAndAuthorityRegisters

/-- Section 218. Five grounds for cancellation, suspension, terms or restrictions on a certificate. -/
def ExistingCertificateInterventionAvailable
    (bankruptcyEvent linkedConviction externalLicensingAction tutorshipOrProtectionMandate noLongerMeetsIssuanceOrRenewalObligation : Prop) : Prop :=
  bankruptcyEvent ∨ linkedConviction ∨ externalLicensingAction ∨ tutorshipOrProtectionMandate ∨ noLongerMeetsIssuanceOrRenewalObligation

/-- Section 219. Four grounds for sector-specific refusal or conditional issue or renewal. -/
def CertificateIssueOrRenewalInterventionAvailable
    (priorExternalLicensingAction linkedCriminalConviction tutorshipOrProtectionMandate bankruptcyEvent : Prop) : Prop :=
  priorExternalLicensingAction ∨ linkedCriminalConviction ∨ tutorshipOrProtectionMandate ∨ bankruptcyEvent

/-- Section 220. Authority may refuse or condition sector certification for distinct fitness grounds. -/
def CertificateFitnessInterventionAvailable
    (authorityFindsInsufficientHonesty applicantInsolvent authorityFindsIncompatibleSituation : Prop) : Prop :=
  authorityFindsInsufficientHonesty ∨ applicantInsolvent ∨ authorityFindsIncompatibleSituation

/-- Section 222. Certificate specifies authorized sectors and terms. -/
def CertificateContentsSatisfied
    (authorizedSectorsAndClassesSpecified conditionsAndRestrictionsSpecified : Prop) : Prop :=
  authorizedSectorsAndClassesSpecified ∧ conditionsAndRestrictionsSpecified

/-- Section 223. Sector regulation power over registration and maintenance. -/
def SectorRegistrationRulemakingAvailable
    (ruleConcernsRegistrationOrMaintenanceForCoveredActor : Prop) : Prop :=
  ruleConcernsRegistrationOrMaintenanceForCoveredActor

/-- Section 224. Authority must determine franchise rules by regulation. -/
def FranchiseRulemakingDutySatisfied
    (rulesForFranchisersAndFranchiseesSetByRegulation : Prop) : Prop :=
  rulesForFranchisersAndFranchiseesSetByRegulation

/-- Section 225. Regulation setting initial and annual fees by sector. -/
def SectorFeeRegulationDutySatisfied
    (sectorRegistrationFeesSet annualMaintenanceFeesSet : Prop) : Prop :=
  sectorRegistrationFeesSet ∧ annualMaintenanceFeesSet

/-- Section 226. Regulation of formality fees and Authority goods and services charges. -/
def AuthorityChargesDutySatisfied
    (formalityAndMeasureFeesSet chargesForGoodsAndServicesSet : Prop) : Prop :=
  formalityAndMeasureFeesSet ∧ chargesForGoodsAndServicesSet

/-- Section 228. Operative paragraph 4 mandates regulations on eligibility and maximum payment. -/
def CompensationFundRegulationDutySatisfied
    (claimEligibilityConditionsSet compensationMaximumSet : Prop) : Prop :=
  claimEligibilityConditionsSet ∧ compensationMaximumSet

/-- Section 229. Availability of Superior Court injunction application. -/
def AuthorityInjunctionRequestAvailable
    (matterRelatesToActOrRegulations : Prop) : Prop :=
  matterRelatesToActOrRegulations

/-- Section 231. Own-initiative intervention without notice in covered proceedings. -/
def AuthorityMayInterveneWithoutNotice
    (pendingProceeding raisesQuestionUnderActOrRegulation : Prop) : Prop :=
  pendingProceeding ∧ raisesQuestionUnderActOrRegulation

/-- Section 232. Reporting on steps taken under requested guidelines/objectives. -/
def GuidelinesReportingSatisfied
    (ministerRequestedGuidelinesOrObjectives annualManagementReportIndicatesStepsTaken : Prop) : Prop :=
  ministerRequestedGuidelinesOrObjectives → annualManagementReportIndicatesStepsTaken

/-- Section 234. Authority maintains registry of certified representatives. -/
def RepresentativeRegisterDutySatisfied
    (registerKeptAndMaintained containsApplicableRepresentativeDetails : Prop) : Prop :=
  registerKeptAndMaintained ∧ containsApplicableRepresentativeDetails

/-- Section 235. Authority maintains registry of firms and independent registrants. -/
def RegistrantRegisterDutySatisfied
    (registerKeptAndMaintained containsApplicableRegistrantDetails : Prop) : Prop :=
  registerKeptAndMaintained ∧ containsApplicableRegistrantDetails

/-- Section 236. Includes additional pertinent information in registers. -/
def AdditionalRegisterDetailsRequired
    (relatesToCoveredRegisteredActor authorityConsidersRelevant : Prop) : Prop :=
  relatesToCoveredRegisteredActor ∧ authorityConsidersRelevant

/-- Section 238. Duty to notify Authority of registered-information changes. -/
def RegisterChangeNotificationSatisfied
    (coveredInformationChanged authorityInformedInPrescribedManner : Prop) : Prop :=
  coveredInformationChanged → authorityInformedInPrescribedManner

/-- Section 239. Any person may obtain copies on prescribed payment. -/
def EntitledToRegisterCopy
    (prescribedFeesPaid : Prop) : Prop :=
  prescribedFeesPaid

/-- Section 242. Insurer must verify individual or group coverage and report within Authority’s time. -/
def LifeCoverageVerificationSatisfied
    (authorityRequestedAndForwardedParticulars policiesChecked relevantInformationSentOnTime : Prop) : Prop :=
  authorityRequestedAndForwardedParticulars → policiesChecked ∧ relevantInformationSentOnTime

/-- Section 244. Authority sends requested Act-administration materials to Minister. -/
def MinisterialInformationRequestSatisfied
    (ministerRequiresMaterials activityRelatesToAdministrationOfAct materialsForwarded : Prop) : Prop :=
  ministerRequiresMaterials ∧ activityRelatesToAdministrationOfAct → materialsForwarded

end QuebecLaw.FinancialDistribution.CertificatesAndAuthorityRegisters
