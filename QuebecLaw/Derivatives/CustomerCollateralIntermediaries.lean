import QuebecLaw.Derivatives.CustomerClearing2023Amendment

namespace QuebecLaw.Derivatives.CustomerCollateralIntermediaries

/-- Section 1. Selected definitions of cleared derivative, customer collateral, direct intermediary and segregation. Tracks 2023 deletion of standalone financial institution definition. -/
def clearedDerivative
    (derivative submittedDirectlyOrIndirectly clearedByClearingAgency : Prop) : Prop :=
  derivative ∧ submittedDirectlyOrIndirectly ∧ clearedByClearingAgency

/-- Section 2. Québec scope with local-customer limit for foreign agencies/intermediaries and exclusion for security options. -/
def quebecScope
    (specifiedInSection12Of91506 excludedUnderSection2Of91506 optionOnSecurity foreignClearingAgencyOrClearingIntermediary localCustomer : Prop) : Prop :=
  specifiedInSection12Of91506 ∧ ¬ excludedUnderSection2Of91506 ∧ ¬ optionOnSecurity ∧ (foreignClearingAgencyOrClearingIntermediary → localCustomer)

/-- Section 3. Separate positions/collateral from others and from indirect intermediary where applicable. -/
def intermediarySegregationCompliant
    (customerPositionsAndCollateralSeparatedFromOtherProperty indirectIntermediaryCustomer separatedFromIndirectIntermediaryProperty : Prop) : Prop :=
  customerPositionsAndCollateralSeparatedFromOtherProperty ∧ (indirectIntermediaryCustomer → separatedFromIndirectIntermediaryProperty)

/-- Section 4. Permitted depository, identified accounts and separation from noncustomer property. -/
def collateralCustodyCompliant
    (heldAtPermittedDepository accountsClearlyIdentified separateFromNoncustomerProperty : Prop) : Prop :=
  heldAtPermittedDepository ∧ accountsClearlyIdentified ∧ separateFromNoncustomerProperty

/-- Section 5. Daily attributable excess margin value identification and record. -/
def excessMarginRecordingCompliant
    (eachCustomersAttributableExcessIdentifiedAndValued recordedEachBusinessDay : Prop) : Prop :=
  eachCustomersAttributableExcessIdentifiedAndValued ∧ recordedEachBusinessDay

/-- Section 6. Customer-specific use limits and encumbrance conditions below, subject to §§7–8. -/
def collateralUseAllowed
    (supportsCustomersClearedDerivative excessMargin supportsCustomersCredit : Prop) : Prop :=
  supportsCustomersClearedDerivative ∨ (excessMargin ∧ supportsCustomersCredit)

/-- Section 7. Permitted investment required for investment or purchase/resale instruments, with five repo conditions and losses borne by intermediary. -/
def collateralRepoAllowed
    (permittedInvestment agreementWritten atMostOneBusinessDayOrReversibleOnDemand immediateWrittenConfirmation counterpartyUnaffiliated : Prop) : Prop :=
  permittedInvestment ∧ agreementWritten ∧ atMostOneBusinessDayOrReversibleOnDemand ∧ immediateWrittenConfirmation ∧ counterpartyUnaffiliated

/-- Section 8. Narrow customer-specific exception to prohibition on satisfying indirect intermediary obligations from customer collateral. -/
def indirectDefaultCollateralUseAllowed
    (customerOfServicedIndirectIntermediary obligationArisesOrAcceleratesBecauseOfDefault attributableToThatCustomersClearedDerivative : Prop) : Prop :=
  customerOfServicedIndirectIntermediary ∧ obligationArisesOrAcceleratesBecauseOfDefault ∧ attributableToThatCustomersClearedDerivative

/-- Section 9. Three qualification routes plus mandatory regulated clearing agency. -/
def mayProvideClearingServices
    (compliantUnderCanadianPrudentialLaws locallyRegisteredDealer prudentiallyRegulatedEntity compliantWithPermittedJurisdictionClearingCollateralLaws clearedByRegulatedAgency : Prop) : Prop :=
  (compliantUnderCanadianPrudentialLaws ∨ locallyRegisteredDealer ∨ (prudentiallyRegulatedEntity ∧ compliantWithPermittedJurisdictionClearingCollateralLaws)) ∧ clearedByRegulatedAgency

/-- Section 10. Risk identification, monitoring and mitigation and default plans for services to an indirect intermediary. -/
def indirectServiceRiskManagementCompliant
    (providesOrProposesIndirectServices implementedMaterialRiskPolicies defaultManagementPolicies : Prop) : Prop :=
  providesOrProposesIndirectServices → implementedMaterialRiskPolicies ∧ defaultManagementPolicies

/-- Section 11. Risk management policies and information provision to clearing intermediary. -/
def indirectIntermediaryRiskDutiesMet
    (implementedPoliciesToIdentifyMonitorAndMitigateMaterialRisk receivesClearingServices allReasonablyRequiredRiskInformationProvided : Prop) : Prop :=
  implementedPoliciesToIdentifyMonitorAndMitigateMaterialRisk ∧ (receivesClearingServices → allReasonablyRequiredRiskInformationProvided)

/-- Section 12. Seven-year Québec records retention and safe, accessible, durable form. -/
def quebecRetentionCompliant
    (recordsAndSupportAccessibleSafeDurable : Prop) (yearsRetainedFromRelevantExpiry : Nat) : Prop :=
  recordsAndSupportAccessibleSafeDurable ∧ 7 ≤ yearsRetainedFromRelevantExpiry

/-- Section 13. Daily requirements for collateral required, depositories and current valuations with adjustments. -/
def dailyCollateralRecordsCompliant
    (receivesCollateral calculatedAndRecordedRequiredPerCustomerAndTotal providesIndirectServices recordedRequiredAmountsPerIndirectAndCustomer customerDepositoriesRecorded dailyValuationWithAdjustments : Prop) : Prop :=
  (receivesCollateral → calculatedAndRecordedRequiredPerCustomerAndTotal) ∧ (providesIndirectServices → recordedRequiredAmountsPerIndirectAndCustomer) ∧ customerDepositoriesRecorded ∧ dailyValuationWithAdjustments

/-- Section 14. Daily direct intermediary records for margin required by agency and excess held. -/
def dailyDirectRecordsCompliant
    (dailyForEachCustomer recordsCollateralRequiredByEachClearingAgency recordsExcessMarginHeld : Prop) : Prop :=
  dailyForEachCustomer ∧ recordsCollateralRequiredByEachClearingAgency ∧ recordsExcessMarginHeld

/-- Section 15. Daily indirect intermediary records by intermediary, totals and excess margin. -/
def dailyIndirectRecordsCompliant
    (dailyForEachCustomer recordsRequiredByEachClearingIntermediary recordsSumOfRequirements recordsExcessMarginHeld : Prop) : Prop :=
  dailyForEachCustomer ∧ recordsRequiredByEachClearingIntermediary ∧ recordsSumOfRequirements ∧ recordsExcessMarginHeld

/-- Section 16. Identification in direct intermediary and clearing agency accounts. -/
def directIdentifyingRecordsCompliant
    (anytimeInOwnAndClearingAgencyAccounts identifiesOwnPositionsAndProperty identifiesEachCustomersPositionsAndCollateralValue : Prop) : Prop :=
  anytimeInOwnAndClearingAgencyAccounts ∧ identifiesOwnPositionsAndProperty ∧ identifiesEachCustomersPositionsAndCollateralValue

/-- Section 17. Identification in indirect intermediary and upstream clearing intermediary accounts. -/
def indirectIdentifyingRecordsCompliant
    (anytimeInOwnAndClearingIntermediaryAccounts identifiesOwnPositionsAndProperty identifiesEachCustomersPositionsAndCollateralValue : Prop) : Prop :=
  anytimeInOwnAndClearingIntermediaryAccounts ∧ identifiesOwnPositionsAndProperty ∧ identifiesEachCustomersPositionsAndCollateralValue

/-- Section 18. Both intermediaries can identify indirect and customer property/positions and customer collateral value. -/
def multipleIntermediaryRecordsCompliant
    (servicesForIndirectIntermediary recordsPermitBothPartiesAnytimeIdentificationOfIndirectAndCustomerHoldings : Prop) : Prop :=
  servicesForIndirectIntermediary → recordsPermitBothPartiesAnytimeIdentificationOfIndirectAndCustomerHoldings

/-- Section 19. Investment, valuation, asset, depository and disposition records. -/
def collateralInvestmentRecordCompliant
    (investmentDate identifiesEachIntermediary dailyValuationGainsLossesAndSupport assetDescription identifiesEachDepository dispositionDateAndRealizedResult dispositionActors : Prop) : Prop :=
  investmentDate ∧ identifiesEachIntermediary ∧ dailyValuationGainsLossesAndSupport ∧ assetDescription ∧ identifiesEachDepository ∧ dispositionDateAndRealizedResult ∧ dispositionActors

/-- Section 20. Record each customer collateral currency conversion. -/
def currencyConversionRecordCompliant
    (conversionOfCustomerCollateral recordKept : Prop) : Prop :=
  conversionOfCustomerCollateral → recordKept

/-- Section 21. Timely delivery of applicable clearing agency disclosures and policies to customer or indirect intermediary. -/
def clearingAgencyDisclosureDeliveryCompliant
    (firstTradeOccurs suppliedAgencyDisclosureAndPolicyBeforeFirstTrade subsequentApplicableUpdateReceived providedUpdateWithinReasonableTime : Prop) : Prop :=
  (firstTradeOccurs → suppliedAgencyDisclosureAndPolicyBeforeFirstTrade) ∧ (subsequentApplicableUpdateReceived → providedUpdateWithinReasonableTime)

/-- Section 22. Detail treatment of collateral outside regulated agency at default given bankruptcy and insolvency laws, with later change updates. -/
def intermediaryCustomerDisclosureCompliant
    (firstTradeOccurs writtenCollateralAndInsolvencyDisclosureBeforeFirstTrade disclosureLaterChanges writtenChangeNoticeWithinReasonableTime : Prop) : Prop :=
  (firstTradeOccurs → writtenCollateralAndInsolvencyDisclosureBeforeFirstTrade) ∧ (disclosureLaterChanges → writtenChangeNoticeWithinReasonableTime)

/-- Section 23. Indirect clearing risks and transfer/liquidation policies before first trade, updates on default procedure changes. -/
def indirectCustomerDisclosureCompliant
    (firstTradeOccurs writtenMaterialRisksAndPortingOrLiquidationDisclosureBeforeFirstTrade defaultProceduresChange writtenChangeNoticeWithinReasonableTime : Prop) : Prop :=
  (firstTradeOccurs → writtenMaterialRisksAndPortingOrLiquidationDisclosureBeforeFirstTrade) ∧ (defaultProceduresChange → writtenChangeNoticeWithinReasonableTime)

/-- Section 24. Direct route to regulated clearing agency and indirect route to clearing intermediary, with initial and daily required data. -/
def intermediaryInformationFlowCompliant
    (validUpstreamRecipient identifiedCustomerPositionsAndCollateralBeforeFirstSubmission dailyPositionsAndCurrentCollateralValueUpdates : Prop) : Prop :=
  validUpstreamRecipient ∧ identifiedCustomerPositionsAndCollateralBeforeFirstSubmission ∧ dailyPositionsAndCurrentCollateralValueUpdates

/-- Section 25. Electronic monthly collateral reports using form F1 or F2 within ten business days. -/
def quebecCollateralReportCompliant
    (receivesCustomerCollateral electronicallyFiledWithSecuritiesAuthority correctCompletedForm : Prop) (businessDaysAfterMonthEnd : Nat) : Prop :=
  receivesCustomerCollateral → electronicallyFiledWithSecuritiesAuthority ∧ correctCompletedForm ∧ businessDaysAfterMonthEnd ≤ 10

/-- Section 1. Property received for qualifying purposes or posted for a customer's margin. -/
def customerCollateral (propertyReceivedOrHeldForCustomer qualifiesByClearedDerivativePurpose
    postedForCustomersClearedDerivativeMargin : Prop) : Prop :=
  (propertyReceivedOrHeldForCustomer ∧ qualifiesByClearedDerivativePurpose) ∨
    postedForCustomersClearedDerivativeMargin

def directIntermediary (participantOfRelevantRegulatedAgency directlyServesCustomer
    requiresReceivesOrHoldsCustomersCollateral : Prop) : Prop :=
  participantOfRelevantRegulatedAgency ∧ directlyServesCustomer ∧ requiresReceivesOrHoldsCustomersCollateral

def segregated (separatelyHeld separatelyAccountedFor : Prop) : Prop :=
  separatelyHeld ∨ separatelyAccountedFor

/-- Version markers for the separate local definition of Canadian financial institution. -/
def originalLocalFinancialInstitutionDefinitionPresent (date : Nat) : Prop :=
  20170703 ≤ date ∧ ¬ CustomerClearing2023Amendment.amendmentInForceOn date

/-- Section 6. An encumbrance must satisfy the collateral route or authorized secured obligation. -/
def customerEncumbranceAllowed (qualifyingExcessMarginUse securesClearedDerivativeObligation
    benefitsCustomerOrResponsibleClearingEntity : Prop) : Prop :=
  qualifyingExcessMarginUse ∨
    (securesClearedDerivativeObligation ∧ benefitsCustomerOrResponsibleClearingEntity)

/-- Section 7. Losses from collateral investment or use are borne by the intermediary. -/
def collateralInvestmentLossDutyMet (lossFromCoveredCollateralInvestmentOrUse
    intermediaryBearsLoss : Prop) : Prop :=
  lossFromCoveredCollateralInvestmentOrUse → intermediaryBearsLoss

end QuebecLaw.Derivatives.CustomerCollateralIntermediaries
