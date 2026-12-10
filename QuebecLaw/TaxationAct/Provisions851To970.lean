import Std

namespace QuebecLaw.TaxationAct.Provisions851To970

/-- I-3, s. 148. Models the share-transfer agent deductible fee route. -/
def corporateShareTransferAgentFee (verifiedApplicableVersion : Prop)
    (corporation owesQualifyingShareTransferAgentFee : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporation ∧ owesQualifyingShareTransferAgentFee)

/-- I-3, s. 149. Models the qualifying two-disposition sequence. -/
def depreciablePropertyOnwardClaimSaleGate (verifiedApplicableVersion : Prop)
    (armLengthDepreciableDisposition qualifyingLandClaimInProceeds laterArmLengthClaimSale : Prop) : Prop :=
  verifiedApplicableVersion ∧ (armLengthDepreciableDisposition ∧ qualifyingLandClaimInProceeds ∧ laterArmLengthClaimSale)

/-- I-3, s. 150. Models the ordinary reserve threshold. -/
def futureDeliveryReserveGate (verifiedApplicableVersion : Prop)
    (includedUnder87A reasonablyAnticipatedGoodsOrServicesAfterYearEnd : Prop) : Prop :=
  verifiedApplicableVersion ∧ (includedUnder87A ∧ reasonablyAnticipatedGoodsOrServicesAfterYearEnd)

/-- I-3, s. 150.1. Models the insurance-based limit for qualified warranty. -/
def extendedWarrantyInsuranceReserveCap (verifiedApplicableVersion : Prop)
    (verifiedWarrantyConditions : Prop) (eligibleInsurancePortion reserve : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedWarrantyConditions ∧ reserve ≤ eligibleInsurancePortion)

/-- I-3, s. 150.2. Models deduction based on the undepreciated qualifying excess. -/
def coveredPremiumUndepreciatedDeduction (verifiedApplicableVersion : Prop)
    (verifiedCoveredBorrowing : Prop) (yearEndUndepreciatedExcess deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedCoveredBorrowing ∧ deduction = yearEndUndepreciatedExcess)

/-- I-3, s. 151. Models the special section 150 replacement ceiling. -/
def foodDrinkTransportReserveMaximum (verifiedApplicableVersion : Prop)
    (eligibleUndeliveredAmountsIncludedInIncome deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deduction ≤ eligibleUndeliveredAmountsIncludedInIncome)

/-- I-3, s. 152. Models named exclusions from section 150. -/
def guaranteeReserveExclusion (verifiedApplicableVersion : Prop)
    (guaranteeIndemnityOrReclamation reserveUnder150 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (guaranteeIndemnityOrReclamation → ¬ reserveUnder150)

/-- I-3, s. 153. Models business sale and unpaid-balance prerequisites. -/
def deferredBusinessSaleReserveGate (verifiedApplicableVersion : Prop)
    (amountIncludedInBusinessIncome propertySoldInBusiness amountPayableAfterYearEnd : Prop) : Prop :=
  verifiedApplicableVersion ∧ (amountIncludedInBusinessIncome ∧ propertySoldInBusiness ∧ amountPayableAfterYearEnd)

/-- I-3, s. 154. Models prescribed allowance for required survey. -/
def vesselSurveyAllowance (verifiedApplicableVersion : Prop)
    (requiredQualifyingSurvey : Prop) (prescribedAllowance deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (requiredQualifyingSurvey ∧ deduction = prescribedAllowance)

/-- I-3, s. 155. Models the representation expense route. -/
def paidBusinessRepresentationExpense (verifiedApplicableVersion : Prop)
    (paid qualifyingBusinessRepresentation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paid ∧ qualifyingBusinessRepresentation)

/-- I-3, s. 156. Models one-tenth deduction before rounding. -/
def representationDeductionTenYearElection (verifiedApplicableVersion : Prop)
    (validElection : Prop) (eligibleAmount annualDeduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (validElection ∧ 10 * annualDeduction = eligibleAmount)

/-- I-3, s. 156.1. Models taxpayer category and source. -/
def taxpayerTrainingDeductionScope (verifiedApplicableVersion : Prop)
    (notTrust businessIncome verifiedApplicableCategory : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notTrust ∧ businessIncome ∧ verifiedApplicableCategory)

/-- I-3, s. 156.1.1. Models partnership and fiscal period scope. -/
def partnershipTrainingDeductionScope (verifiedApplicableVersion : Prop)
    (partnership businessIncome qualifyingFiscalPeriod : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnership ∧ businessIncome ∧ qualifyingFiscalPeriod)

/-- I-3, s. 156.2. Models 20% of the independently verified statutory base, before rounding. -/
def individualTrainingTwentyPercent (verifiedApplicableVersion : Prop)
    (verifiedBase allowance : Nat) : Prop :=
  verifiedApplicableVersion ∧ (5 * allowance = verifiedBase)

/-- I-3, s. 156.3. Models the corporate 20% computation before rounding. -/
def corporateTrainingTwentyPercent (verifiedApplicableVersion : Prop)
    (verifiedBase allowance : Nat) : Prop :=
  verifiedApplicableVersion ∧ (5 * allowance = verifiedBase)

/-- I-3, s. 156.3.1. Models the partnership fiscal-period 20% computation before rounding. -/
def partnershipTrainingTwentyPercent (verifiedApplicableVersion : Prop)
    (verifiedBase allowance : Nat) : Prop :=
  verifiedApplicableVersion ∧ (5 * allowance = verifiedBase)

/-- I-3, s. 156.4. Models statutory reference for geographic income. -/
def trainingIncomeAllocation (verifiedApplicableVersion : Prop)
    (coveredTrainingDeduction usesPrescribedGeographicIncomeComputation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredTrainingDeduction → usesPrescribedGeographicIncomeComputation)

/-- I-3, s. 156.5. Models taxpayer and category gates. -/
def taxpayerEmploymentDeductionScope (verifiedApplicableVersion : Prop)
    (taxpayerOtherThanTrust verifiedIndividualOrCorporateRules : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerOtherThanTrust ∧ verifiedIndividualOrCorporateRules)

/-- I-3, s. 156.5.1. Models basic period and statutory condition check. -/
def partnershipEmploymentDeductionScope (verifiedApplicableVersion : Prop)
    (verifiedPartnershipFiscalPeriod conditionsUnderSecondParagraphSatisfied : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedPartnershipFiscalPeriod ∧ conditionsUnderSecondParagraphSatisfied)

/-- I-3, s. 156.6. Models 25% of the independently verified aggregate, before rounding. -/
def employmentDeductionTwentyFivePercent (verifiedApplicableVersion : Prop)
    (verifiedAggregate allowance : Nat) : Prop :=
  verifiedApplicableVersion ∧ (4 * allowance = verifiedAggregate)

/-- I-3, s. 156.7. Models use of prescribed geographic allocation. -/
def employmentDeductionGeographicIncome (verifiedApplicableVersion : Prop)
    (coveredDeduction usesPrescribedIncomeAllocation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredDeduction → usesPrescribedIncomeAllocation)

/-- I-3, s. 156.7.1. Models the 85% calculation before rounding. -/
def specifiedBusinessAmountEightyFivePercent (verifiedApplicableVersion : Prop)
    (notTrust : Prop) (verifiedAggregate deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (notTrust ∧ 100 * deduction = 85 * verifiedAggregate)

/-- I-3, s. 156.7.2. Models strict contract dates with qualifying shipyard operation. -/
def eligibleShipyardWorkContractWindow (verifiedApplicableVersion : Prop)
    (corporationWorksAtQualifiedShipyardItOperates : Prop) (contractDate : Nat) : Prop :=
  verifiedApplicableVersion ∧ (corporationWorksAtQualifiedShipyardItOperates ∧ 20140604 < contractDate ∧ contractDate < 20240101)

/-- I-3, s. 156.7.3. Models the statutory 50% deduction before rounding. -/
def shipyardDeductionHalf (verifiedApplicableVersion : Prop)
    (verifiedAggregate deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (2 * deduction = verifiedAggregate)

/-- I-3, s. 156.7.4. Models A × B/C before rounding. -/
def additionalDepreciationProportionalFormula (verifiedApplicableVersion : Prop)
    (amountA amountB amountC deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (0 < amountC ∧ deduction * amountC = amountA * amountB)

/-- I-3, s. 156.7.5. Models entry into the modified deduction calculation. -/
def additionalDepreciationDeductionSpecialScope (verifiedApplicableVersion : Prop)
    (qualifyingAcquisitionDate propertyWithinSection156point7point4 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingAcquisitionDate ∧ propertyWithinSection156point7point4)

/-- I-3, s. 156.7.6. Models deduction as 30% of verified amounts, before rounding. -/
def additionalBusinessDepreciationThirtyPercent (verifiedApplicableVersion : Prop)
    (verifiedAggregate deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (100 * deduction = 30 * verifiedAggregate)

/-- I-3, s. 156.8. Models expense and ordinary deductibility gateways. -/
def businessTransitDeductionScope (verifiedApplicableVersion : Prop)
    (otherwiseDeductible qualifyingTransitExpense : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherwiseDeductible ∧ qualifyingTransitExpense)

/-- I-3, s. 156.9. Models the paratransit pass branch. -/
def eligibleParatransitPass (verifiedApplicableVersion : Prop)
    (allowsParatransit serviceProvidedByAuthorizedQuebecPublicEntity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (allowsParatransit ∧ serviceProvidedByAuthorizedQuebecPublicEntity)

/-- I-3, s. 156.10. Models entry conditions for the additional transit deduction. -/
def additionalBusinessDeductionScope (verifiedApplicableVersion : Prop)
    (expenseOtherwiseDeductible qualifyingTransitArrangement : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expenseOtherwiseDeductible ∧ qualifyingTransitArrangement)

/-- I-3, s. 156.11. Models named entity classes receiving the definition. -/
def corporateDeductionRateClassScope (verifiedApplicableVersion : Prop)
    (qualifiedCorporation manufacturingCorporation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedCorporation ∨ manufacturingCorporation)

/-- I-3, s. 156.12. Models scope of the alternate manufacturing cost determination. -/
def manufacturingCorporationAllocationScope (verifiedApplicableVersion : Prop)
    (manufacturingCorporation determiningManufacturingCostPart : Prop) : Prop :=
  verifiedApplicableVersion ∧ (manufacturingCorporation ∧ determiningManufacturingCostPart)

/-- I-3, s. 156.13. Models the entity and time entry gates. -/
def additionalRateSpecialRuleScope (verifiedApplicableVersion : Prop)
    (manufacturingCorporation qualifyingRateYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (manufacturingCorporation ∧ qualifyingRateYear)

/-- I-3, s. 156.14. Models the class and source gateway. -/
def manufacturingCorporationDeductionScope (verifiedApplicableVersion : Prop)
    (manufacturingCorporation subjectToSection156point15 relevantBusinessIncome : Prop) : Prop :=
  verifiedApplicableVersion ∧ (manufacturingCorporation ∧ subjectToSection156point15 ∧ relevantBusinessIncome)

/-- I-3, s. 156.14.1. Models conditions triggering regional allocation among associates. -/
def regionalLimitAssociatedCorporationScope (verifiedApplicableVersion : Prop)
    (manufacturingCorporation subjectToRegionalLimit associatedInYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (manufacturingCorporation ∧ subjectToRegionalLimit ∧ associatedInYear)

/-- I-3, s. 156.14.2. Models mutual exclusion with the manufacturing deduction. -/
def qualifiedCorporationAlternativeDeductionGate (verifiedApplicableVersion : Prop)
    (qualifiedCorporation noSection156point14Deduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiedCorporation ∧ noSection156point14Deduction)

/-- I-3, s. 156.15. Models deduction reduced by the verified statutory amount. -/
def corporateDeductionReductionFormula (verifiedApplicableVersion : Prop)
    (verifiedReduction : Nat) (grossDeduction allowance : Nat) : Prop :=
  verifiedApplicableVersion ∧ (allowance = grossDeduction - verifiedReduction)

/-- I-3, s. 157. Models the ordinary maximum number under paragraph (c). -/
def businessConventionCountLimit (verifiedApplicableVersion : Prop)
    (conventions : Nat) : Prop :=
  verifiedApplicableVersion ∧ (conventions ≤ 2)

/-- I-3, s. 157.2.0.1. Models the greater-of cap for verified short-year inputs, before rounding. -/
def shortTaxYearDeductionCap (verifiedApplicableVersion : Prop)
    (daysInYear annualMaximum unrecoveredEligibleOutlays deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (daysInYear < 357 ∧ 365 * deduction ≤ max (daysInYear * annualMaximum) (365 * unrecoveredEligibleOutlays))

/-- I-3, s. 157.2.1. Models the property cost exclusion in the specified calculation. -/
def excludePropertyCostFromSpecificOutlay (verifiedApplicableVersion : Prop)
    (representsPropertyCost qualifyingOutlayUnder157Oii : Prop) : Prop :=
  verifiedApplicableVersion ∧ (representsPropertyCost → ¬ qualifyingOutlayUnder157Oii)

/-- I-3, s. 157.2.2. Models the statutory A−B formula with verified inputs. -/
def derivativeForwardDeductionFormula (verifiedApplicableVersion : Prop)
    (verifiedA verifiedB deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (deduction = verifiedA - verifiedB)

/-- I-3, s. 157.3. Models prior interest inclusion and annuity receipt as prerequisites. -/
def annuityDeductionPriorInclusionGate (verifiedApplicableVersion : Prop)
    (receivedUnderAnnuity priorSection92Inclusion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receivedUnderAnnuity ∧ priorSection92Inclusion)

/-- I-3, s. 157.4. Models the certified film and first-purchaser requirement. -/
def firstPurchaserCertifiedFilmDeductionGate (verifiedApplicableVersion : Prop)
    (firstPurchaser certifiedQuebecFilm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (firstPurchaser ∧ certifiedQuebecFilm)

/-- I-3, s. 157.4.1. Models the partnership membership and acquisition gates. -/
def partnershipFilmDeductionScope (verifiedApplicableVersion : Prop)
    (memberAtFiscalPeriodEnd partnershipFirstBuyerOfCertifiedFilm : Prop) : Prop :=
  verifiedApplicableVersion ∧ (memberAtFiscalPeriodEnd ∧ partnershipFirstBuyerOfCertifiedFilm)

/-- I-3, s. 157.4.2. Models the post-1986 prohibition with independently verified exceptions. -/
def historicFilmDeductionBar (verifiedApplicableVersion : Prop)
    (acquiredAfter1986 verifiedException deductionAllowed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (acquiredAfter1986 ∧ ¬ verifiedException → ¬ deductionAllowed)

/-- I-3, s. 157.4.3. Models the individual cutoff for sections 157.4–157.4.2. -/
def individualFilmDeductionHistoricalCutoff (verifiedApplicableVersion : Prop)
    (individual : Prop) (taxYear : Nat) (deductionAllowed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (individual ∧ 1988 ≤ taxYear → ¬ deductionAllowed)

/-- I-3, s. 157.5. Models an entry condition for the policy-interest disposition rule. -/
def insuranceInterestDispositionDeductionGate (verifiedApplicableVersion : Prop)
    (coveredLifePolicyOrAnnuityDisposition qualifyingNonDeathRoute : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredLifePolicyOrAnnuityDisposition ∧ qualifyingNonDeathRoute)

/-- I-3, s. 157.6. Models the fair-market-value consideration threshold. -/
def debtRightDispositionAtFairValue (verifiedApplicableVersion : Prop)
    (disposedOfDebtRight : Prop) (consideration fairValue : Nat) : Prop :=
  verifiedApplicableVersion ∧ (disposedOfDebtRight ∧ consideration = fairValue)

/-- I-3, s. 157.6.1. Models coverage of previously included insurer amounts. -/
def insurerIncomeInclusionDeductionScope (verifiedApplicableVersion : Prop)
    (insurer priorOrRelevantSection87E1Inclusion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (insurer ∧ priorOrRelevantSection87E1Inclusion)

/-- I-3, s. 157.10. Models the covered income and undertaking gates. -/
def undertakingPaymentDeductionScope (verifiedApplicableVersion : Prop)
    (includedUnderSection87A qualifyingUndertaking : Prop) : Prop :=
  verifiedApplicableVersion ∧ (includedUnderSection87A ∧ qualifyingUndertaking)

/-- I-3, s. 157.13. Models date and availability gates. -/
def buildingPreAvailabilityDeductionScope (verifiedApplicableVersion : Prop)
    (buildingAcquiredAfter1989 taxYearEndsBeforeAvailableForUse : Prop) : Prop :=
  verifiedApplicableVersion ∧ (buildingAcquiredAfter1989 ∧ taxYearEndsBeforeAvailableForUse)

/-- I-3, s. 157.14. Models the specifically denied expense gateway. -/
def buildingOutlayDeniedUnder135point4Scope (verifiedApplicableVersion : Prop)
    (buildingOrPart deductionOtherwiseDeniedBySection135point4 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (buildingOrPart ∧ deductionOtherwiseDeniedBySection135point4)

/-- I-3, s. 157.15. Models linkage to verified reasonably attributable portion. -/
def reasonableAttributionBusinessDeduction (verifiedApplicableVersion : Prop)
    (coveredBusinessExpense : Prop) (total attributablePortion deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredBusinessExpense ∧ attributablePortion ≤ total ∧ deduction = attributablePortion)

/-- I-3, s. 157.16. Models the additional half deduction before rounding. -/
def socialInvestmentCorporateHalfDeduction (verifiedApplicableVersion : Prop)
    (corporation qualifyingContribution : Prop) (contribution extraDeduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (corporation ∧ qualifyingContribution ∧ 2 * extraDeduction = contribution)

/-- I-3, s. 157.17. Models half of verified corporation share before rounding. -/
def socialInvestmentPartnershipHalfDeduction (verifiedApplicableVersion : Prop)
    (memberAtFiscalPeriodEnd : Prop) (verifiedShare extraDeduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (memberAtFiscalPeriodEnd ∧ 2 * extraDeduction = verifiedShare)

/-- I-3, s. 157.17.1. Models qualifying structure for considering section 157.17 look-through. -/
def interposedPartnershipScope (verifiedApplicableVersion : Prop)
    (corporation oneOrMoreInterposedPartnerships : Prop) : Prop :=
  verifiedApplicableVersion ∧ (corporation ∧ oneOrMoreInterposedPartnerships)

/-- I-3, s. 157.17.2. Models exclusion on verified ministerial finding. -/
def interpositionAntiAvoidanceExclusion (verifiedApplicableVersion : Prop)
    (ministerMakesStatutoryFinding section157point17point1Applies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ministerMakesStatutoryFinding → ¬ section157point17point1Applies)

/-- I-3, s. 158. Models the requirement that any claimed deduction be specifically authorized. -/
def employerTrusteePaymentDeductionRestriction (verifiedApplicableVersion : Prop)
    (employerPaysTrustee underSupplementaryUnemploymentBenefitPlan specificallyAllowed claimsDeduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (employerPaysTrustee ∧ underSupplementaryUnemploymentBenefitPlan ∧ claimsDeduction → specificallyAllowed)

/-- I-3, s. 158.1. Models the first expenditure category. -/
def productionRightExpenditureCategory (verifiedApplicableVersion : Prop)
    (incurredToAcquireRightToReceiveProduction : Prop) : Prop :=
  verifiedApplicableVersion ∧ (incurredToAcquireRightToReceiveProduction)

/-- I-3, s. 158.2. Models the general restriction with statutory exception. -/
def matchableExpenditureNoOrdinaryDeduction (verifiedApplicableVersion : Prop)
    (matchableExpenditure section158point3Allows deductionTaken : Prop) : Prop :=
  verifiedApplicableVersion ∧ (matchableExpenditure ∧ ¬ section158point3Allows → ¬ deductionTaken)

/-- I-3, s. 158.3. Models eligibility inquiry for the special deduction. -/
def otherwiseDeductibleMatchableExpenditureGate (verifiedApplicableVersion : Prop)
    (matchable otherwiseDeductible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (matchable ∧ otherwiseDeductible)

/-- I-3, s. 158.4. Models the least-of structure where all verified limits apply. -/
def leastOfMatchableExpenditureLimits (verifiedApplicableVersion : Prop)
    (firstLimit secondLimit thirdLimit verifiedAmount : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedAmount = min firstLimit (min secondLimit thirdLimit))

/-- I-3, s. 158.5. Models one scope trigger for deemed timing. -/
def preacquisitionMatchableExpenditureScope (verifiedApplicableVersion : Prop)
    (expenditurePrecedesAcquisitionOfRelatedRight : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expenditurePrecedesAcquisitionOfRelatedRight)

/-- I-3, s. 158.6. Models inclusion for qualifying dispositions. -/
def productionRightDispositionProceedsIncluded (verifiedApplicableVersion : Prop)
    (disposesAllOrPartOfCoveredRight proceedsIncluded : Prop) : Prop :=
  verifiedApplicableVersion ∧ (disposesAllOrPartOfCoveredRight → proceedsIncluded)

/-- I-3, s. 158.7. Models entry to ordinary limit subject to sections 158.8 and 158.9. -/
def ordinaryMatchableExpenditureCapScope (verifiedApplicableVersion : Prop)
    (deductionUnder158point3 noDispositionOrExpiryOverride : Prop) : Prop :=
  verifiedApplicableVersion ∧ (deductionUnder158point3 ∧ noDispositionOrExpiryOverride)

/-- I-3, s. 158.8. Models principal gateways to section 158.9. -/
def specialProductionRightDispositionGate (verifiedApplicableVersion : Prop)
    (relatedDeductibleMatchableExpenditure coveredDispositionOrExpiry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (relatedDeductibleMatchableExpenditure ∧ coveredDispositionOrExpiry)

/-- I-3, s. 158.9. Models scope of the post-disposition or expiry rule. -/
def specialDispositionDeductionScope (verifiedApplicableVersion : Prop)
    (section158point8Applies applicableYearOfDispositionOrExpiry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section158point8Applies ∧ applicableYearOfDispositionOrExpiry)

/-- I-3, s. 158.10. Models threshold for section 158.9(b) treatment. -/
def partnershipCessationAfterDispositionScope (verifiedApplicableVersion : Prop)
    (ceasesAfterVerifiedDispositionOrExpiry : Prop) : Prop :=
  verifiedApplicableVersion ∧ (ceasesAfterVerifiedDispositionOrExpiry)

/-- I-3, s. 158.11. Models the derivative right classification gateway. -/
def rightToAcquireProductionRightScope (verifiedApplicableVersion : Prop)
    (optionToAcquireProductionRight statutoryException : Prop) : Prop :=
  verifiedApplicableVersion ∧ (optionToAcquireProductionRight ∧ ¬ statutoryException)

/-- I-3, s. 158.12. Models the interaction gateway for the specified resource regime. -/
def resourceExpenditureMatchableInteraction (verifiedApplicableVersion : Prop)
    (otherwiseMatchableAmount verifiedResourceExpenditurePortion : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherwiseMatchableAmount ∧ verifiedResourceExpenditurePortion)

/-- I-3, s. 158.13. Models deeming as a debt obligation under section 92.5. -/
def reasonablyCertainProductionReturnDeemedDebt (verifiedApplicableVersion : Prop)
    (coveredProductionRight returnReasonablyCertainOnAcquisition deemedNoStatedInterestDebtForAccrual : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredProductionRight ∧ returnReasonablyCertainOnAcquisition → deemedNoStatedInterestDebtForAccrual)

/-- I-3, s. 158.14. Models the effect of the exception. -/
def matchableExpenditureExceptionScope (verifiedApplicableVersion : Prop)
    (satisfiesVerifiedSection158point14Conditions sections158point2Through158point12Apply : Prop) : Prop :=
  verifiedApplicableVersion ∧ (satisfiesVerifiedSection158point14Conditions → ¬ sections158point2Through158point12Apply)

/-- I-3, s. 158.15. Models the specific cap disapplication. -/
def excludeFirstMatchableExpenseCap (verifiedApplicableVersion : Prop)
    (qualifyingException section158point4FirstLimitApplies : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingException → ¬ section158point4FirstLimitApplies)

/-- I-3, s. 158.15.1. Models reference to federal excluded-entity definition. -/
def federalExcludedEntityDefinition (verifiedApplicableVersion : Prop)
    (federalSection18point2ExcludedEntity classifiedExcludedEntity : Prop) : Prop :=
  verifiedApplicableVersion ∧ (federalSection18point2ExcludedEntity → classifiedExcludedEntity)

/-- I-3, s. 158.15.2. Models applicability of deduction restriction to verified classes. -/
def financeDeductionRestrictionGate (verifiedApplicableVersion : Prop)
    (notExcludedEntity verifiedAmountCovered otherwiseDeductibleOrReducesSection28 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (notExcludedEntity ∧ verifiedAmountCovered ∧ otherwiseDeductibleOrReducesSection28)

/-- I-3, s. 158.15.3. Models threshold for amounts addressed by the special rule. -/
def specifiedFinanceAmountsDeferredScope (verifiedApplicableVersion : Prop)
    (coveredSection158point15point2COrDAmount otherwiseDeductible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredSection158point15point2COrDAmount ∧ otherwiseDeductible)

/-- I-3, s. 158.15.4. Models the Minister’s assessment duty for a covered case. -/
def financeRelatedAssessmentObligation (verifiedApplicableVersion : Prop)
    (specifiedFederalEffect verifiedAssessmentRequired : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specifiedFederalEffect → verifiedAssessmentRequired)

/-- I-3, s. 158.15.5. Models return attachment obligation. -/
def financeRuleReturnAttachment (verifiedApplicableVersion : Prop)
    (section158point15point2Applies requiredAttachmentEnclosed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (section158point15point2Applies → requiredAttachmentEnclosed)

/-- I-3, s. 158.16. Models incorporated definition for entity. -/
def stapledSecurityEntityDefinition (verifiedApplicableVersion : Prop)
    (classifiedUnder1129point70EntityDefinition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (classifiedUnder1129point70EntityDefinition)

/-- I-3, s. 158.17. Models receipt and security gateway. -/
def stapledSecurityReceiptScope (verifiedApplicableVersion : Prop)
    (receiptRepresentsAllOrPartOfEntitySecurity meetsStatutoryReceiptCriteria : Prop) : Prop :=
  verifiedApplicableVersion ∧ (receiptRepresentsAllOrPartOfEntitySecurity ∧ meetsStatutoryReceiptCriteria)

/-- I-3, s. 158.18. Models the consequence for verified amounts. -/
def stapledSecurityDeductionBar (verifiedApplicableVersion : Prop)
    (coveredProhibitedStapledSecurityAmount deducted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredProhibitedStapledSecurityAmount → ¬ deducted)

/-- I-3, s. 158.19. Models the cap based on the qualifying federal deduction. -/
def hybridMismatchRestrictedDeductionCap (verifiedApplicableVersion : Prop)
    (coveredPayment : Prop) (federalDeductibleAmount quebecDeduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (coveredPayment → quebecDeduction ≤ federalDeductibleAmount)

/-- I-3, s. 158.20. Models extent limitation on denying tax benefits. -/
def hybridMismatchTaxBenefitDenial (verifiedApplicableVersion : Prop)
    (verifiedStatutoryAvoidanceConditions denialOnlyToNecessaryExtent : Prop) : Prop :=
  verifiedApplicableVersion ∧ (verifiedStatutoryAvoidanceConditions → denialOnlyToNecessaryExtent)

/-- I-3, s. 158.21. Models filing obligation in a qualifying case. -/
def hybridMismatchReturnAttachment (verifiedApplicableVersion : Prop)
    (coveredTaxYear prescribedInformationEnclosed : Prop) : Prop :=
  verifiedApplicableVersion ∧ (coveredTaxYear → prescribedInformationEnclosed)

/-- I-3, s. 159. Models one extended Canadian-citizen category. -/
def newspaperCitizenshipDefinitionExtension (verifiedApplicableVersion : Prop)
    (qualifyingPensionCorporationOrTrust countedAsCanadianCitizen : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingPensionCorporationOrTrust → countedAsCanadianCitizen)

/-- I-3, s. 159.1. Models the rights-holder gateway. -/
def newspaperRightsAgentScope (verifiedApplicableVersion : Prop)
    (holderInDefinedNewspaperClasses holdsProductionOrPublicationRightForAnother : Prop) : Prop :=
  verifiedApplicableVersion ∧ (holderInDefinedNewspaperClasses ∧ holdsProductionOrPublicationRightForAnother)

/-- I-3, s. 159.2. Models continuation through end of the twelfth following month. -/
def canadianNewspaperStatusGracePeriod (verifiedApplicableVersion : Prop)
    (monthsAfterOtherwiseCeasing : Nat) : Prop :=
  verifiedApplicableVersion ∧ (monthsAfterOtherwiseCeasing ≤ 12)

/-- I-3, s. 159.3. Models the gateway for considering beneficial interests. -/
def newspaperForeignBeneficialInterestRuleScope (verifiedApplicableVersion : Prop)
    (nonqualifyingEntity directOrIndirectInterest : Prop) : Prop :=
  verifiedApplicableVersion ∧ (nonqualifyingEntity ∧ directOrIndirectInterest)

/-- I-3, s. 159.4. Models the bar within verified advertising scope. -/
def newspaperAdvertisingDeductionBar (verifiedApplicableVersion : Prop)
    (otherwiseDeductible expenditureForCoveredNewspaperAd exceptionApplies deductionPermitted : Prop) : Prop :=
  verifiedApplicableVersion ∧ (otherwiseDeductible ∧ expenditureForCoveredNewspaperAd ∧ ¬ exceptionApplies → ¬ deductionPermitted)

/-- I-3, s. 159.5. Models the edition and place gateways. -/
def specialForeignPrintedIssueExceptionScope (verifiedApplicableVersion : Prop)
    (specialIssue editedAndPrintedPublishedOutsideCanada : Prop) : Prop :=
  verifiedApplicableVersion ∧ (specialIssue ∧ editedAndPrintedPublishedOutsideCanada)

/-- I-3, s. 159.6. Models one explicit federal definition reference. -/
def federalCanadianMarketAdvertisingDefinition (verifiedApplicableVersion : Prop)
    (qualifiesUnderFederal19point01Definition : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifiesUnderFederal19point01Definition)

/-- I-3, s. 159.7. Models the strict 80% editorial test and half deduction before rounding. -/
def periodicalHalfAdvertisingDeduction (verifiedApplicableVersion : Prop)
    (otherwiseDeductible canadianMarket : Prop) (originalEditorialSpace nonAdvertisingSpace outlay deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (otherwiseDeductible ∧ canadianMarket ∧ 100 * originalEditorialSpace < 80 * nonAdvertisingSpace ∧ 2 * deduction = outlay)

/-- I-3, s. 159.8. Models the foreign undertaking definition. -/
def foreignBroadcastingUndertakingDefinition (verifiedApplicableVersion : Prop)
    (broadcastingOrNetworkOperation outsideCanadaOrOnNonCanadianRegisteredShipOrAircraft : Prop) : Prop :=
  verifiedApplicableVersion ∧ (broadcastingOrNetworkOperation ∧ outsideCanadaOrOnNonCanadianRegisteredShipOrAircraft)

/-- I-3, s. 159.9. Models the prohibition for qualifying advertising. -/
def foreignBroadcastingAdvertisingBar (verifiedApplicableVersion : Prop)
    (primarilyCanadianMarket broadcastByCoveredForeignUndertaking deductible : Prop) : Prop :=
  verifiedApplicableVersion ∧ (primarilyCanadianMarket ∧ broadcastByCoveredForeignUndertaking → ¬ deductible)

/-- I-3, s. 160. Models the lesser-of limit for an otherwise eligible interest amount. -/
def interestDeductionOrdinaryCeiling (verifiedApplicableVersion : Prop)
    (reasonableAmount paidOrPayableUnderAccountingBasis maxDeductible : Nat) : Prop :=
  verifiedApplicableVersion ∧ (maxDeductible = min reasonableAmount paidOrPayableUnderAccountingBasis)

/-- I-3, s. 161. Models one restriction for interest deductions. -/
def interestOnExemptPropertyNotDeductible (verifiedApplicableVersion : Prop)
    (borrowedToAcquireExemptIncomeProperty deductionUnder160AOrB : Prop) : Prop :=
  verifiedApplicableVersion ∧ (borrowedToAcquireExemptIncomeProperty → ¬ deductionUnder160AOrB)

/-- I-3, s. 162. Models deemed larger borrowing for section 160. -/
def deemLargerPromisedPrincipal (verifiedApplicableVersion : Prop)
    (qualifyingLoanWithInterestOnLargerPromise : Prop) (largerPromisedAmount deemedBorrowed : Nat) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingLoanWithInterestOnLargerPromise → deemedBorrowed = largerPromisedAmount)

/-- I-3, s. 163. Models the qualifying compound-interest payment rule. -/
def interestOnEligibleInterestPaymentScope (verifiedApplicableVersion : Prop)
    (paidInYear underLegalObligation originalInterestOtherwiseDeductibleUnder160 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (paidInYear ∧ underLegalObligation ∧ originalInterestOtherwiseDeductibleUnder160)

/-- I-3, s. 163.0.1. Models disapplication to verified amounts. -/
def specifiedPaymentNotInterest (verifiedApplicableVersion : Prop)
    (listedStatutoryPaymentConditions classifiedInterestFor160Or163 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (listedStatutoryPaymentConditions → ¬ classifiedInterestFor160Or163)

/-- I-3, s. 163.1. Models scope of amounts included as legally required interest. -/
def expandedInterestPaidScope (verifiedApplicableVersion : Prop)
    (taxpayerPaidAmountInYear verifiedQualifyingPaymentUnderSection : Prop) : Prop :=
  verifiedApplicableVersion ∧ (taxpayerPaidAmountInYear ∧ verifiedQualifyingPaymentUnderSection)

/-- I-3, s. 164. Models scope gateway for land-related interest and tax restrictions. -/
def landExpenseDeductionLimitationScope (verifiedApplicableVersion : Prop)
    (qualifyingLandRelatedExpense relevantTaxationYear : Prop) : Prop :=
  verifiedApplicableVersion ∧ (qualifyingLandRelatedExpense ∧ relevantTaxationYear)

/-- I-3, s. 165. Models the building exclusion subject to parking qualification. -/
def buildingGenerallyExcludedFromLandForLimit (verifiedApplicableVersion : Prop)
    (buildingOrStructure excludedParkingUse treatedAsLandFor164 : Prop) : Prop :=
  verifiedApplicableVersion ∧ (buildingOrStructure ∧ ¬ excludedParkingUse → ¬ treatedAsLandFor164)

/-- I-3, s. 165.1. Models legacy cutoff and interest obligation gateway. -/
def legacyPartnershipBorrowingInterestScope (verifiedApplicableVersion : Prop)
    (partnershipMember borrowedBefore1977April1 legalInterestObligation : Prop) : Prop :=
  verifiedApplicableVersion ∧ (partnershipMember ∧ borrowedBefore1977April1 ∧ legalInterestObligation)

/-- I-3, s. 165.2. Models base level for an unassociated corporation. -/
def unassociatedCorporateBaseDeduction (verifiedApplicableVersion : Prop)
    (unassociatedInYear : Prop) (interestOnOneMillionAtPrescribedRate deduction : Nat) : Prop :=
  verifiedApplicableVersion ∧ (unassociatedInYear ∧ deduction = interestOnOneMillionAtPrescribedRate)

/-- I-3, s. 165.3. Models the territorial allocation gateway. -/
def quebecOnlyAssociatedCorporationsAllocationGateway (verifiedApplicableVersion : Prop)
    (associatedInTaxYear noneHaveEstablishmentInAnotherProvince : Prop) : Prop :=
  verifiedApplicableVersion ∧ (associatedInTaxYear ∧ noneHaveEstablishmentInAnotherProvince)

/-- I-3, s. 165.4. Models the ordinary failure-to-file trigger after written notice. -/
def ministerAllocatesAfterUnfiledAgreement (verifiedApplicableVersion : Prop)
    (requiredAgreementAbsent : Prop) (daysAfterWrittenNotice : Nat) : Prop :=
  verifiedApplicableVersion ∧ (requiredAgreementAbsent ∧ 30 < daysAfterWrittenNotice)

/-- I-3, s. 165.4.1. Models entry gateway for associated-group cross-province rule. -/
def interprovincialAssociatedCorporationScope (verifiedApplicableVersion : Prop)
    (associatedInYear oneHasEstablishmentInAnotherProvince : Prop) : Prop :=
  verifiedApplicableVersion ∧ (associatedInYear ∧ oneHasEstablishmentInAnotherProvince)

/-- I-3, s. 165.5. Models the first-year calculation carried to subsequent qualifying years within a calendar year. -/
def multipleYearEndAssociatedDeductionContinuity (verifiedApplicableVersion : Prop)
    (verifiedSameCalendarYearAssociationCase : Prop) (firstUnproratedBase currentUnproratedBase : Nat) : Prop :=
  verifiedApplicableVersion ∧ (verifiedSameCalendarYearAssociationCase → currentUnproratedBase = firstUnproratedBase)

end QuebecLaw.TaxationAct.Provisions851To970
