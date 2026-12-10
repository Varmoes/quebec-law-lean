/-! Partial Derivatives Act model of market oversight and registration. -/
namespace QuebecLaw.Derivatives.MarketOversightAndRegistration

inductive Edition
  | fr | en

def Edition.ruleAccessSatisfied (edition : Edition)
    (membersHaveAccess marketParticipantsHaveAccess : Prop) : Prop :=
  match edition with
  | .fr => membersHaveAccess ∨ marketParticipantsHaveAccess
  | .en => membersHaveAccess ∧ marketParticipantsHaveAccess

def Edition.entityScope (edition : Edition) (regulatedEntity recognized : Prop) : Prop :=
  regulatedEntity ∧ match edition with
    | .fr => True
    | .en => recognized

structure ClearingControls where
  riskProcessWithPrudentLimits : Prop
  informationSystemsAndRiskMeasurement : Prop
  comprehensiveInternalControlsAndAudit : Prop
  continuousMonitoringAndFrequentSeniorManagementReporting : Prop
  appropriateDirectorOversight : Prop

def ClearingControls.compliant (facts : ClearingControls) : Prop :=
  facts.riskProcessWithPrudentLimits ∧ facts.informationSystemsAndRiskMeasurement ∧
    facts.comprehensiveInternalControlsAndAudit ∧
    facts.continuousMonitoringAndFrequentSeniorManagementReporting ∧ facts.appropriateDirectorOversight

inductive ClearingArrangement where
  | positionMatching | collateralAndRiskMutualizationOrTransfer | creditSubstitution
  | multilateralNettingAndSettlementOrCloseout

def listedClearingArrangement (inAccordanceWithClearingHouseRules : Prop)
    (_ : ClearingArrangement) : Prop :=
  inAccordanceWithClearingHouseRules

inductive ConductAuthority where
  | tribunal
  | authority (isSro notRecognizedAsExchangeClearingHouseOrRegulationServicesProvider : Prop)

def ConductAuthority.authorized : ConductAuthority → Prop
  | .tribunal => True
  | .authority sro notRecognized => sro ∧ notRecognized

def terminationAuthorizationMustIssue
    (requested membersOrParticipantsProtected publicInterestProtected : Prop) : Prop :=
  requested ∧ membersOrParticipantsProtected ∧ publicInterestProtected

def complianceOrDesignatedOfficerCompliant (coveredRole registered performedPrescribedFunctions :
    Prop) : Prop :=
  coveredRole → registered ∧ performedPrescribedFunctions

def concurrentEmploymentCompliant
    (actsForDealerAtQuebecFinancialInstitution employedByThatInstitution
      remuneratedActivitiesAllowedByGovernmentRegulation : Prop) : Prop :=
  actsForDealerAtQuebecFinancialInstitution ∧ employedByThatInstitution →
    remuneratedActivitiesAllowedByGovernmentRegulation

inductive RegistrationRuleSubject where
  | categories | conditions | duration | conduct | other

def RegistrationRuleSubject.authorized : RegistrationRuleSubject → Prop
  | .other => False
  | _ => True

def registrationConditionAvailable (imposedByAuthority : Prop) : Prop := imposedByAuthority

inductive TradingSystemRoute where
  | exchangeRecognition | dealerRegistration | other

def TradingSystemRoute.authorized : TradingSystemRoute → Prop
  | .other => False
  | _ => True

def tradingSystemSubjectToMarketSections (alternativeTradingSystem _registeredDealer : Prop) :
    Prop :=
  alternativeTradingSystem

structure ClientAssessment where
  necessaryMeansToObtainOrConfirmInformation : Prop
  identityProperlyDetermined : Prop
  needsAssessed : Prop
  suitableRecommendation : Prop
  conformityOfRequestedTradeDetermined : Prop

def ClientAssessment.complete (assessment : ClientAssessment) : Prop :=
  assessment.necessaryMeansToObtainOrConfirmInformation ∧ assessment.identityProperlyDetermined ∧
    assessment.needsAssessed ∧ assessment.suitableRecommendation ∧
    assessment.conformityOfRequestedTradeDetermined

/-- Section 34. Prompt reporting of admission and disciplinary decisions. -/
def decisionCommunicationCompliant
    (recognizedEntity admissionOrDisciplinaryDecision promptlyCommunicatedToAuthority : Prop) : Prop :=
  recognizedEntity ∧ admissionOrDisciplinaryDecision → promptlyCommunicatedToAuthority

/-- Section 35. Availability of rules, instruments and pertinent rights and obligations information. Editions use different conjunctions. -/
def entityRuleAccessCompliant
    (recognizedEntity : Prop) (edition : Edition) (membersHaveRequiredAccess marketParticipantsHaveRequiredAccess : Prop) : Prop :=
  recognizedEntity → edition.ruleAccessSatisfied membersHaveRequiredAccess marketParticipantsHaveRequiredAccess

/-- Section 36. Disclosure according to recognition decision. -/
def disclosureUnderRecognitionCompliant
    (recognizedEntity requiredInformationProvidedOnRecognitionTerms : Prop) : Prop :=
  recognizedEntity → requiredInformationProvidedOnRecognitionTerms

/-- Section 37. Useful activity information reasonably expected by Authority. -/
def activityInformationReportingCompliant
    (relatedToActivities usefulToPowers reasonablyExpected communicated : Prop) : Prop :=
  relatedToActivities ∧ usefulToPowers ∧ reasonablyExpected → communicated

/-- Section 38. Statements, audit and required materials within 90 days. -/
def financialFilingCompliant
    (filedWithAuthority statementsAuditReportAndOtherRequiredInformation : Prop) (daysAfterFiscalYearEnd : Nat) : Prop :=
  filedWithAuthority ∧ statementsAuditReportAndOtherRequiredInformation ∧ daysAfterFiscalYearEnd ≤ 90

/-- Section 39. Deeming for OTC standardized derivative activity, subject to rules exception. -/
def dealerDeemedPublishedMarket
    (dealerTradesStandardizedDerivativeOverTheCounter compliantWithPublishedMarketOperatingRules : Prop) : Prop :=
  dealerTradesStandardizedDerivativeOverTheCounter ∧ ¬ compliantWithPublishedMarketOperatingRules

/-- Section 40. Fair structure and disclosure of differences. -/
def publishedMarketStructureCompliant
    (unfairlyFavorsParticipants treatmentDiffers differencesClearlyIdentifiedAndDisclosed : Prop) : Prop :=
  ¬ unfairlyFavorsParticipants ∧ (treatmentDiffers → differencesClearlyIdentifiedAndDisclosed)

/-- Section 41. Effective abuse, manipulation, fraud and deceptive trading measures. -/
def marketIntegrityMeasuresCompliant
    (operatingRulesProhibitAndCounterAbuseManipulationFraudAndDeceptiveTrading measuresEffective : Prop) : Prop :=
  operatingRulesProhibitAndCounterAbuseManipulationFraudAndDeceptiveTrading ∧ measuresEffective

/-- Section 42. Market must enable participants to achieve best execution. -/
def participantBestExecutionEnabled
    (participantsAbleToMeetClientBestExecutionObligations : Prop) : Prop :=
  participantsAbleToMeetClientBestExecutionObligations

/-- Section 43. Monitoring, investigation and disciplinary mechanisms to support transparency. -/
def marketTransparencyMechanismsCompliant
    (monitoring investigation discipline sufficientPreAndPostTradeTransparency : Prop) : Prop :=
  monitoring ∧ investigation ∧ discipline ∧ sufficientPreAndPostTradeTransparency

/-- Section 44. Operating rules allow orderly-operation interventions. -/
def marketSuspensionPowersInRules
    (canSuspendTradingOrModifyConditionsToPreserveOrderlyOperation : Prop) : Prop :=
  canSuspendTradingOrModifyConditionsToPreserveOrderlyOperation

/-- Section 45. Authority may require information or trading or matching data. -/
def activityDataDemandAvailable
    (authorityActs publishedMarket mannerDeterminedByAuthority : Prop) : Prop :=
  authorityActs ∧ publishedMarket ∧ mannerDeterminedByAuthority

/-- Section 46. Five control areas, plus listed clearing arrangements separately. -/
def clearingManagementCompliant
    (facts : ClearingControls) : Prop :=
  facts.compliant

/-- Section 47. Necessary means for fair and secure clearing and settlement. -/
def clearingAndSettlementCompliant
    (necessaryMeansForFairAndSecureServices : Prop) : Prop :=
  necessaryMeansForFairAndSecureServices

/-- Section 48. SRO standards for integrity, fitness and admission. -/
def sroStandardsCompliant
    (integrityStandards fitnessStandards admissionStandards : Prop) : Prop :=
  integrityStandards ∧ fitnessStandards ∧ admissionStandards

/-- Section 49. Tribunal power and special Authority route for certain SROs. -/
def conductPrescriptionAvailable
    (actor : ConductAuthority) (recognizedEntity necessaryForOperationOrPublicProtection : Prop) : Prop :=
  recognizedEntity ∧ necessaryForOperationOrPublicProtection ∧ actor.authorized

/-- Section 50. Authority may suspend internal by-laws or rules in whole or part. Recognition wording modeled by edition. -/
def authorityRuleSuspensionAvailable
    (edition : Edition) (regulatedEntity recognized byLawOrRulePartOrWhole mannerDeterminedByAuthority : Prop) : Prop :=
  edition.entityScope regulatedEntity recognized ∧ byLawOrRulePartOrWhole ∧ mannerDeterminedByAuthority

/-- Section 51. Order requiring amended document or practice to comply with Act. -/
def authorityAmendmentOrderAvailable
    (edition : Edition) (regulatedEntity recognized neededForActCompliance : Prop) : Prop :=
  edition.entityScope regulatedEntity recognized ∧ neededForActCompliance

/-- Section 52. Modify, suspend or withdraw recognition or Title exemption on specified grounds. -/
def authorityRecognitionOrExemptionChangeAvailable
    (undertakingNotCompliedWith interestsOrPublicBetterServed : Prop) : Prop :=
  undertakingNotCompliedWith ∨ interestsOrPublicBetterServed

/-- Section 53. Seek authorization before ending operations. Authority grants subject to sufficiently protected interests. -/
def terminationRequestCompliant
    (edition : Edition) (regulatedEntity recognized wishesToCease requestedAuthorization : Prop) : Prop :=
  edition.entityScope regulatedEntity recognized ∧ wishesToCease → requestedAuthorization

/-- Section 54. Dealer and adviser registration prerequisite. -/
def dealerOrAdviserActivityCompliant
    (carriesOnBusinessAsDealerOrAdviser registeredAsSuch : Prop) : Prop :=
  carriesOnBusinessAsDealerOrAdviser → registeredAsSuch

/-- Section 55. Authority may require derivatives operations through subsidiary. -/
def subsidiaryRequirementAvailable
    (authorityDeterminedApplicantOrCategory : Prop) : Prop :=
  authorityDeterminedApplicantOrCategory

/-- Section 56. Representation registration, registrable executive roles and concurrent employment restriction. -/
def representativeRegistrationCompliant
    (naturalPersonActsForSection54Person registeredAsRepresentative : Prop) : Prop :=
  naturalPersonActsForSection54Person → registeredAsRepresentative

/-- Section 57. Deemed registration during qualifying Securities Act registration, conditions and fees. -/
def securitiesRegistrantDeemedRegistered
    (registeredUnder148Or149 andRemainsRegistered derivativesConditionsMet requiredFeesPaid : Prop) : Prop :=
  registeredUnder148Or149 ∧ andRemainsRegistered ∧ derivativesConditionsMet ∧ requiredFeesPaid

/-- Section 58. Regulatory subjects for registration and practices. -/
def registrationRuleSubjectAuthorized
    (subject : RegistrationRuleSubject) : Prop :=
  subject.authorized

/-- Section 59. Registration criteria and Authority's conditions or duration restriction. -/
def registrationMustBeGranted
    (authorityVerifiedRegulatoryRequirements competentAndHonestApplicablePersons solvent legalPerson viableFinancialFooting : Prop) : Prop :=
  authorityVerifiedRegulatoryRequirements ∧ competentAndHonestApplicablePersons ∧ solvent ∧ (legalPerson → viableFinancialFooting)

/-- Section 60. Alternative system recognized as exchange or registered as dealer, both subject to sections 39–45. -/
def alternativeTradingAuthorizationAvailable
    (alternativeTradingSystem : Prop) (route : TradingSystemRoute) : Prop :=
  alternativeTradingSystem ∧ route.authorized

/-- Section 61. Diligent controls, compliance and auditable records. -/
def organizationAndControlCompliant
    (diligentlyAndEffectivelyOrganized statutoryComplianceProcedures auditableBooksRegistersAndRecords : Prop) : Prop :=
  diligentlyAndEffectivelyOrganized ∧ statutoryComplianceProcedures ∧ auditableBooksRegistersAndRecords

/-- Section 62. Financial resources for commitments and risk. -/
def financialResourcesAdequate
    (canAlwaysHonourCommitments canAddressBusinessRisks : Prop) : Prop :=
  canAlwaysHonourCommitments ∧ canAddressBusinessRisks

/-- Section 63. Dealer or adviser secures statutory staff compliance. -/
def staffComplianceOversightSatisfied
    (officerRepresentativeAndEmployeeComplianceEnsured : Prop) : Prop :=
  officerRepresentativeAndEmployeeComplianceEnsured

/-- Section 64. Industry integrity and fairness, plus representative diligence, competence and knowledge. -/
def conductStandardsCompliant
    (integrityAndFairness representative diligenceCompetenceAndKnowledge : Prop) : Prop :=
  integrityAndFairness ∧ (representative → diligenceCompetenceAndKnowledge)

/-- Section 65. Professional care and four purposes of client information diligence. -/
def professionalClientDutyCompliant
    (honest loyal professionalCare : Prop) (facts : ClientAssessment) : Prop :=
  honest ∧ loyal ∧ professionalCare ∧ facts.complete

/-- Section 66. Mandatory refusal on specified grounds. -/
def mustRefuseClientTrade
    (reasonableGroundsTradeUnlawful reasonableGroundsMarketDisrepute : Prop) : Prop :=
  reasonableGroundsTradeUnlawful ∨ reasonableGroundsMarketDisrepute

/-- Section 67. Client interests and prohibition on exploiting trust. -/
def clientPriorityCompliant
    (clientInterestsAboveOwn refrainedFromExploitingTrust : Prop) : Prop :=
  clientInterestsAboveOwn ∧ refrainedFromExploitingTrust

/-- Section 68. Best execution reasonable-efforts duty with regulated registered-ATS exception. -/
def bestExecutionCompliant
    (alternativeSystemRegisteredAsDealer conditionsOfExemptionMet reasonableBestExecutionEfforts : Prop) : Prop :=
  ¬ (alternativeSystemRegisteredAsDealer ∧ conditionsOfExemptionMet) → reasonableBestExecutionEfforts

end QuebecLaw.Derivatives.MarketOversightAndRegistration
