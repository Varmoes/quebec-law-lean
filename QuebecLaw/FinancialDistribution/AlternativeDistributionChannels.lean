namespace QuebecLaw.FinancialDistribution.AlternativeDistributionChannels

/-- Section 1. Alternative distribution scope through two channels. -/
def AlternativeDistributionInScope
    (legalPerson compliesWithGoverningActs naturalPersonIntermediaryAbsent throughDistributor : Prop) : Prop :=
  legalPerson ∧ compliesWithGoverningActs ∧ (naturalPersonIntermediaryAbsent ∨ throughDistributor)

/-- Section 2. Digital space required for intermediary-free firm offering. -/
def DigitalDistributionChannelSatisfied
    (offersWithoutNaturalPersonIntermediary digitalSpaceUsed directClientInteraction contractsEnteredViaSpace chapterRequirementsMet : Prop) : Prop :=
  offersWithoutNaturalPersonIntermediary → digitalSpaceUsed ∧ directClientInteraction ∧ contractsEnteredViaSpace ∧ chapterRequirementsMet

/-- Section 3. Chapter extends to independent partnerships with necessary modifications. -/
def DigitalChapterAppliesWithAdaptations
    (independentPartnership : Prop) : Prop :=
  independentPartnership

/-- Section 4. Thirty-day notice of changes to disclosed Authority information. -/
def DigitalSpaceChangeNoticeTimely
    (coveredInformationChanged authorityNotified : Prop) (daysAfterChange : Nat) : Prop :=
  coveredInformationChanged → authorityNotified ∧ daysAfterChange ≤ 30

/-- Section 5. Annual disclosure through registration maintenance of digital-only metrics and cancellations. -/
def AnnualDigitalMetricsDisclosureSatisfied
    (registrationMaintenanceApplication annualDigitalActivityAndPremiumMetricsReported qualifyingCancellationCountReported : Prop) : Prop :=
  registrationMaintenanceApplication ∧ annualDigitalActivityAndPremiumMetricsReported ∧ qualifyingCancellationCountReported

/-- Section 6. Information must be usable for informed decision-making. -/
def DigitalInformationPresentationSatisfied
    (clear readable specific nonMisleading keyDecisionElementsHighlighted avoidsConfusion : Prop) : Prop :=
  clear ∧ readable ∧ specific ∧ nonMisleading ∧ keyDecisionElementsHighlighted ∧ avoidsConfusion

/-- Section 7. Applicable representative-equivalent information and document provision. -/
def RepresentativeEquivalentDigitalDisclosureSatisfied
    (providedViaDigitalSpace applicableRepresentativeInformationAndDocumentsSupplied : Prop) : Prop :=
  providedViaDigitalSpace ∧ applicableRepresentativeInformationAndDocumentsSupplied

/-- Section 8. Contact visibility and nonvisual interface disclosures at two times. -/
def DigitalRepresentativeContactVisibilitySatisfied
    (visualInterface contactMeansAlwaysVisible clientsInformedOnInitiationAndBeforeContract : Prop) : Prop :=
  (visualInterface → contactMeansAlwaysVisible) ∧ (¬ visualInterface → clientsInformedOnInitiationAndBeforeContract)

/-- Section 9. Seven product disclosure requirements before contract. -/
def InsurancePreContractDigitalDisclosureSatisfied
    (beforeContract insurerIdentityAndContact coverageExclusionsLimits specificCoverageClauses misrepresentationWarnings allPremiumFeesExpensesTaxes premiumVariationDisclosed quoteValidityDisclosed : Prop) : Prop :=
  beforeContract ∧ insurerIdentityAndContact ∧ coverageExclusionsLimits ∧ specificCoverageClauses ∧ misrepresentationWarnings ∧ allPremiumFeesExpensesTaxes ∧ premiumVariationDisclosed ∧ quoteValidityDisclosed

/-- Section 10. Ready access to policy specimen and available applicable endorsements. -/
def DigitalSpecimenAccessibilitySatisfied
    (specimenAccessible everyApplicableAvailableEndorsementAccessible : Prop) : Prop :=
  specimenAccessible ∧ everyApplicableAvailableEndorsementAccessible

/-- Section 11. Recap given immediately before contracting. -/
def DigitalPreCommitmentRecapSatisfied
    (immediatelyBeforeContract collectedInformationRecapped chosenOptionsAndConditionsRecapped : Prop) : Prop :=
  immediatelyBeforeContract ∧ collectedInformationRecapped ∧ chosenOptionsAndConditionsRecapped

/-- Section 12. Prompt post-contract confirmation and applicable rights, methods and policy delivery information. -/
def DigitalPostContractDisclosureSatisfied
    (providedAsSoonAsEntered confirmationAndApplicableTemporaryInsuranceTerms rescissionRightsAndMethodsIfApplicable deliveryMethod cancellationAndStatutoryFormIfApplicable : Prop) : Prop :=
  providedAsSoonAsEntered ∧ confirmationAndApplicableTemporaryInsuranceTerms ∧ rescissionRightsAndMethodsIfApplicable ∧ deliveryMethod ∧ cancellationAndStatutoryFormIfApplicable

/-- Section 12.1. Specified representative regulations apply with necessary modifications. -/
def MortgageBrokerageDigitalAdaptationApplies
    (firmTransactionConcerningImmovableHypothecLoan naturalPersonIntermediaryAbsent : Prop) : Prop :=
  firmTransactionConcerningImmovableHypothecLoan ∧ naturalPersonIntermediaryAbsent

/-- Section 12.2. Contemporaneous mortgage disclosure including summary of collected information. -/
def DigitalMortgageProposalDisclosureSatisfied
    (atTimeLoanProposed lenderIdentifiedAndContactProvided loanFeaturesAndTradeoffsExplained defaultPenaltiesExplained natureOfFeesDisclosed rateAndTermsAvailabilityDisclosed clientInformationSummarized : Prop) : Prop :=
  atTimeLoanProposed ∧ lenderIdentifiedAndContactProvided ∧ loanFeaturesAndTradeoffsExplained ∧ defaultPenaltiesExplained ∧ natureOfFeesDisclosed ∧ rateAndTermsAvailabilityDisclosed ∧ clientInformationSummarized

/-- Section 13. Continuous proper operation, reliability, accuracy, confidentiality and security obligations. -/
def DigitalSpaceIntegritySatisfied
    (properAndReliableOperation informationAccurate confidentialAndSecureHandlingAcrossStages : Prop) : Prop :=
  properAndReliableOperation ∧ informationAccurate ∧ confidentialAndSecureHandlingAcrossStages

/-- Section 14. Suspend session when requested interaction unavailable and informed choice at risk. -/
def ClientRequestedInteractionRequiresSuspension
    (clientAskedToInteract noRepresentativeAvailableImmediately informedDecisionAtRisk : Prop) : Prop :=
  clientAskedToInteract ∧ noRepresentativeAvailableImmediately ∧ informedDecisionAtRisk

/-- Section 15. Duty where interruption or suspension necessary. -/
def DigitalOfferMustBeSuspendedOrInterrupted
    (suspensionOrInterruptionNecessary : Prop) : Prop :=
  suspensionOrInterruptionNecessary

/-- Section 16. Design, use and maintenance procedure with monitoring and risk controls. -/
def DigitalGovernanceProcedureSatisfied
    (procedureAdoptedAndImplemented operationAndMonitoringDocumented internalAndExternalRisksAddressed : Prop) : Prop :=
  procedureAdoptedAndImplemented ∧ operationAndMonitoringDocumented ∧ internalAndExternalRisksAddressed

/-- Section 17. Client record includes outgoing and incoming information. -/
def DigitalClientRecordDutySatisfied
    (allCollectedInformationEntered allDigitalDisclosuresEntered applicableRepresentativeDisclosuresEntered : Prop) : Prop :=
  allCollectedInformationEntered ∧ allDigitalDisclosuresEntered ∧ applicableRepresentativeDisclosuresEntered

/-- Section 18. Three digital space prohibitions. -/
def ProhibitedDigitalSpaceConduct
    (unrelatedAdvertisingAfterClientAction automaticProductOrServiceChoice excludesOrLimitsLiabilityForSpaceOperationReliabilityOrAccuracy : Prop) : Prop :=
  unrelatedAdvertisingAfterClientAction ∨ automaticProductOrServiceChoice ∨ excludesOrLimitsLiabilityForSpaceOperationReliabilityOrAccuracy

/-- Section 19. Insurer distributor chapter scope. -/
def DistributorChapterApplies
    (insurerOffersInsuranceThroughDistributorUnderTitleVIII : Prop) : Prop :=
  insurerOffersInsuranceThroughDistributorUnderTitleVIII

/-- Section 20. Thirty-day change notification for insurer distributor disclosures. -/
def InsurerDistributorChangeNoticeTimely
    (coveredInformationChanged authorityNotified : Prop) (daysAfterChange : Nat) : Prop :=
  coveredInformationChanged → authorityNotified ∧ daysAfterChange ≤ 30

end QuebecLaw.FinancialDistribution.AlternativeDistributionChannels
