namespace QuebecLaw.CitiesAndTowns.Provisions1051To1085

/-- C-19, s. 553. Selected periodic repayment terms. -/
def loanBylawPeriodicRepaymentAvailable (bylawStipulates annualOrSemiannual paymentCoversPrincipalAndInterest : Prop) : Prop :=
  bylawStipulates ∧ annualOrSemiannual ∧ paymentCoversPrincipalAndInterest

/-- C-19, s. 554. Sale by written tenders and required notice. -/
def bondSaleTenderGate (writtenTenderAdjudication requiredPublicNotice : Prop) : Prop :=
  writtenTenderAdjudication ∧ requiredPublicNotice

/-- C-19, s. 555. Minister of Finance may receive and open tenders on municipal commission. -/
def ministerMayReceiveBondTenders (councilResolution commissionsFinanceMinister : Prop) : Prop :=
  councilResolution ∧ commissionsFinanceMinister

/-- C-19, s. 555.1. Treasurer award under delegation bylaw. -/
def treasurerMayAwardBondContract (delegationBylaw applicableConditionsMet : Prop) : Prop :=
  delegationBylaw ∧ applicableConditionsMet

/-- C-19, s. 555.2. Tender route for a note issue. -/
def noteLenderMayBeChosenByTender (loanIssuedByNotes adaptedTenderProcedureFollowed : Prop) : Prop :=
  loanIssuedByNotes ∧ adaptedTenderProcedureFollowed

/-- C-19, s. 556. Ministerial and ordinary voter approvals. -/
def ordinaryLoanBylawApprovalsComply (ministerApproved qualifiedVotersApproved voterApprovalExempt : Prop) : Prop :=
  ministerApproved ∧ (qualifiedVotersApproved ∨ voterApprovalExempt)

/-- C-19, s. 556.1. Three Minister-only approval objects. -/
def schoolOrTransportLoanBylawNeedsOnlyMinister (schoolImmovableOrWork qualifiedSchoolAmount qualifiedComplexTransitContribution : Prop) : Prop :=
  schoolImmovableOrWork ∨ qualifiedSchoolAmount ∨ qualifiedComplexTransitContribution

/-- C-19, s. 557. Turnout at 10% rounded up and capped at 30,000. -/
def minimumLoanReferendumTurnout (qualifiedVoters : Nat) : Nat :=
  min 30000 ((qualifiedVoters + 9) / 10)

/-- C-19, s. 561. Sector-limited annual tax and funding sufficiency. -/
def sectorLoanTaxGate (appliesOnlyToOwnersConcerned sufficientForInterestAndMaturityPrincipal : Prop) : Prop :=
  appliesOnlyToOwnersConcerned ∧ sufficientForInterestAndMaturityPrincipal

/-- C-19, s. 561.1. Ministerial and concerned-sector voter approvals subject to special dispensation. -/
def sectorLoanApprovalGate (ministerApproved sectorVotersApproved charterOrActDispensesVoterApproval : Prop) : Prop :=
  ministerApproved ∧ (sectorVotersApproved ∨ charterOrActDispensesVoterApproval)

/-- C-19, s. 561.2. Affirmative majority and turnout at a strict majority of domiciled qualified voters. -/
def sectorLoanReferendumPasses (yesVotes noVotes votesCast domiciledQualified : Nat) : Prop :=
  noVotes < yesVotes ∧ domiciledQualified < 2 * votesCast

/-- C-19, s. 561.3. 75% trigger for sector approval treatment. -/
def sectorLoanApprovalThreshold (sectorSharePercent : Nat) : Prop :=
  75 ≤ sectorSharePercent

/-- C-19, s. 562. Certified bylaw and required accompanying documents. -/
def loanBylawMinisterialFilingComplies (certifiedCopyTransmitted requiredDocumentsTransmitted : Prop) : Prop :=
  certifiedCopyTransmitted ∧ requiredDocumentsTransmitted

/-- C-19, s. 563.1. Default prior approval with tender and small-note issue exceptions. -/
def financeMinisterLoanConditionsApprovalRequired (tenderedBondOrNoteIssue noteIssue : Prop) (loanDollars : Nat) : Prop :=
  ¬ tenderedBondOrNoteIssue ∧ ¬ (noteIssue ∧ loanDollars < 100000)

/-- C-19, s. 564. Resolution-only amendment gate. -/
def loanBylawMayBeAmendedWithoutApproval (objectUnchanged burdenNotIncreased increaseOnlyFromInterestRateOrShorterTerm : Prop) : Prop :=
  objectUnchanged ∧ (burdenNotIncreased ∨ increaseOnlyFromInterestRateOrShorterTerm)

/-- C-19, s. 567. Selected temporary borrowing grounds. -/
def temporaryLoanAvailableByResolution (resolution currentAdministrationExpense assuredPublicSubsidyExpense expenseUnderLoanBylaw : Prop) : Prop :=
  resolution ∧ (currentAdministrationExpense ∨ assuredPublicSubsidyExpense ∨ expenseUnderLoanBylaw)

/-- C-19, s. 568. Selected grounds for disqualification and personal liability. -/
def unlawfulMunicipalLoanLiabilityGate (knowinglyAuthorizedOrMade excessOverApproved requiredApprovalMissing : Prop) : Prop :=
  knowinglyAuthorizedOrMade ∧ (excessOverApproved ∨ requiredApprovalMissing)

/-- C-19, s. 569. Three possible funding sources, alone or combined. -/
def workingFundBylawFundingAvailable (generalFundSurplus borrowing budgetedSpecialTax : Prop) : Prop :=
  generalFundSurplus ∨ borrowing ∨ budgetedSpecialTax

/-- C-19, s. 569.0.1. Annual allocation of enough general revenue. -/
def workingFundAnnualRepaymentProvisionComplies (sufficientGeneralRevenueProvided : Prop) : Prop :=
  sufficientGeneralRevenueProvided

/-- C-19, s. 569.0.2. Sector capital and ten-year term ceiling. -/
def sectorWorkingFundBylawTermComplies (classifiedSectorCapitalExpense authorizedByBylaw : Prop) (repaymentYears : Nat) : Prop :=
  classifiedSectorCapitalExpense ∧ authorizedByBylaw ∧ repaymentYears ≤ 10

/-- C-19, s. 569.0.3. Repayment and equivalent-market-interest requirements. -/
def workingFundChargeComplies (fundsLoanRepayment compensatoryAmountMatchesEquivalentMarketInterest : Prop) : Prop :=
  fundsLoanRepayment ∧ compensatoryAmountMatchesEquivalentMarketInterest

/-- C-19, s. 569.0.4. Single-payment exemption route. -/
def workingFundSinglePaymentExemptionAvailable (nonValueBasedTaxOrCompensation bylawPermits fullRequiredPrincipalSharePaid : Prop) : Prop :=
  nonValueBasedTaxOrCompensation ∧ bylawPermits ∧ fullRequiredPrincipalSharePaid

/-- C-19, s. 569.0.5. Ordinary sector approval with large municipality exception. -/
def sectorWorkingFundVoterApprovalRequired (comparableLoanBylawExempt : Prop) (population : Nat) : Prop :=
  ¬ (100000 ≤ population ∧ comparableLoanBylawExempt)

/-- C-19, s. 569.1. Duration normally stated with purpose-based exception. -/
def financialReserveDurationGate (durationStated limitIncompatibleWithPurpose : Prop) : Prop :=
  durationStated ∨ limitIncompatibleWithPurpose

/-- C-19, s. 569.2. Sector source limits. -/
def selectedSectorReserveFundingAvailable (budgetedSectorPropertyTax eligibleSectorTariffSurplus : Prop) : Prop :=
  budgetedSectorPropertyTax ∨ eligibleSectorTariffSurplus

/-- C-19, s. 569.3. Ordinary approval subject to statutory purpose exceptions. -/
def financialReserveVoterApprovalRequired (governmentLegalRequirement electionExpenditureReserve : Prop) : Prop :=
  ¬ governmentLegalRequirement ∧ ¬ electionExpenditureReserve

/-- C-19, s. 569.4. Default destination for closing surplus. -/
def financialReserveClosingSurplusGoesToGeneralFund (surplusExists allocationProvidedInBylaw : Prop) : Prop :=
  surplusExists ∧ ¬ allocationProvidedInBylaw

end QuebecLaw.CitiesAndTowns.Provisions1051To1085
