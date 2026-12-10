/-! Partial original 2017 text of Regulation 94-102, sections 26–50. -/
namespace QuebecLaw.Derivatives.ClearingAgencyCollateral

inductive CollateralPurpose where
  | marginsGuaranteesSecuresSettlesOrAdjustsCustomerDerivative
  | customerCredit (excessMargin : Prop)
  | other

def CollateralPurpose.allowed : CollateralPurpose → Prop
  | .marginsGuaranteesSecuresSettlesOrAdjustsCustomerDerivative => True
  | .customerCredit excess => excess
  | .other => False

def lienCompliant (permittedExcessMarginUse securesObligationFromCustomerDerivative
    inFavourOfCustomerOrResponsibleAgencyOrIntermediary : Prop) : Prop :=
  permittedExcessMarginUse ∨
    (securesObligationFromCustomerDerivative ∧ inFavourOfCustomerOrResponsibleAgencyOrIntermediary)

inductive CollateralInvestment where
  | outright (permittedInvestment : Prop)
  | resaleOrRepurchase (permittedInvestment written atMostOneBusinessDayOrOnDemand
      immediateWrittenConfirmation unaffiliatedCounterparty : Prop)

def CollateralInvestment.allowed : CollateralInvestment → Prop
  | .outright permitted => permitted
  | .resaleOrRepurchase permitted written term confirmation unaffiliated =>
    permitted ∧ written ∧ term ∧ confirmation ∧ unaffiliated

structure DailyClearingRecords where
  receivesCollateral : Prop
  customerAndAggregateRequirementsCalculatedAndRecordedEachBusinessDay : Prop
  eachDepositoryRecorded : Prop
  currentValuesCalculatedEachBusinessDayPerDirectIntermediary : Prop
  accrualsGainsLossesChargesAndDistributionsOrTransfersIncluded : Prop

def DailyClearingRecords.compliant (facts : DailyClearingRecords) : Prop :=
  (facts.receivesCollateral → facts.customerAndAggregateRequirementsCalculatedAndRecordedEachBusinessDay) ∧
    facts.eachDepositoryRecorded ∧ facts.currentValuesCalculatedEachBusinessDayPerDirectIntermediary ∧
    facts.accrualsGainsLossesChargesAndDistributionsOrTransfersIncluded

structure InvestmentRecords where
  investmentDateAndIntermediaries : Prop
  dailyMarketValuationAndUnrealizedResultsWithSupport : Prop
  assetDescriptionsAndPermittedDepositories : Prop
  dispositionDateRealizedResultsAndPersons : Prop

def InvestmentRecords.complete (facts : InvestmentRecords) : Prop :=
  facts.investmentDateAndIntermediaries ∧ facts.dailyMarketValuationAndUnrealizedResultsWithSupport ∧
    facts.assetDescriptionsAndPermittedDepositories ∧ facts.dispositionDateRealizedResultsAndPersons

def directIntermediaryChangeDisclosureCompliant
    (relevantChangeAfterFirstAcceptance writtenDescriptionToDirectIntermediaryInReasonableTime : Prop) :
    Prop :=
  relevantChangeAfterFirstAcceptance → writtenDescriptionToDirectIntermediaryInReasonableTime

def transferUponCustomerRequestRequired
    (customerRequestedAndConsented customerAccountNotInDefault
      appropriateReceivingAndRemainingMargins receivingDirectIntermediaryConsents
      transferringAndReceivingDirectIntermediariesNotInDefault : Prop) : Prop :=
  customerRequestedAndConsented ∧ customerAccountNotInDefault ∧
    appropriateReceivingAndRemainingMargins ∧ receivingDirectIntermediaryConsents ∧
    transferringAndReceivingDirectIntermediariesNotInDefault

inductive LocalClearingVenue where
  | britishColumbiaManitobaOrOntario (regulatedClearingAgency : Prop)
  | otherLocalJurisdiction (qualifyingCentralCounterpartyOrRegulatedClearingAgency : Prop)

def LocalClearingVenue.eligible : LocalClearingVenue → Prop
  | .britishColumbiaManitobaOrOntario allowed | .otherLocalJurisdiction allowed => allowed

def foreignAgencySubstitutionAvailable
    (foreignHeadOfficeOrPrincipalBusiness localCustomerDerivative compliesWithRecognitionOrExemption
      followsListedForeignLaw followsResidualDomesticProvisions : Prop) : Prop :=
  foreignHeadOfficeOrPrincipalBusiness ∧ localCustomerDerivative ∧
    compliesWithRecognitionOrExemption ∧ followsListedForeignLaw ∧ followsResidualDomesticProvisions

inductive ExemptionJurisdiction where
  | quebec | ontario | alberta | other

inductive ExemptionActor where
  | regulator | securitiesRegulatoryAuthority | other

def ExemptionJurisdiction.actorPermitted : ExemptionJurisdiction → ExemptionActor → Prop
  | .ontario, .regulator | .quebec, .securitiesRegulatoryAuthority => True
  | .alberta, .regulator | .alberta, .securitiesRegulatoryAuthority
  | .other, .regulator | .other, .securitiesRegulatoryAuthority => True
  | _, _ => False

def ExemptionJurisdiction.requiresAppendixBStatute : ExemptionJurisdiction → Prop
  | .alberta | .ontario => False
  | _ => True

/-- Section 26. Daily report of positions and held and posted collateral, per direct customer or each indirect intermediary's customer. -/
def customerCollateralReportCompliant
    (calculatedAndAvailableDaily requiredRecipient currentPositions currentHeldCollateral currentPostedCollateral : Prop) : Prop :=
  calculatedAndAvailableDaily ∧ requiredRecipient ∧ currentPositions ∧ currentHeldCollateral ∧ currentPostedCollateral

/-- Section 27. Written investment disclosure to customer or applicable indirect intermediary. -/
def intermediaryInvestmentDisclosureCompliant
    (investsCustomerCollateral initialWrittenDisclosureBeforeFirstDerivative changed timelyWrittenChangeDisclosure : Prop) : Prop :=
  investsCustomerCollateral → initialWrittenDisclosureBeforeFirstDerivative ∧ (changed → timelyWrittenChangeDisclosure)

/-- Section 28. Collect gross initial margin per customer. -/
def initialMarginCollectionCompliant
    (collectedForEachCustomer onGrossBasis : Prop) : Prop :=
  collectedForEachCustomer ∧ onGrossBasis

/-- Section 29. Segregate both positions and collateral from others and agency. -/
def customerSegregationCompliant
    (customerPositionsAndCollateralSegregatedFromOthersIncludingAgency : Prop) : Prop :=
  customerPositionsAndCollateralSegregatedFromOthersIncludingAgency

/-- Section 30. Identified accounts at permitted depository, separate from other property. -/
def customerCollateralHoldingCompliant
    (atPermittedDepository accountsClearlyIdentified separateFromNonCustomerProperty : Prop) : Prop :=
  atPermittedDepository ∧ accountsClearlyIdentified ∧ separateFromNonCustomerProperty

/-- Section 31. Daily excess margin value identification and record. -/
def excessMarginRecordCompliant
    (eachBusinessDay identifiedAndRecordedPerIntermediaryCustomers : Prop) : Prop :=
  eachBusinessDay ∧ identifiedAndRecordedPerIntermediaryCustomers

/-- Section 32. Limited customer-specific collateral uses and separate restrictions on liens. -/
def customerCollateralUseAllowed
    (purpose : CollateralPurpose) (sections33And34SatisfiedWhereApplicable : Prop) : Prop :=
  purpose.allowed ∧ sections33And34SatisfiedWhereApplicable

/-- Section 33. Permitted investment, restricted transactions and noncustomer loss allocation. -/
def customerCollateralInvestmentAllowed
    (investment : CollateralInvestment) (lossBorneByAgencyOrParticipatingIntermediaryAndNeverCustomer : Prop) : Prop :=
  investment.allowed ∧ lossBorneByAgencyOrParticipatingIntermediaryAndNeverCustomer

/-- Section 34. Default-only exception for intermediary obligation attributable to that customer. -/
def collateralUseForIntermediaryDefaultAllowed
    (agencyProvidesClearing obligationAroseOrAcceleratedDueToDefault attributableToThatCustomersClearedDerivative : Prop) : Prop :=
  agencyProvidesClearing ∧ obligationAroseOrAcceleratedDueToDefault ∧ attributableToThatCustomersClearedDerivative

/-- Section 35. Regulation 24-102 Part 3 with regulated agency substituted for recognized agency. -/
def substitutedClearingAgencyRiskRulesApply
    (regulatedClearingAgency : Prop) : Prop :=
  regulatedClearingAgency

/-- Section 36. Parts 6 and 7 retention until derivative expiry or termination. -/
def clearingRecordsRetentionCompliant
    (recordsAndSupportingDocuments safeAccessibleDurable retainedUntilExpiryOrTermination : Prop) : Prop :=
  recordsAndSupportingDocuments ∧ safeAccessibleDurable ∧ retainedUntilExpiryOrTermination

/-- Section 37. Daily requirements and values, depositories and collateral movements by direct intermediary customers. -/
def dailyClearingRecordsCompliant
    (facts : DailyClearingRecords) : Prop :=
  facts.compliant

/-- Section 38. Identifiability of direct and indirect positions and assets at any time. -/
def identifyingClearingRecordsCompliant
    (atAnyTime agencyAndEachDirectIntermediaryCanIdentify directIntermediaryProperty andItsCustomersPositionsAndCollateral indirectIntermediaryCustomersPositionsAndCollateral : Prop) : Prop :=
  atAnyTime ∧ agencyAndEachDirectIntermediaryCanIdentify ∧ directIntermediaryProperty ∧ andItsCustomersPositionsAndCollateral ∧ indirectIntermediaryCustomersPositionsAndCollateral

/-- Section 39. Investment dates, parties, valuations, instruments, depositories and disposition results. -/
def investmentRecordsCompliant
    (investmentMade : Prop) (facts : InvestmentRecords) : Prop :=
  investmentMade → facts.complete

/-- Section 40. Record each collateral currency conversion. -/
def conversionRecordCompliant
    (currencyConversion recordKept : Prop) : Prop :=
  currencyConversion → recordKept

/-- Section 41. Initial written notice and subsequent changes for direct intermediary. -/
def directIntermediaryInitialDisclosureCompliant
    (beforeFirstClearedDerivative writtenToClearingDirectIntermediary explainsSegregationUseTransferOrLiquidation lawOnDefault enforcementCircumstances : Prop) : Prop :=
  beforeFirstClearedDerivative ∧ writtenToClearingDirectIntermediary ∧ explainsSegregationUseTransferOrLiquidation ∧ lawOnDefault ∧ enforcementCircumstances

/-- Section 42. Verify information received under section 24(1). -/
def customerInformationVerificationCompliant
    (rulesPoliciesOrProceduresReasonablyConfirmCompletenessAndTimeliness : Prop) : Prop :=
  rulesPoliciesOrProceduresReasonablyConfirmCompletenessAndTimeliness

/-- Section 43. Original F3/A3 electronic reporting within ten business days, with Québec recipient distinction. -/
def originalMonthlyRegulatoryReportCompliant
    (receivedCustomerCollateral electronicallyDeliveredToCompetentRecipient formF3Completed : Prop) (businessDaysAfterMonthEnd : Nat) : Prop :=
  receivedCustomerCollateral → electronicallyDeliveredToCompetentRecipient ∧ formF3Completed ∧ businessDaysAfterMonthEnd ≤ 10

/-- Section 44. Daily direct-intermediary report with four value and location fields. -/
def directIntermediaryReportCompliant
    (dailyCalculatedAndAvailable directIntermediaryProvidedCollateral eachCustomerPositionValue heldCollateralPerCustomer depositoryAggregateValue andDepositoryLocations : Prop) : Prop :=
  dailyCalculatedAndAvailable ∧ directIntermediaryProvidedCollateral ∧ eachCustomerPositionValue ∧ heldCollateralPerCustomer ∧ depositoryAggregateValue ∧ andDepositoryLocations

/-- Section 45. Written policy before first derivative, and timely written updates. -/
def agencyInvestmentDisclosureCompliant
    (investsCollateral writtenPolicyToDirectIntermediaryBeforeFirstDerivative changeOccurred reasonableTimeWrittenChangeNotice : Prop) : Prop :=
  investsCollateral → writtenPolicyToDirectIntermediaryBeforeFirstDerivative ∧ (changeOccurred → reasonableTimeWrittenChangeNotice)

/-- Section 46. Default transfer and instructed reasonable efforts, plus separate customer-request route. -/
def defaultTransferCompliant
    (defaultOfDirectIntermediary facilitatedTransferOfPositionsAndCollateralOrProceedsToNonDefaultingDirect reasonableEffortsToFollowCustomerInstructions : Prop) : Prop :=
  defaultOfDirectIntermediary → facilitatedTransferOfPositionsAndCollateralOrProceedsToNonDefaultingDirect ∧ reasonableEffortsToFollowCustomerInstructions

/-- Section 47. Reasonable portability mechanism after default or customer request. -/
def indirectIntermediaryPortabilityCompliant
    (clearsForIndirectIntermediary reasonableMechanismOnDefaultOrCustomerRequestToNonDefaultingIntermediaries : Prop) : Prop :=
  clearsForIndirectIntermediary → reasonableMechanismOnDefaultOrCustomerRequestToNonDefaultingIntermediaries

/-- Section 48. Intermediary substitute compliance and separate agency route, preserving Appendix A residual duties. -/
def foreignIntermediarySubstitutionAvailable
    (foreignHeadOfficeOrPrincipalBusiness localCustomerDerivative : Prop) (venue : LocalClearingVenue) (listedForeignAuthorization followsListedForeignLaw followsResidualDomesticProvisions : Prop) : Prop :=
  foreignHeadOfficeOrPrincipalBusiness ∧ localCustomerDerivative ∧ venue.eligible ∧ listedForeignAuthorization ∧ followsListedForeignLaw ∧ followsResidualDomesticProvisions

/-- Section 49. Exemptions in all or part, with Ontario-only regulator, Québec actor distinction and statute route. -/
def exemptionAuthorityAvailable
    (jurisdiction : ExemptionJurisdiction) (actor : ExemptionActor) (issuedUnderAppendixBStatute : Prop) : Prop :=
  jurisdiction.actorPermitted actor ∧ (jurisdiction.requiresAppendixBStatute → issuedUnderAppendixBStatute)

/-- Section 50. Original regulation effective July 3, 2017. -/
def originalTextCommenced
    (date : Nat) : Prop :=
  20170703 ≤ date

end QuebecLaw.Derivatives.ClearingAgencyCollateral
