namespace QuebecLaw.CreeNationGovernment.Schedules

/-- The issuer or guarantor classes expressly listed in paragraph 1. -/
inductive ListedDebtCounterparty where
  | quebec | canada | canadianProvince | unitedStates | unitedStatesState
  | internationalBankForReconstructionAndDevelopment | canadianMunicipality
  | canadianSchoolServiceCentre | canadianSchoolBoard | montrealIslandSchoolTaxCommittee | quebecFabrique
  deriving DecidableEq, Repr

def paragraph1Debt (_ : ListedDebtCounterparty) (bondOrOtherDebt issuedOrGuaranteed : Prop) : Prop :=
  bondOrOtherDebt ∧ issuedOrGuaranteed

def paragraph2PublicServiceDebt
    (bondOrOtherDebt publicAuthorityIssued canadianPublicService entitledToImposeTariff : Prop) : Prop :=
  bondOrOtherDebt ∧ publicAuthorityIssued ∧ canadianPublicService ∧ entitledToImposeTariff

def paragraph3SubsidySecuredDebt
    (bondOrOtherDebt canadianGovernmentUndertaking transferredToTrustee
      subsidiesCoverPrincipalAndInterestAtMaturities : Prop) : Prop :=
  bondOrOtherDebt ∧ canadianGovernmentUndertaking ∧ transferredToTrustee ∧
    subsidiesCoverPrincipalAndInterestAtMaturities

def paragraph4CollateralEligible
    (landOrLeasehold businessPlantOrEquipment qualifyingFinancialAssetsHeldByTrustee : Prop) : Prop :=
  landOrLeasehold ∨ businessPlantOrEquipment ∨ qualifyingFinancialAssetsHeldByTrustee

def paragraph4CorporateSecuredDebt
    (corporateBondOrOtherDebt firstRankingSecurityToGovernmentOrTrustee
      fullySecuredByEligibleCollateral : Prop) : Prop :=
  corporateBondOrOtherDebt ∧ firstRankingSecurityToGovernmentOrTrustee ∧ fullySecuredByEligibleCollateral

def paragraph5TransportEquipmentFinancing
    (qualifyingTrusteeObligationOrCertificate qualifyingBuyerAndTransportUse
      fullySecured trusteeAssignmentOrOwnership trusteeLeaseOrConditionalSale : Prop) : Prop :=
  qualifyingTrusteeObligationOrCertificate ∧ qualifyingBuyerAndTransportUse ∧ fullySecured ∧
    trusteeAssignmentOrOwnership ∧ trusteeLeaseOrConditionalSale

/-- Amounts in a common nonnegative unit. Annual interest excludes current liabilities. -/
def paragraph6EarningsTest (earnings : List Nat) (annualInterest : Nat) : Prop :=
  earnings.length = 5 ∧ 10 * annualInterest ≤ earnings.sum ∧
    4 ≤ (earnings.filter fun year => 3 * annualInterest ≤ 2 * year).length

def paragraph6CorporateDebt
    (corporateBondOrOtherDebt corporateSharesAuthorized
      corporateIssuedOrGuaranteed qualifyingFiveYearPeriod : Prop)
    (earnings : List Nat) (annualInterest : Nat) : Prop :=
  (corporateBondOrOtherDebt ∧ corporateSharesAuthorized) ∨
    (corporateIssuedOrGuaranteed ∧ qualifyingFiveYearPeriod ∧ paragraph6EarningsTest earnings annualInterest)

def paragraph6MayConsolidate (commonShareOwnershipBasisPoints : Nat)
    (minorityInterestsDulyAllowed : Prop) : Prop :=
  5000 < commonShareOwnershipBasisPoints ∧ minorityInterestsDulyAllowed

def paragraph7DepositInstruments
    (canadianTrustCompanyGIC authorizedTrustCompanyShares
      charteredBankOrCooperativeDepositCertificateOrBearerDiscountNote : Prop) : Prop :=
  (canadianTrustCompanyGIC ∧ authorizedTrustCompanyShares) ∨
    charteredBankOrCooperativeDepositCertificateOrBearerDiscountNote

def paragraph8PreferredShares
    (corporatePreferredShares dividendsAtSpecifiedRateForEachOfFivePrecedingYears
      commonSharesAuthorized : Prop) : Prop :=
  corporatePreferredShares ∧
    (dividendsAtSpecifiedRateForEachOfFivePrecedingYears ∨ commonSharesAuthorized)

def paragraph9CommonShares
    (fullyPaidCorporateCommonShares qualifyingFiveYearPeriod dividendPaidEachYear
      availableEarningsMeetFourPercentEachYear : Prop) : Prop :=
  fullyPaidCorporateCommonShares ∧ qualifyingFiveYearPeriod ∧
    (dividendPaidEachYear ∨ availableEarningsMeetFourPercentEachYear)

def percentCap (limit investment totalAssets : Nat) : Prop :=
  100 * investment ≤ limit * totalAssets

def paragraph10LeasedIncomeProperty
    (canadianIncomeProperty qualifyingLesseeOrGuarantor reasonableReturn withinLeaseTerm : Prop)
    (yearsFromInvestment expectedRepayment invested inParcel totalAssets : Nat) : Prop :=
  canadianIncomeProperty ∧ qualifyingLesseeOrGuarantor ∧ reasonableReturn ∧ withinLeaseTerm ∧
    yearsFromInvestment ≤ 30 ∧ 85 * invested ≤ 100 * expectedRepayment ∧ percentCap 2 inParcel totalAssets

def paragraph11EstablishedIncomeProperty
    (canadianIncomeProperty allThreePrecedingYearsSupportReasonableReturnAndRepayment
      withinRemainingEconomicLife : Prop)
    (yearsFromInvestment inParcel totalAssets : Nat) : Prop :=
  canadianIncomeProperty ∧ allThreePrecedingYearsSupportReasonableReturnAndRepayment ∧
    withinRemainingEconomicLife ∧ yearsFromInvestment ≤ 40 ∧ percentCap 2 inParcel totalAssets

def paragraph12HousingLoanDebt
    (securedOnImprovedCanadianLandOrLeasehold approvedOrInsuredUnderQualifyingLaw : Prop) : Prop :=
  securedOnImprovedCanadianLandOrLeasehold ∧ approvedOrInsuredUnderQualifyingLaw

def paragraph13MortgageDebt
    (securedByMortgageOrHypothecOnCanadianLand publicPaymentGuaranteeOrAssurance firstRanking : Prop)
    (debt landValue : Nat) : Prop :=
  securedByMortgageOrHypothecOnCanadianLand ∧
    (publicPaymentGuaranteeOrAssurance ∨ (firstRanking ∧ percentCap 80 debt landValue))

def paragraph14ReorganizationExchange
    (governmentOwnsCorporateSecurities bonaFideReorganizationLiquidationOrAmalgamation
      exchangeRequired replacementDebtOrShares : Prop) : Prop :=
  governmentOwnsCorporateSecurities ∧ bonaFideReorganizationLiquidationOrAmalgamation ∧
    exchangeRequired ∧ replacementDebtOrShares

def paragraph15CommonShareCeiling (commonShareBookValue totalAssets : Nat) : Prop :=
  percentCap 50 commonShareBookValue totalAssets

def paragraph16IncomePropertyCeiling (incomePropertyBookValue totalAssets : Nat) : Prop :=
  percentCap 10 incomePropertyBookValue totalAssets

def paragraph17DefaultedDebtBar
    (boardManagedFunds bondOrOtherDebt principalInDefault interestInDefault : Prop) : Prop :=
  boardManagedFunds ∧ bondOrOtherDebt ∧ (principalInDefault ∨ interestInDefault)

def paragraph18SecurityLandException (landSecuresPaymentDueToGovernment : Prop) : Prop :=
  landSecuresPaymentDueToGovernment

def paragraph19OtherInvestment
    (boardManagedFunds isLandedProperty : Prop)
    (otherInvestment singleUndertakingProperty totalAssets : Nat) : Prop :=
  boardManagedFunds ∧ percentCap 7 otherInvestment totalAssets ∧
    (isLandedProperty → percentCap 1 singleUndertakingProperty totalAssets)

/-- The repeal schedule targets the version of S.Q. 1978, c. 89 in force on June 1, 1979. -/
def repealedChapterVersionDate : Nat := 19790601

/-- The trigger refers to former A-6.1 of the Revised Statutes. -/
def repealTriggered (revisedChapterA6_1InForce : Prop) : Prop :=
  revisedChapterA6_1InForce

end QuebecLaw.CreeNationGovernment.Schedules
