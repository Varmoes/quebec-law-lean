namespace QuebecLaw.MunicipalIndustrialImmovables.Provisions001To032

/-- I-0.1, s. 1. -/
def annualSpendingBylawNeedsVoterApproval
    (isQuebecCity previouslyApprovedAmountIncreased : Bool) (amount budgetExpenditures : Nat) : Prop :=
  isQuebecCity = false ∧
    (budgetExpenditures < 100 * amount ∨ previouslyApprovedAmountIncreased = true)

/-- I-0.1, s. 2. -/
def nonLoanSpendingDeemedAtFirstUse (marketValueAtFirstUse : Nat) : Nat :=
  marketValueAtFirstUse

/-- I-0.1, s. 4. -/
def workingFundLoanRepaymentTermAllowed (years : Nat) : Prop :=
  years ≤ 10

/-- I-0.1, s. 6. -/
def ordinaryAlienationPriceFloor (costAndExpenses : Nat) (assessmentRollValue : Option Nat) : Nat :=
  match assessmentRollValue with
  | some value => min costAndExpenses value
  | none => costAndExpenses

/-- I-0.1, s. 6.1. -/
def constructionOrConversionSubsidyMayBeGranted (nonProfitBody ministerAuthorized : Prop) : Prop :=
  nonProfitBody ∧ ministerAuthorized

/-- I-0.1, s. 7. -/
def leasePurposeAndProvenance
    (acquiredBuiltOrConvertedUnderAct industrialParaIndustrialOrResearchUse : Prop) : Prop :=
  acquiredBuiltOrConvertedUnderAct ∧ industrialParaIndustrialOrResearchUse

/-- I-0.1, s. 10. -/
def netProceedsToGeneralFund (netReceipts statutoryCommitments : Nat) : Nat :=
  netReceipts - statutoryCommitments

/-- I-0.1, s. 11. -/
def reacquiredPropertyTransactionsCovered
    (takenBackAfterCoveredAlienation preemptiveRepurchaseOrTaxSale originalIndustrialParaIndustrialOrResearchPurpose : Prop) : Prop :=
  takenBackAfterCoveredAlienation ∨ (preemptiveRepurchaseOrTaxSale ∧
    originalIndustrialParaIndustrialOrResearchPurpose)

/-- I-0.1, s. 12. -/
def otherPurposeAlienationPossible
    (acquiredBuiltOrConvertedUnderAct unsuitableForAllListedPurposes : Prop) : Prop :=
  acquiredBuiltOrConvertedUnderAct ∧ unsuitableForAllListedPurposes

/-- I-0.1, s. 13. -/
def municipalUsePermitted (acquiredBuiltOrConvertedUnderAct municipalPurpose : Prop) : Prop :=
  acquiredBuiltOrConvertedUnderAct ∧ municipalPurpose

/-- I-0.1, s. 13.1. -/
def agreementAuthorizedSubjectMatter
    (powerUnderSectionTwoSixOrSeven qualifyingInfrastructureOrEquipmentConstruction : Prop) : Prop :=
  powerUnderSectionTwoSixOrSeven ∨ qualifyingInfrastructureOrEquipmentConstruction

/-- I-0.1, s. 13.2. -/
def agreementApprovalsSatisfied (allResolutionsRequiringVoterApprovalDeemedApproved : Prop) : Prop :=
  allResolutionsRequiringVoterApprovalDeemedApproved

/-- I-0.1, s. 13.3. -/
def agreementOperatingProcedureAllowed (usesIntermunicipalBoard : Prop) : Prop :=
  usesIntermunicipalBoard

/-- I-0.1, s. 13.4. -/
def expensesRequireLoanBylaw (expense nonLoanMaximum : Nat) : Prop :=
  nonLoanMaximum < expense

/-- I-0.1, s. 13.5. -/
def boardLeaseTermAllowed (leaseTerm agreementTerm : Nat) : Prop :=
  leaseTerm ≤ agreementTerm

/-- I-0.1, s. 13.6. -/
def boardActAttributedToMunicipality
    (actPursuantToAgreement propertyLocatedInMunicipality : Prop) : Prop :=
  actPursuantToAgreement ∧ propertyLocatedInMunicipality

/-- I-0.1, s. 13.7. -/
def creditAgreementDurationAllowed (agreementDuration apportionmentRuleDuration : Nat) : Prop :=
  agreementDuration ≤ apportionmentRuleDuration

/-- I-0.1, s. 13.8. -/
def regionalCountyMayActAsBoard
    (territoryIncludesParty consented specifiedInAgreement : Prop) : Prop :=
  territoryIncludesParty ∧ consented ∧ specifiedInAgreement

/-- I-0.1, s. 17. -/
def immovableTransitionsToAct (coveredByReplacedProvisionOnJuneEleven1984 : Prop) : Prop :=
  coveredByReplacedProvisionOnJuneEleven1984

/-- I-0.1, s. 18. -/
def earlierActRetainsEffect
    (qualifiesUnderReplacedProvisionBeforeJuneTwelve1984 consistentWithAct : Prop) (purposeAchieved : Bool) : Prop :=
  qualifiesUnderReplacedProvisionBeforeJuneTwelve1984 ∧
    consistentWithAct ∧ purposeAchieved = false

/-- I-0.1, s. 19. -/
def administeringMinisterRole : String :=
  "Minister of Municipal Affairs, Regions and Land Occupancy"

end QuebecLaw.MunicipalIndustrialImmovables.Provisions001To032
