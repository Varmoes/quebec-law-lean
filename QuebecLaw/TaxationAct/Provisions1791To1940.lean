import Std.Internal.Rat

namespace QuebecLaw.TaxationAct.Provisions1791To1940

open Std.Internal

/-- The caller verifies the edition and any governing transitional rules for the facts. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

private def smaller (a b : Rat) : Rat := if a < b then a else b

/-- I-3, s. 418.1.5. Difference between statutory aggregates. -/
def foreignResourceExcess (law : Applicability)
    (secondParagraph thirdParagraph excess : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (excess = secondParagraph - thirdParagraph)

/-- I-3, s. 418.1.6. Country-specific year-end scope. -/
def adjustedForeignResourceExpenseScope (law : Applicability)
    (nonCanadianCountry yearEndMeasurement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonCanadianCountry ∧ yearEndMeasurement)

/-- I-3, s. 418.1.7. Identifies country-specific resource income. -/
def foreignResourceIncomeScope (law : Applicability)
    (nonCanadianCountry incomeFromClassifiedSources : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonCanadianCountry ∧ incomeFromClassifiedSources)

/-- I-3, s. 418.1.8. Identifies country-specific resource loss. -/
def foreignResourceLossScope (law : Applicability)
    (nonCanadianCountry lossFromClassifiedSources : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (nonCanadianCountry ∧ lossFromClassifiedSources)

/-- I-3, s. 418.1.9. Global limit uses lower statutory amount. -/
def globalForeignResourceLimit (law : Applicability)
    (firstStatutoryAmount secondStatutoryAmount limit : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (limit = smaller firstStatutoryAmount secondStatutoryAmount)

/-- I-3, s. 418.1.10. Ordinary residence condition for deduction. -/
def residentForeignResourceDeductionGateway (law : Applicability)
    (residentCanadaThroughoutYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentCanadaThroughoutYear)

/-- I-3, s. 418.1.11. Identifies move into or out of Canadian residence during year. -/
def partialYearForeignResourceGateway (law : Applicability)
    (becameResident ceasedResident : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (becameResident ∨ ceasedResident)

/-- I-3, s. 418.2. Identifies classified oil and gas property cost or expense. -/
def canadianOilGasEnablingExpense (law : Applicability)
    (incurredCost classifiedCanadianOilGasPropertyCost : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (incurredCost ∧ classifiedCanadianOilGasPropertyCost)

/-- I-3, s. 418.3. Identifies excluded consideration for shares or their rights. -/
def excludedShareCost (law : Applicability)
    (considerationForShare considerationForRightInShare : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (considerationForShare ∨ considerationForRightInShare)

/-- I-3, s. 418.4. Classifies received or receivable related assistance. -/
def oilGasAssistanceTrigger (law : Applicability)
    (assistanceReceived assistanceReceivable relatedToClassifiedCost : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((assistanceReceived ∨ assistanceReceivable) ∧ relatedToClassifiedCost)

/-- I-3, s. 418.5. Computes aggregate less statutory deductions. -/
def cumulativeOilGasExpenseDifference (law : Applicability)
    (aggregate deductions cumulative : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (cumulative = aggregate - deductions)

/-- I-3, s. 418.6. Aggregates separately classified deductions from cumulative expense. -/
def cumulativeOilGasDeductions (law : Applicability)
    (includedAmounts : List Rat)
    (deductions : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deductions = includedAmounts.foldl (· + ·) 0)

/-- I-3, s. 418.6.1. Models difference for first amount. -/
def firstOilGasStatutoryAmount (law : Applicability)
    (classifiedAggregate statutoryOffset amount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (amount = classifiedAggregate - statutoryOffset)

/-- I-3, s. 418.6.2. Models difference for second amount. -/
def secondOilGasStatutoryAmount (law : Applicability)
    (classifiedAggregate statutoryOffset amount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (amount = classifiedAggregate - statutoryOffset)

/-- I-3, s. 418.6.3. Identifies costs subject to acceleration definition. -/
def acceleratedOilGasCostGate (law : Applicability)
    (incurredExpense relevantAcceleratedCriteria : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (incurredExpense ∧ relevantAcceleratedCriteria)

/-- I-3, s. 418.7. Caps authorized expense deduction at statutory aggregate. -/
def oilGasDeductionMaximum (law : Applicability)
    (classifiedMaximum deduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deduction ≤ classifiedMaximum)

/-- I-3, s. 418.12. Identifies historic cutoff for modified section 358. -/
def historicDispositionLimit (law : Applicability)
    (dispositionBeforeStatutoryCutoff : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (dispositionBeforeStatutoryCutoff)

/-- I-3, s. 418.15. Identifies ownership relationship for corporate reserve. -/
def resourceReserveScope (law : Applicability)
    (corporation originalOrPredecessorOwner : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ originalOrPredecessorOwner)

/-- I-3, s. 418.16. Applies cutoff to Canadian resource acquisition. -/
def historicCanadianAcquisitionGate (law : Applicability)
    (corporation canadianResourceProperty : Prop)
    (acquisitionDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ canadianResourceProperty ∧ 19711231 < acquisitionDate)

/-- I-3, s. 418.17. Applies cutoff to foreign resource acquisition. -/
def historicForeignAcquisitionGate (law : Applicability)
    (corporation foreignResourceProperty : Prop)
    (acquisitionDate : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ foreignResourceProperty ∧ 19711231 < acquisitionDate)

/-- I-3, s. 418.17.1. Identifies portion of deduction attributable to a country. -/
def foreignDeductionCountryAttributionGate (law : Applicability)
    (deductedUnder41817 reasonablyAttributedToCountry : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deductedUnder41817 ∧ reasonablyAttributedToCountry)

/-- I-3, s. 418.17.2. Identifies expenditure for country allocation. -/
def specifiedForeignExpenseAllocationGate (law : Applicability)
    (specifiedExpenseIncurred inRelationToCountry : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (specifiedExpenseIncurred ∧ inRelationToCountry)

/-- I-3, s. 418.17.3. Identifies successor acquisition within special rule. -/
def foreignPropertyCorporateAcquisition (law : Applicability)
    (corporation acquiredForeignResourceProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ acquiredForeignResourceProperty)

/-- I-3, s. 418.18. Identifies historical oil business date branch. -/
def historicOilBusinessAcquisition (law : Applicability)
    (corporation oilBusiness : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ oilBusiness ∧ 19740506 < date)

/-- I-3, s. 418.19. Identifies oil business branch for successor development expense. -/
def historicOilBusinessAcquisitionForDevelopment (law : Applicability)
    (corporation oilBusiness : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ oilBusiness ∧ 19740506 < date)

/-- I-3, s. 418.20. Identifies classified final amount referenced by section 418.19. -/
def section41819AmountGateway (law : Applicability)
    (corporationUnder41819 classifiedAmount : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporationUnder41819 ∧ classifiedAmount)

/-- I-3, s. 418.21. Models Canadian resource acquisition after statutory date. -/
def post1979CanadianAcquisition (law : Applicability)
    (corporation acquiredCanadianResourceProperty : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ acquiredCanadianResourceProperty ∧ 19791211 < date)

/-- I-3, s. 418.22. Identifies incorporated application-act rule. -/
def applicationActCrossReferencePartOne (law : Applicability)
    (applicablePartOfSection884 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicablePartOfSection884)

/-- I-3, s. 418.23. Identifies incorporated application-act rule for this section. -/
def applicationActCrossReferencePartTwo (law : Applicability)
    (applicablePartOfSection884 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (applicablePartOfSection884)

/-- I-3, s. 418.24. Limits sections 418.17 and 418.17.3 to covered acquisition corporation. -/
def foreignResourceSuccessorRestriction (law : Applicability)
    (corporation acquiredCoveredForeignResourceProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ acquiredCoveredForeignResourceProperty)

/-- I-3, s. 418.25. Identifies expense potentially reclassified after qualifying succession. -/
def resourceSuccessorReclassificationGateway (law : Applicability)
    (canadianResourceAcquired section41819Applies expenseIncludedForOilOrGasWell : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (canadianResourceAcquired ∧ section41819Applies ∧ expenseIncludedForOilOrGasWell)

/-- I-3, s. 418.26. Identifies post-November 12 1981 acquisition of corporate control. -/
def post1981ControlChangeGateway (law : Applicability)
    (controlAcquired : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (controlAcquired ∧ 19811112 < date)

/-- I-3, s. 418.28. Identifies base for paragraph e adjustment. -/
def section41826ParagraphEAmount (law : Applicability)
    (appliesParagraphE amountCalculatedUnder41828 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesParagraphE ∧ amountCalculatedUnder41828)

/-- I-3, s. 418.29. Identifies base for paragraph f adjustment. -/
def section41826ParagraphFAmount (law : Applicability)
    (appliesParagraphF amountCalculatedUnder41829 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (appliesParagraphF ∧ amountCalculatedUnder41829)

/-- I-3, s. 418.29.1. Identifies qualifying amalgamation excluding subsection 4. -/
def amalgamationResourceGateway (law : Applicability)
    (amalgamationUnder544 subsection4Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amalgamationUnder544 ∧ ¬ subsection4Applies)

/-- I-3, s. 418.30. Models corporate control-acquisition route to resource expense treatment. -/
def acquiredControlCorporateResourceGateway (law : Applicability)
    (corporateTaxpayer controlAcquired : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateTaxpayer ∧ controlAcquired)

/-- I-3, s. 418.31. Identifies original-owner disposition during tax year. -/
def originalCanadianOwnerDisposition (law : Applicability)
    (originalCanadianOwner substantiallyAllCanadianResourcePropertiesDisposed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (originalCanadianOwner ∧ substantiallyAllCanadianResourcePropertiesDisposed)

/-- I-3, s. 418.31.1. Identifies original owner's qualifying disposition for separate rule. -/
def originalCanadianOwnerSuccessorDesignationGate (law : Applicability)
    (originalCanadianOwner substantiallyAllCanadianResourcePropertiesDisposed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (originalCanadianOwner ∧ substantiallyAllCanadianResourcePropertiesDisposed)

/-- I-3, s. 418.32. Models post-June 5 1987 foreign resource disposition. -/
def historicalForeignDisposition (law : Applicability)
    (originalForeignOwner substantiallyAllForeignResourcePropertiesDisposed : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (originalForeignOwner ∧ substantiallyAllForeignResourcePropertiesDisposed ∧ 19870605 < date)

/-- I-3, s. 418.32.1. Identifies original-owner country-specific property disposition. -/
def countryForeignOwnerDisposition (law : Applicability)
    (originalForeignOwner substantiallyAllCountryPropertiesDisposed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (originalForeignOwner ∧ substantiallyAllCountryPropertiesDisposed)

/-- I-3, s. 418.32.2. Identifies country-specific disposition for adjustment. -/
def countryForeignOwnerDispositionAdjustmentGate (law : Applicability)
    (originalForeignOwner substantiallyAllCountryPropertiesDisposed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (originalForeignOwner ∧ substantiallyAllCountryPropertiesDisposed)

/-- I-3, s. 418.33. Identifies predecessor-to-corporation Canadian resource transaction. -/
def predecessorCanadianDisposition (law : Applicability)
    (predecessorCanadianOwner disposedResourceToCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (predecessorCanadianOwner ∧ disposedResourceToCorporation)

/-- I-3, s. 418.34. Identifies post-June 5 1987 foreign disposition by predecessor. -/
def historicPredecessorForeignDisposition (law : Applicability)
    (predecessorForeignOwner substantiallyAllForeignDisposed : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (predecessorForeignOwner ∧ substantiallyAllForeignDisposed ∧ 19870605 < date)

/-- I-3, s. 418.34.1. Classifies foreign resource predecessor disposition. -/
def predecessorForeignDispositionToCorporation (law : Applicability)
    (predecessorForeignOwner disposedForeignResourceToCorporation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (predecessorForeignOwner ∧ disposedForeignResourceToCorporation)

/-- I-3, s. 418.35. Identifies residual acquisition outside listed succession rules. -/
def resourceResidualAcquisitionGate (law : Applicability)
    (acquiredCanadianOrForeignResourceProperty noListedSuccessorRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiredCanadianOrForeignResourceProperty ∧ noListedSuccessorRule)

/-- I-3, s. 418.36. Models historical disposition cutoff. -/
def preJune1987DispositionGateway (law : Applicability)
    (disposedResourceProperty : Prop)
    (date : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (disposedResourceProperty ∧ date < 19870606)

/-- I-3, s. 418.37. Identifies limited partner and excess expense gateway. -/
def limitedPartnerYearEndGate (law : Applicability)
    (limitedPartnerAtFiscalPeriodEnd positiveClassifiedExcess : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (limitedPartnerAtFiscalPeriodEnd ∧ positiveClassifiedExcess)

/-- I-3, s. 418.38. Models excess of partner’s allocated expenses over applicable amount. -/
def limitedPartnerExpenseExcess (law : Applicability)
    (expenseShare applicableAmount excess : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (excess = expenseShare - applicableAmount)

/-- I-3, s. 418.39. Uses incorporated at-risk definition for partnership. -/
def atRiskAmountCrossReference (law : Applicability)
    (computedByIncorporatedRule : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (computedByIncorporatedRule)

/-- I-3, s. 419. Identifies share subject to deemed cost. -/
def resourceRelatedShareCostGateway (law : Applicability)
    (acquiredCorporateShareOrRight qualifyingCircumstances : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiredCorporateShareOrRight ∧ qualifyingCircumstances)

/-- I-3, s. 419.0.1. Identifies flow-through share acquired by agreement party. -/
def flowThroughShareAcquisitionGateway (law : Applicability)
    (flowThroughShare partyToIssuanceAgreement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (flowThroughShare ∧ partyToIssuanceAgreement)

/-- I-3, s. 419.1. Identifies trigger for sections 419.2–419.4. -/
def historicPaymentOrLoanGateway (law : Applicability)
    (madeQualifyingPaymentOrLoan underHistoric383Subsection3 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (madeQualifyingPaymentOrLoan ∧ underHistoric383Subsection3)

/-- I-3, s. 419.2. Identifies capital property consideration branch. -/
def capitalPropertyRepaymentClass (law : Applicability)
    (under4191 receivesConsideration capitalProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (under4191 ∧ receivesConsideration ∧ capitalProperty)

/-- I-3, s. 419.3. Identifies noncapital property consideration branch. -/
def noncapitalPropertyRepaymentClass (law : Applicability)
    (under4191 receivesConsideration capitalProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (under4191 ∧ receivesConsideration ∧ ¬ capitalProperty)

/-- I-3, s. 419.4. Identifies payment without property consideration. -/
def noPropertyRepaymentClass (law : Applicability)
    (under4191 receivesProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (under4191 ∧ ¬ receivesProperty)

/-- I-3, s. 419.5. Identifies non-designation under federal Act. -/
def federalDesignationAbsenceGate (law : Applicability)
    (corporation designatedFederally : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ ¬ designatedFederally)

/-- I-3, s. 419.6. Matches provincial deduction to classified federal amount. -/
def matchingFederalResourceDeduction (law : Applicability)
    (federalDeductible provincialDeduction : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (provincialDeduction = federalDeductible)

/-- I-3, s. 419.7. Identifies corporate acquisition of all or substantially all resource properties. -/
def corporateResourcePortfolioAcquisition (law : Applicability)
    (corporation acquiredSubstantiallyAllCanadianOrForeignProperties : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporation ∧ acquiredSubstantiallyAllCanadianOrForeignProperties)

/-- I-3, s. 420. Limits an otherwise authorized expense deduction to reasonable amount. -/
def reasonableDeductionCap (law : Applicability)
    (otherwiseAuthorized reasonableAmount deducted : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (deducted ≤ otherwiseAuthorized ∧ deducted ≤ reasonableAmount)

/-- I-3, s. 421. Identifies a mixed payment including property disposition consideration. -/
def mixedDispositionConsiderationGateway (law : Applicability)
    (amountReceivedOrReceivable partlyDispositionConsideration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountReceivedOrReceivable ∧ partlyDispositionConsideration)

/-- I-3, s. 421.1. Ordinary 50 percent of lesser of amount and reasonable amount. -/
def ordinaryMealExpenseLimit (law : Applicability)
    (qualifyingMealOrEntertainment noStatutoryException : Prop)
    (amount reasonable deemed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (qualifyingMealOrEntertainment ∧ noStatutoryException ∧ deemed = smaller amount reasonable / 2)

/-- I-3, s. 421.1.1. Uses specified share of lesser of paid and reasonable meal expense. -/
def longHaulMeals (law : Applicability)
    (eligibleTravel : Prop)
    (amount reasonable prescribedFraction deemed : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (eligibleTravel ∧ deemed = prescribedFraction * smaller amount reasonable)

/-- I-3, s. 421.2. Identifies claims exempt from section 421.1. -/
def mealExpenseRestrictionException (law : Applicability)
    (isListedMealOrEntertainmentException : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (isListedMealOrEntertainmentException)

/-- I-3, s. 421.3. Identifies bundled conference fee subject to meal valuation. -/
def conferenceMealFeeGateway (law : Applicability)
    (conferenceOrSimilarFee includesFoodBeverageOrEntertainment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (conferenceOrSimilarFee ∧ includesFoodBeverageOrEntertainment)

/-- I-3, s. 421.4. Identifies transport modes excluded from meal classification. -/
def carrierTravelExclusion (law : Applicability)
    (airplane train bus : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (airplane ∨ train ∨ bus)

/-- I-3, s. 421.4.1. Identifies producer’s allowance-related treatment. -/
def producerMealAllowanceGateway (law : Applicability)
    (producer allowanceForMeals : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (producer ∧ allowanceForMeals)

/-- I-3, s. 421.5. Identifies interest subject to vehicle debt limit. -/
def passengerVehicleInterestGateway (law : Applicability)
    (borrowedFundsUsedForPassengerVehicle interestPaidOrPayable : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (borrowedFundsUsedForPassengerVehicle ∧ interestPaidOrPayable)

/-- I-3, s. 421.6. Identifies lease charges subject to special maximum. -/
def passengerVehicleLeaseRestrictionGateway (law : Applicability)
    (passengerVehicle leaseChargesInTaxYear : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (passengerVehicle ∧ leaseChargesInTaxYear)

/-- I-3, s. 421.7. Identifies joint vehicle application of prescribed caps. -/
def jointVehicleOwnershipOrLeaseGateway (law : Applicability)
    (jointOwners jointLessees : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointOwners ∨ jointLessees)

/-- I-3, s. 421.7.1. Identifies statutory zero-emission vehicle adjustment. -/
def jointZeroEmissionVehicleGateway (law : Applicability)
    (jointlyOwned zeroEmissionPassengerVehicle : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointlyOwned ∧ zeroEmissionPassengerVehicle)

/-- I-3, s. 421.8. Bars expense deduction for prohibited purpose. -/
def prohibitedPurposeExpenseBar (law : Applicability)
    (expenseForProhibitedPurpose deducted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (expenseForProhibitedPurpose → ¬ deducted)

/-- I-3, s. 421.9. Disallows deduction of fines or penalties outside prescribed exception. -/
def finePenaltyDeductionBar (law : Applicability)
    (fineOrPenalty prescribedException deducted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ ((fineOrPenalty ∧ ¬ prescribedException) → ¬ deducted)

/-- I-3, s. 421.10. Disallows interest payable under fiscal law. -/
def fiscalInterestDeductionBar (law : Applicability)
    (interestUnderFiscalLaw deducted : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (interestUnderFiscalLaw → ¬ deducted)

/-- I-3, s. 421.11. Prorates otherwise deductible expense by duly registered days among tourist accommodation days. -/
def registeredAccommodationExpenseFraction (law : Applicability)
    (coveredQuebecTouristAccommodation : Prop)
    (ordinaryDeduction registeredDays accommodationDays permitted : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredQuebecTouristAccommodation ∧ 0 < accommodationDays ∧ 0 ≤ registeredDays ∧ registeredDays ≤ accommodationDays ∧ permitted = ordinaryDeduction * registeredDays / accommodationDays)

/-- I-3, s. 422. Classifies covered events for fair market value valuation. -/
def nonArmLengthBasisGateway (law : Applicability)
    (personalGiftSuccessionOrWill nonchangingBeneficialOwnership nonArmLengthOverpricedAcquisition nonArmLengthUnderpricedDisposition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personalGiftSuccessionOrWill ∨ nonchangingBeneficialOwnership ∨ nonArmLengthOverpricedAcquisition ∨ nonArmLengthUnderpricedDisposition)

/-- I-3, s. 422.1. Identifies disposition subject to special proceeds rule. -/
def specialDispositionProceedsGateway (law : Applicability)
    (disposed qualifiesUnderClassifiedProceedsThreshold : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (disposed ∧ qualifiesUnderClassifiedProceedsThreshold)

/-- I-3, s. 424. Classifies corporate appropriation for shareholder. -/
def shareholderAppropriationGateway (law : Applicability)
    (corporateProperty appropriatedForShareholderBenefit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (corporateProperty ∧ appropriatedForShareholderBenefit)

/-- I-3, s. 425. Identifies pre-2007 petroleum case. -/
def historicPetroleumPropertyGateway (law : Applicability)
    (petroleumProperty acquiredOrDisposed : Prop)
    (taxYearStart : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (petroleumProperty ∧ acquiredOrDisposed ∧ taxYearStart < 20070101)

/-- I-3, s. 426. Identifies disposition branch of historic valuation. -/
def historicPetroleumDispositionValueGateway (law : Applicability)
    (dispositionUnder425 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (dispositionUnder425)

/-- I-3, s. 427. Identifies special unit case for section 426(a). -/
def historicUnitDispositionGateway (law : Applicability)
    (personUnder90 disposesOfSpecifiedUnit : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (personUnder90 ∧ disposesOfSpecifiedUnit)

/-- I-3, s. 427.4. Identifies series under special tax adjustment rule. -/
def transactionSeriesTaxAdjustmentGate (law : Applicability)
    (taxpayerInSeries qualifyingStatutoryCircumstance : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxpayerInSeries ∧ qualifyingStatutoryCircumstance)

/-- I-3, s. 427.4.1. Identifies assessment exception to ordinary assessment limits. -/
def specialAssessmentAuthorityGate (law : Applicability)
    (amountUnder4274 ministerAssessment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountUnder4274 ∧ ministerAssessment)

/-- I-3, s. 427.4.2. Identifies new entity incorporated or otherwise formed during series. -/
def newTaxpayerInSeriesGateway (law : Applicability)
    (taxpayerNewlyExists duringCoveredSeries : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (taxpayerNewlyExists ∧ duringCoveredSeries)

/-- I-3, s. 427.5. Identifies amalgamation or merger for statutory treatment. -/
def mergedCorporationGateway (law : Applicability)
    (amalgamationOrMerger formedSingleCorporateEntity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amalgamationOrMerger ∧ formedSingleCorporateEntity)

/-- I-3, s. 428. Identifies selected receipts accruing in year of death. -/
def accrualAtDeathIncomeScope (law : Applicability)
    (yearOfDeath interest rent royalty annuity remuneration : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearOfDeath ∧ (interest ∨ rent ∨ royalty ∨ annuity ∨ remuneration))

/-- I-3, s. 429. Identifies residual rights or things held at death. -/
def rightsOrThingsAtDeathGateway (law : Applicability)
    (heldAtDeath accruedUnder428 capitalProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (heldAtDeath ∧ ¬ accruedUnder428 ∧ ¬ capitalProperty)

/-- I-3, s. 430. Identifies transfer before election period expires. -/
def transferredRightBeforeDeadline (law : Applicability)
    (rightUnder429 transferredBeforeElectionExpiry : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (rightUnder429 ∧ transferredBeforeElectionExpiry)

/-- I-3, s. 431. Identifies acquired property subject to special right-or-thing basis. -/
def acquiredTransferredRightGate (law : Applicability)
    (acquiredRightUnder430 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiredRightUnder430)

/-- I-3, s. 432. Identifies three excluded property types. -/
def excludedRightsOrThingsClasses (law : Applicability)
    (landHeldInInventory canadianResourceProperty foreignResourceProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (landHeldInInventory ∨ canadianResourceProperty ∨ foreignResourceProperty)

/-- I-3, s. 433. Sets deceased’s deemed proceeds and recipient’s cost at immediate pre-death fair market value. -/
def resourcePropertyDeathBasis (law : Applicability)
    (canadianOrForeignResource : Prop)
    (marketValue proceeds recipientCost : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (canadianOrForeignResource ∧ proceeds = marketValue ∧ recipientCost = marketValue)

/-- I-3, s. 434. Sets proceeds and recipient cost at pre-death fair market value. -/
def inventoryLandDeathBasis (law : Applicability)
    (landInBusinessInventory : Prop)
    (marketValue proceeds recipientCost : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (landInBusinessInventory ∧ proceeds = marketValue ∧ recipientCost = marketValue)

/-- I-3, s. 435. Identifies residence and asset class for rollover exception. -/
def resourceOrInventoryDeathRolloverGate (law : Applicability)
    (propertyUnder433Or434 residentCanadaBeforeDeath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (propertyUnder433Or434 ∧ residentCanadaBeforeDeath)

/-- I-3, s. 436. Deemed disposition proceeds and beneficiary acquisition cost at pre-death fair market value. -/
def capitalPropertyDeathBasis (law : Applicability)
    (capitalProperty : Prop)
    (marketValue proceeds recipientCost : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (capitalProperty ∧ proceeds = marketValue ∧ recipientCost = marketValue)

/-- I-3, s. 437. Identifies special Class 14.1 death treatment. -/
def class141DeathAdjustmentGate (law : Applicability)
    (class141Property qualifyingDeathTransfer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (class141Property ∧ qualifyingDeathTransfer)

/-- I-3, s. 437.1. Identifies accounts subject to deemed payout at death. -/
def netIncomeStabilizationAtDeath (law : Applicability)
    (hasAccountAtDeath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (hasAccountAtDeath)

/-- I-3, s. 437.2. Deems account balance paid immediately before death. -/
def farmStabilizationDeemedPayment (law : Applicability)
    (hasAccountAtDeath : Prop)
    (accountBalance deemedPaid : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (hasAccountAtDeath ∧ deemedPaid = accountBalance)

/-- I-3, s. 439. Identifies acquired depreciable property subject to cost history rules. -/
def deathAcquisitionDepreciationGate (law : Applicability)
    (acquiredThroughDeath depreciableProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (acquiredThroughDeath ∧ depreciableProperty)

/-- I-3, s. 439.1. Identifies exception to default deemed basis. -/
def alternativeDeathBasisGateway (law : Applicability)
    (deemedAcquisitionUnder436 qualifyingFacts : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedAcquisitionUnder436 ∧ qualifyingFacts)

/-- I-3, s. 440. Identifies residence and qualified death transfer for rollover. -/
def spousalOrTrustDeathRollover (law : Applicability)
    (residentCanadaBeforeDeath qualifyingDeathTransfer : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (residentCanadaBeforeDeath ∧ qualifyingDeathTransfer)

/-- I-3, s. 441.1. Identifies transfer conditions for net income account rollover. -/
def netStabilizationRolloverGate (law : Applicability)
    (netIncomeStabilizationAccount transferredAsConsequenceOfDeath qualifyingTransferee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (netIncomeStabilizationAccount ∧ transferredAsConsequenceOfDeath ∧ qualifyingTransferee)

/-- I-3, s. 441.2. Identifies transfer conditions for farm income account rollover. -/
def farmStabilizationRolloverGate (law : Applicability)
    (farmIncomeStabilizationAccount transferredAsConsequenceOfDeath qualifyingTransferee : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (farmIncomeStabilizationAccount ∧ transferredAsConsequenceOfDeath ∧ qualifyingTransferee)

/-- I-3, s. 442. Identifies valid election against listed death rollovers. -/
def representativeElectionOut (law : Applicability)
    (legalRepresentative madeEffectiveElection forCoveredProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (legalRepresentative ∧ madeEffectiveElection ∧ forCoveredProperty)

/-- I-3, s. 444. Identifies deceased-to-child transfer covered by rollover rule. -/
def childTransferRolloverGate (law : Applicability)
    (deceasedIndividual qualifyingChild coveredTransferredProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deceasedIndividual ∧ qualifyingChild ∧ coveredTransferredProperty)

/-- I-3, s. 445. Identifies trust that otherwise qualifies but for payment of debts. -/
def willTrustDebtPaymentGate (law : Applicability)
    (trustCreatedByWill otherwiseQualifies failsDueToDebtPayment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trustCreatedByWill ∧ otherwiseQualifies ∧ failsDueToDebtPayment)

/-- I-3, s. 446. Identifies excess property value branch. -/
def propertyExceedsRelevantDebts (law : Applicability)
    (marketValue relevantDebts : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (relevantDebts < marketValue)

/-- I-3, s. 447. Deducts outstanding secured debt from fair market value. -/
def securedDebtFairValueDeduction (law : Applicability)
    (marketValue outstandingHypothecOrMortgage net : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (net = marketValue - outstandingHypothecOrMortgage)

/-- I-3, s. 448. Defines debt by unpaid status immediately before death. -/
def unpaidDebtDeathClassification (law : Applicability)
    (amountUnpaidImmediatelyBeforeDeath coveredDebt : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (amountUnpaidImmediatelyBeforeDeath ∧ coveredDebt)

/-- I-3, s. 449. Deducts covered death duties and secured debt. -/
def deathDebtOffsets (law : Applicability)
    (initialDebts deathDuties securedDebt remaining : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (remaining = initialDebts - deathDuties - securedDebt)

/-- I-3, s. 450. Identifies settlor-child transfer from trust. -/
def trustSettlorChildRolloverGate (law : Applicability)
    (trust qualifyingChildOfSettlor coveredProperty : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (trust ∧ qualifyingChildOfSettlor ∧ coveredProperty)

/-- I-3, s. 450.2. Identifies special market-value determination for listed provisions. -/
def deathMarketValueAdjustmentGate (law : Applicability)
    (deemedDispositionUnderListedProvision coveredValuationFact : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedDispositionUnderListedProvision ∧ coveredValuationFact)

/-- I-3, s. 450.2.1. Identifies additional market-value adjustment case. -/
def alternativeDeathValuationGate (law : Applicability)
    (deemedDisposedAtRelevantTime coveredValuationFact : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (deemedDisposedAtRelevantTime ∧ coveredValuationFact)

/-- I-3, s. 450.5. Identifies incorporated definition for listed rollover branches. -/
def childTransferDefinitionPurposeGate (law : Applicability)
    (purposeUnderReferencedParagraphOf444Or450 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (purposeUnderReferencedParagraphOf444Or450)

/-- I-3, s. 450.6. Identifies substitution of transferee terms in section 444. -/
def childRolloverAdaptedTransfereeGate (law : Applicability)
    (transferEligibleForAdapted444 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferEligibleForAdapted444)

/-- I-3, s. 450.9. Identifies property classification for listed rollover purposes. -/
def childRolloverPropertyGateway (law : Applicability)
    (propertyMeetsSpecificQualification : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (propertyMeetsSpecificQualification)

/-- I-3, s. 450.10. Identifies role of deeming in death property divisions. -/
def divisionsDeathTreatmentDeemingGate (law : Applicability)
    (purposeInCoveredDivision otherProvisionApplied : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (purposeInCoveredDivision ∧ otherProvisionApplied)

/-- I-3, s. 450.11. Identifies simultaneous disposal of at least two same-class depreciable assets at death. -/
def simultaneousDepreciableDeathDisposition (law : Applicability)
    (dispositionCount : Nat)
    (samePrescribedClass sameTime consequentOnDeath : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (2 ≤ dispositionCount ∧ samePrescribedClass ∧ sameTime ∧ consequentOnDeath)

/-- I-3, s. 451. Identifies scope of special definitions. -/
def deathAndTransferDefinitionsScope (law : Applicability)
    (purposeInListedProvision : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (purposeInListedProvision)

/-- I-3, s. 452. Models ordinary application of referenced income rules subject to section 453. -/
def deathYearIncomeCrossReferences (law : Applicability)
    (yearOfDeath section453Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (yearOfDeath ∧ ¬ section453Applies)

/-- I-3, s. 453. Identifies transfer of payment right to beneficiary. -/
def deferredPaymentRightToBeneficiary (law : Applicability)
    (transferredOrDistributedBecauseOfDeath rightToReceiveAmount beneficiaryQualifies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferredOrDistributedBecauseOfDeath ∧ rightToReceiveAmount ∧ beneficiaryQualifies)

/-- I-3, s. 454. Identifies qualifying capital transfer under rollover provision. -/
def capitalTransferRolloverGateway (law : Applicability)
    (individualNotTrust capitalProperty qualifyingUnder4541 : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (individualNotTrust ∧ capitalProperty ∧ qualifyingUnder4541)

/-- I-3, s. 454.1. Models one statutory qualifying transfer route. -/
def capitalTransferToSpouseGateway (law : Applicability)
    (capitalProperty transferredToSpouse : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (capitalProperty ∧ transferredToSpouse)

/-- I-3, s. 454.2. Identifies qualified trust deed branch of section 454.1. -/
def qualifiedTrustDeedRule (law : Applicability)
    (transferredCapitalPropertyToTrust deedMeetsStatutoryTerms : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (transferredCapitalPropertyToTrust ∧ deedMeetsStatutoryTerms)

/-- I-3, s. 455. Identifies higher capital cost branch requiring historical basis treatment. -/
def depreciableRolloverBasisPreservation (law : Applicability)
    (rolloverUnder454 : Prop)
    (capitalCost deemedAmount : Rat) : Prop :=
  law.verifiedArchivedApplicability ∧ (rolloverUnder454 ∧ deemedAmount < capitalCost)

/-- I-3, s. 455.0.1. Identifies federal determination affecting provincial transfer. -/
def federalElectionTransferBasisGateway (law : Applicability)
    (propertyUnder454 federal220Subsection32Applies : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (propertyUnder454 ∧ federal220Subsection32Applies)

/-- I-3, s. 456.1. Identifies declaratory partition transfer subject to special treatment. -/
def declaratoryPartitionTransferGateway (law : Applicability)
    (propertyBecameIndividuals throughDeclaratoryPartition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (propertyBecameIndividuals ∧ throughDeclaratoryPartition)

end QuebecLaw.TaxationAct.Provisions1791To1940
