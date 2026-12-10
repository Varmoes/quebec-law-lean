namespace QuebecLaw.CitiesAndTowns.Provisions911To945

/-- C-19, s. 474.2: Eight-day public notice and immediate draft availability. -/
def CityBudgetNoticeAndDraftAvailabilitySatisfied (clerkGavePublicNotice draftsAvailableUponNotice : Prop) (daysBeforeSitting : Nat) : Prop :=
  clerkGavePublicNotice ∧ draftsAvailableUponNotice ∧ 8 ≤ daysBeforeSitting

/-- C-19, s. 474.3: Ordinary civic-address distribution route. -/
def CityBudgetAddressDistributionSatisfied (adoptedDocumentOrExplanation distributedWithoutCharge sentToEveryCivicAddress : Prop) : Prop :=
  adoptedDocumentOrExplanation ∧ distributedWithoutCharge ∧ sentToEveryCivicAddress

/-- C-19, s. 474.3.1: Municipality size threshold for executive committee budget revision. -/
def CityExecutiveBudgetRevisionPopulationGate (population : Nat) : Prop :=
  100000 ≤ population

/-- C-19, s. 474.4: Council may adopt a supplementary budget for anticipated deficit. -/
def CitySupplementaryBudgetAuthority (anticipatedDeficit : Prop) : Prop :=
  anticipatedDeficit

/-- C-19, s. 474.5: Supplementary budget follows referenced procedure with adaptations. -/
def CitySupplementaryBudgetProcedureSatisfied (preparedAdoptedAndTransmittedUnderAdaptedSections474And474Point2And474Point3 : Prop) : Prop :=
  preparedAdoptedAndTransmittedUnderAdaptedSections474And474Point2And474Point3

/-- C-19, s. 474.6: Supplementary budget requires accompanying special-tax by-law. -/
def CitySupplementaryBudgetSpecialTaxRequired (adoptingSupplementaryBudget : Prop) : Prop :=
  adoptingSupplementaryBudget

/-- C-19, s. 474.7: Carry deficit into next budget if no supplementary budget or qualifying consolidation. -/
def CityDeficitMustEnterNextBudget (anticipatedDeficit supplementaryBudgetAdopted qualifyingConsolidationProvided : Prop) : Prop :=
  anticipatedDeficit ∧ ¬ supplementaryBudgetAdopted ∧ ¬ qualifyingConsolidationProvided

/-- C-19, s. 474.8: Municipal ownership of at least one-third of relative value triggers board seat. -/
def CityCoownershipDirectorRequired (municipalRelativeValue totalRelativeValue : Nat) : Prop :=
  0 < totalRelativeValue ∧ totalRelativeValue ≤ 3 * municipalRelativeValue

/-- C-19, s. 476: Unappropriated money joins general funds. -/
def CityUnappropriatedMoneyPartOfGeneralFunds (speciallyAppropriated : Prop) : Prop :=
  ¬ speciallyAppropriated

/-- C-19, s. 476.1: Reimbursement available for sector capital expenditure paid from general fund. -/
def CitySectorCapitalGeneralFundReimbursementAvailable (generalFundUsedForCapitalExpense expenseBenefitsSpecificSector : Prop) : Prop :=
  generalFundUsedForCapitalExpense ∧ expenseBenefitsSpecificSector

/-- C-19, s. 476.2: Recovery of funds and statutory interest-equivalent compensation. -/
def CitySectorReimbursementAmountComponentsSatisfied (providesRepaymentOfFunds compensatoryAmountEqualsStatutoryInterestBenchmark : Prop) : Prop :=
  providesRepaymentOfFunds ∧ compensatoryAmountEqualsStatutoryInterestBenchmark

/-- C-19, s. 476.3: Optional exemption mechanism for tax not based on value. -/
def CitySectorTaxOptionalCommutationAvailable (taxNotBasedOnImmovableValue bylawOffersExemption conditionsMet : Prop) : Prop :=
  taxNotBasedOnImmovableValue ∧ bylawOffersExemption ∧ conditionsMet

/-- C-19, s. 476.4: Large-city exception to qualified-voter approval. -/
def CitySectorVoterApprovalException (expenditureLoanBylawWouldBeExempt : Prop) (population : Nat) : Prop :=
  expenditureLoanBylawWouldBeExempt ∧ 100000 ≤ population

/-- C-19, s. 477: Mandatory budget control and monitoring by-law and its funds-availability control. -/
def CityBudgetControlBylawDutySatisfied (adoptedBudgetControlAndMonitoringBylaw guaranteesFundsAvailabilityBeforeDecision : Prop) : Prop :=
  adoptedBudgetControlAndMonitoringBylaw ∧ guaranteesFundsAvailabilityBeforeDecision

/-- C-19, s. 477.1: Inoperability of covered spending authorization without funds. -/
def CityExpenditureAuthorizationIneffectiveWithoutFunds (coveredCouncilOrExecutiveAuthorization fundsAvailableUnderBudgetControlBylaw : Prop) : Prop :=
  coveredCouncilOrExecutiveAuthorization ∧ ¬ fundsAvailableUnderBudgetControlBylaw

/-- C-19, s. 477.2: By-law delegation of spending and related contract authority to municipal personnel. -/
def CitySpendingDelegationAvailable (councilOrExecutiveBylaw delegatedToMunicipalOfficerOrEmployee : Prop) : Prop :=
  councilOrExecutiveBylaw ∧ delegatedToMunicipalOfficerOrEmployee

/-- C-19, s. 478: Municipal revenues received by treasurer or designee. -/
def CityMunicipalRevenueRecipientAuthorized (treasurer recipientDesignatedByTreasurer : Prop) : Prop :=
  treasurer ∨ recipientDesignatedByTreasurer

/-- C-19, s. 478.1: Administrative charge available on dishonoured payment order. -/
def CityDishonouredPaymentChargeMayBeClaimed (municipalityReceivedChequeOrOrder draweeRefusedPayment chargeFixedByBylaw : Prop) : Prop :=
  municipalityReceivedChequeOrOrder ∧ draweeRefusedPayment ∧ chargeFixedByBylaw

/-- C-19, s. 479: Municipal fiscal year runs January through December. -/
def cityMunicipalFiscalYearMonthBounds  : Nat × Nat :=
  ((1, 12) : Nat × Nat)

/-- C-19, s. 480: Council-authorized increment capped at ten percent for stated purpose. -/
def CityPropertyTaxAdditionalAmountCapSatisfied (authorizedByCouncilResolution forLossesCostsAndBadDebts : Prop) (additionalPercent : Nat) : Prop :=
  authorizedByCouncilResolution ∧ forLossesCostsAndBadDebts ∧ additionalPercent ≤ 10

/-- C-19, s. 481: Ordinary interest starts from maturity without special payment demand. -/
def CityTaxInterestOrdinaryAccrualStarts (taxMatured : Prop) : Prop :=
  taxMatured

/-- C-19, s. 482.1: Prior claim over property by reason of which other municipal tax is payable. -/
def CityOtherTaxClaimIsPriorAgainstRelevantProperty (municipalTaxOtherThanPropertyTax payableByReasonOfProperty : Prop) : Prop :=
  municipalTaxOtherThanPropertyTax ∧ payableByReasonOfProperty

/-- C-19, s. 482.2: Registration does not prevent prior claim exercise. -/
def CityHypothecRegistrationPreservesPriorClaimExercise (municipalityRegisteredLegalHypothec : Prop) : Prop :=
  municipalityRegisteredLegalHypothec

/-- C-19, s. 482.3: Declare and register amount within 30 days after notification. -/
def CityPriorClaimDeclarationDeadlineSatisfied (applicationNotified municipalityDeclaredAndEnteredAmount : Prop) (daysAfterNotice : Nat) : Prop :=
  applicationNotified ∧ municipalityDeclaredAndEnteredAmount ∧ daysAfterNotice ≤ 30

/-- C-19, s. 484: Three-year ordinary prescription period. -/
def CityTaxArrearsOrdinaryPrescriptionReached (arrearsOfMunicipalTaxes : Prop) (elapsedYears : Nat) : Prop :=
  arrearsOfMunicipalTaxes ∧ 3 ≤ elapsedYears

/-- C-19, s. 485: Annual value-based immovable tax power subject to municipal taxation statute. -/
def CityAnnualImmovableValueTaxAvailable (taxableImmovableInTerritory basedOnAssessmentRollValue respectsMunicipalTaxationAct : Prop) : Prop :=
  taxableImmovableInTerritory ∧ basedOnAssessmentRollValue ∧ respectsMunicipalTaxationAct

end QuebecLaw.CitiesAndTowns.Provisions911To945
