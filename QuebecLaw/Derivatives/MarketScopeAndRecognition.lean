namespace QuebecLaw.Derivatives.MarketScopeAndRecognition

/-- Section 1. Honest and transparent derivatives markets, public protection and accessible true/clear information. -/
def generalStatutoryObjectives
    (marketIntegrityFairnessEfficiencyAndTransparency publicProtection accessibleAppropriateInformation : Prop) : Prop :=
  marketIntegrityFairnessEfficiencyAndTransparency ∧ publicProtection ∧ accessibleAppropriateInformation

/-- Section 2. Principal purpose branches for offerings, conduct and supervision; remaining goals grouped. -/
def derivativesRegulatoryPurpose
    (offeringOrTradingGovernance marketProfessionalOversight regulatedEntityMonitoring additionalEnumeratedPurpose : Prop) : Prop :=
  offeringOrTradingGovernance ∨ marketProfessionalOversight ∨ regulatedEntityMonitoring ∨ additionalEnumeratedPurpose

/-- Section 3. Selected public, municipal/school and financial institution categories. -/
def selectedAccreditedCounterparty
    (governmentOrQualifyingPublicEntity listedMunicipalOrSchoolBody qualifyingFinancialInstitution : Prop) : Prop :=
  governmentOrQualifyingPublicEntity ∨ listedMunicipalOrSchoolBody ∨ qualifyingFinancialInstitution

/-- Section 4. Hybrid instrument presumed primarily a security where payment and margin conditions met; actual classification separately modeled. -/
def hybridPredominantlySecurityPresumed
    (purchasePricePaidOnDelivery noFurtherPaymentObligation noUnderlyingValueMarginRequirements : Prop) : Prop :=
  purchasePricePaidOnDelivery ∧ noFurtherPaymentObligation ∧ noUnderlyingValueMarginRequirements

/-- Section 5. Treat autonomous patrimony as legal person and assess liability against its administrators or specified partnership parties. -/
def autonomousPatrimonyProceedingAvailable
    (autonomousPatrimony conductRelatesToPatrimony administrator partnershipOrNonSpecialPartner : Prop) : Prop :=
  autonomousPatrimony ∧ conductRelatesToPatrimony ∧ (administrator ∨ partnershipOrNonSpecialPartner)

/-- Section 6. All five instrument exclusion routes. -/
def instrumentOutsideAct
    (warrantOrSubscriptionRight securitiesActInvestmentContract qualifyingInsuranceOrAnnuity compensationOrPaymentNonTradedSecurityDerivative prescribedInstrument : Prop) : Prop :=
  warrantOrSubscriptionRight ∨ securitiesActInvestmentContract ∨ qualifyingInsuranceOrAnnuity ∨ compensationOrPaymentNonTradedSecurityDerivative ∨ prescribedInstrument

/-- Section 7. OTC/accredited-only and regulated-case exclusions, plus distinct E-6.1 exception and public-body route. -/
def titlesThreeAndFourExcluded
    (overTheCounter accreditedCounterpartiesOnly prescribedCase : Prop) : Prop :=
  (overTheCounter ∧ accreditedCounterpartiesOnly) ∨ prescribedCase

/-- Section 8. Full discretionary mandate gives accredited counterparty treatment, while Title III remains subject to §70. -/
def accreditedCounterpartyDeemedClient
    (dealerOrAdviser tradesForClient mandateConfersFullExecutionDiscretion : Prop) : Prop :=
  dealerOrAdviser ∧ tradesForClient ∧ mandateConfersFullExecutionDiscretion

/-- Section 9. Bars invalidation on sole statutory departure unless terms specify cause of invalidity. -/
def soleStatutoryDepartureInvalidationBar
    (soleGroundNonAccreditationOrOtherDeparture causeOfInvalidityInTerms : Prop) : Prop :=
  soleGroundNonAccreditationOrOtherDeparture ∧ ¬ causeOfInvalidityInTerms

/-- Section 10. Design must ensure high protection against manipulation. -/
def standardizedDerivativeDesignDutyMet
    (standardizedDerivative highProtectionAgainstManipulation : Prop) : Prop :=
  standardizedDerivative → highProtectionAgainstManipulation

/-- Section 11. Mandatory client document in French only or French and English. -/
def clientDocumentLanguageCompliant
    (requiredClientCommunication inFrenchOnlyOrFrenchAndEnglish : Prop) : Prop :=
  requiredClientCommunication → inFrenchOnlyOrFrenchAndEnglish

/-- Section 12. Recognition required for Québec derivatives activities and regulated-service providers. -/
def regulatedEntityActivityAllowed
    (regulatedEntity carryingOnDerivativesActivitiesInQuebec recognizedInListedCapacity : Prop) : Prop :=
  (regulatedEntity ∧ carryingOnDerivativesActivitiesInQuebec) → recognizedInListedCapacity

/-- Section 13. Provider may assume covered duties subject to recognition and retained responsibility, and is then treated as recognized entity. -/
def recognizedProviderMayAssumeObligations
    (regulationServicesProvider forRecognizedEntity recognitionTermsPermit consistentWithSection31 : Prop) : Prop :=
  regulationServicesProvider ∧ forRecognizedEntity ∧ recognitionTermsPermit ∧ consistentWithSection31

/-- Section 14. Recognition and modification applications require specified records; Authority may invite written representations by public notice. -/
def recognitionApplicationFilingCompliant
    (applicationForRecognitionOrModification requiredDocumentsAndInformationFiled : Prop) : Prop :=
  applicationForRecognitionOrModification → requiredDocumentsAndInformationFiled

/-- Section 15. Authority recognition power under conditions it fixes. -/
def recognitionDecisionAvailable
    (regulatedEntity authorityAppliesDeterminedConditions : Prop) : Prop :=
  regulatedEntity ∧ authorityAppliesDeterminedConditions

/-- Section 16. Certain recognized entities may police participant conduct without SRO status. -/
def participantOversightWithoutSroStatusAvailable
    (recognizedMarketClearingHouseOrSettlementSystem overseesOrRegulatesOwnParticipantsMembersOrRepresentatives : Prop) : Prop :=
  recognizedMarketClearingHouseOrSettlementSystem ∧ overseesOrRegulatesOwnParticipantsMembersOrRepresentatives

/-- Section 17. Authority may require E-6.1 Title III recognition; recognized entity is subject to applicable I-14.01 SRO rules. -/
def sroRecognitionRequirementAvailable
    (exchangeClearingHouseSettlementSystemOrRegulationServicesProvider : Prop) : Prop :=
  exchangeClearingHouseSettlementSystemOrRegulationServicesProvider

/-- Section 18. Explicit exclusions for §§19–25 and §§32–35 only, for three entity classes. -/
def entityExemptFromEnumeratedSections
    (informationProcessorTradeRepositoryOrMatchingUtility : Prop) (number : Nat) : Prop :=
  informationProcessorTradeRepositoryOrMatchingUtility ∧ ((19 ≤ number ∧ number ≤ 25) ∨ (32 ≤ number ∧ number ≤ 35))

/-- Section 19. Required operating rules and internal procedures. -/
def operatingRulesDutyMet
    (governEntityAndMemberOrParticipantActivities bylawsDefineRulemakingAndAmendmentProcedures : Prop) : Prop :=
  governEntityAndMemberOrParticipantActivities ∧ bylawsDefineRulemakingAndAmendmentProcedures

/-- Section 20. Qualified admission, equal services, fair criteria and disciplinary mechanisms. -/
def membershipAccessAndDisciplineCompliant
    (unrestrictedQualifiedAdmission equalServiceAccess transparentFairCriteria disciplineForLegalBylawAndRuleBreaches : Prop) : Prop :=
  unrestrictedQualifiedAdmission ∧ equalServiceAccess ∧ transparentFairCriteria ∧ disciplineForLegalBylawAndRuleBreaches

/-- Section 21. Complaint process and consideration of cost effects in adopting rules. -/
def complaintsAndCostsDutyMet
    (timelyFairEquitableComplaintResolution consideredCostForMembersAndParticipants : Prop) : Prop :=
  timelyFairEquitableComplaintResolution ∧ consideredCostForMembersAndParticipants

/-- Section 22. Self-certification and notice, or required submission for approval when serious difficulty shown. -/
def operatingRuleAmendmentCompliant
    (seriousSelfCertificationDifficultyShown completedSelfCertification filedComplianceNotice submittedDraftForAuthorityApproval : Prop) : Prop :=
  (seriousSelfCertificationDifficultyShown → submittedDraftForAuthorityApproval) ∧ (¬ seriousSelfCertificationDifficultyShown → completedSelfCertification ∧ filedComplianceNotice)

/-- Section 23. Duty to enforce operating rules. -/
def operatingRulesEnforced
    (entityEnforcesOperatingRules : Prop) : Prop :=
  entityEnforcesOperatingRules

/-- Section 24. Authority approval required for draft constituting document or internal by-law amendment. -/
def constitutingDocumentOrBylawAmendmentApprovalRequired
    (draftAmendmentToConstitutionOrInternalBylaws : Prop) : Prop :=
  draftAmendmentToConstitutionOrInternalBylaws

/-- Section 25. Deemed approval on default 30-day or agreed period expiry absent invitation to make representations. -/
def amendmentDeemedApproved
    (authorityInvitedRepresentations : Prop) (agreedPeriod : Option Nat) (elapsedDays : Nat) : Prop :=
  ¬ authorityInvitedRepresentations ∧ agreedPeriod.getD 30 ≤ elapsedDays

/-- Section 26. Clear governance, aligned stakeholder and public interests, accurate reporting. -/
def governanceCompliant
    (clearTransparent servesMembersOrParticipants servesPublicInterest accurateInformativeDirectorOfficerReporting : Prop) : Prop :=
  clearTransparent ∧ servesMembersOrParticipants ∧ servesPublicInterest ∧ accurateInformativeDirectorOfficerReporting

/-- Section 27. Information processing capacity sufficient for safe reliable operation. -/
def processingCapacityCompliant
    (capacitySupportsSafeReliableOperations : Prop) : Prop :=
  capacitySupportsSafeReliableOperations

/-- Section 28. Appropriate risk management for entity, member and participant transactions. -/
def riskManagementDutyMet
    (appropriateProceduresForFacilityTransactions protectsSecurityPerformanceAndContinuousAccessibility : Prop) : Prop :=
  appropriateProceduresForFacilityTransactions ∧ protectsSecurityPerformanceAndContinuousAccessibility

/-- Section 29. Diligent and effective organization and control. -/
def organizationAndControlDutyMet
    (organizedAndControlledDiligentlyAndEffectively : Prop) : Prop :=
  organizedAndControlledDiligentlyAndEffectively

/-- Section 30. Continuous sufficiency of financial and human resources. -/
def resourcesDutyMet
    (alwaysAdequateFinanceAndPersonnel supportsActivitiesAndDelegatedPowers : Prop) : Prop :=
  alwaysAdequateFinanceAndPersonnel ∧ supportsActivitiesAndDelegatedPowers

/-- Section 31. Recognized regulated entity remains fully responsible under Act for outsourced work. -/
def outsourcedActivityResponsibilityRetained
    (recognizedRegulatedEntity coveredOutsourcedActivity : Prop) : Prop :=
  recognizedRegulatedEntity ∧ coveredOutsourcedActivity

/-- Section 32. Ordinary prior opportunity, provisional exception, reasons, service and response deadline. -/
def ordinaryAdverseDecisionProcedureMet
    (adverseRightsDecision priorOpportunityToMakeRepresentations : Prop) : Prop :=
  adverseRightsDecision → priorOpportunityToMakeRepresentations

/-- Section 33. Close hearing or restrict publication or release of identified material in interests of morals/public order. -/
def closedSittingOrPublicationRestrictionAvailable
    (ownInitiativeOrRequest goodMoralsOrPublicOrderGround : Prop) : Prop :=
  ownInitiativeOrRequest ∧ goodMoralsOrPublicOrderGround

/-- Section 4. Actual predominant-security classification displaces derivatives coverage. -/
def hybridRegulatedUnderThisAct (hybrid predominantlySecuritiesActSecurity : Prop) : Prop :=
  hybrid ∧ ¬ predominantlySecuritiesActSecurity

/-- Section 7. The E-6.1 exemption does not cover qualifying §§150, 151 or 153 circumstances. -/
def financialSectorTitleOneChapterThreePointOneExcluded (ordinarySection7Exemption
    circumstancesUnder150_151Or153 : Prop) : Prop :=
  ordinarySection7Exemption ∧ ¬ circumstancesUnder150_151Or153

def publicEntityAdditionalExclusions (section3ParagraphOneOrTwoEntity businessDevelopmentBank :
    Prop) : Prop :=
  section3ParagraphOneOrTwoEntity ∨ businessDevelopmentBank

/-- Section 12. A regulation services provider needs recognition satisfying its conditions. -/
def regulationServicesActivityAllowed (providesRegulationServicesInQuebec
    recognizedOnAuthorityConditions : Prop) : Prop :=
  providesRegulationServicesInQuebec → recognizedOnAuthorityConditions

/-- Section 32. Provisional action without prior notice, effective on service. -/
def provisionalAdverseDecisionCompliant (entityFindsEmergencyOrDelayPrejudicial
    includesReasons servedOnAffectedPerson : Prop) (validDays : Nat) : Prop :=
  entityFindsEmergencyOrDelayPrejudicial ∧ includesReasons ∧ servedOnAffectedPerson ∧
    validDays ≤ 15

def provisionalDecisionRepresentationsTimely (daysAfterReceipt : Nat) : Prop :=
  daysAfterReceipt ≤ 6

end QuebecLaw.Derivatives.MarketScopeAndRecognition
