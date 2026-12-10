namespace QuebecLaw.HistoricalGovernmentAirService.Provisions001To020

/-- Verify the former version governing the event, including commencement and any savings. -/
structure HistoricalContext where
  sectionApplies : String → Prop

def fundEstablishedWithinDesignatedDepartment (c : HistoricalContext)
    (departmentDesignatedByGovernment : Prop) : Prop :=
  c.sectionApplies "11" ∧ departmentDesignatedByGovernment

inductive FundReorganization
  | changeName
  | endActivities

def governmentReorganizationPowerAvailable (c : HistoricalContext) (_action : FundReorganization) :
    Prop :=
  c.sectionApplies "12"

def governmentFundDeterminationRequirementMet (c : HistoricalContext)
    (determinesAssetsLiabilitiesAndChargeableCosts : Prop) : Prop :=
  c.sectionApplies "13" ∧ determinesAssetsLiabilitiesAndChargeableCosts

/-- Section 13's second sentence has a separate commencement condition. -/
def governmentFundUseDesignationRequirementMet (c : HistoricalContext)
    (secondSentenceCommencementVerified designationAndExtentDetermined : Prop) : Prop :=
  c.sectionApplies "13" ∧ secondSentenceCommencementVerified ∧ designationAndExtentDetermined

inductive FundCredit
  | goodsOrServicesRevenue
  | financeMinisterSection16Advance
  | financeMinisterSection16Point1Loan
  | administeringMinisterParliamentaryAppropriation

def creditBelongsToFund (c : HistoricalContext) (_source : FundCredit)
    (qualifyingAmount representsInterest : Prop) : Prop :=
  c.sectionApplies "14" ∧ qualifyingAmount ∧ ¬ representsInterest

def fundReceiptManagementComplies (c : HistoricalContext)
    (financeMinisterManages paidToFinanceMinisterOrder depositedAtDesignatedInstitution : Prop) :
    Prop :=
  c.sectionApplies "15" ∧ financeMinisterManages ∧ paidToFinanceMinisterOrder ∧
    depositedAtDesignatedInstitution

def fundCommitmentsComply (c : HistoricalContext)
    (administeringMinisterKeepsBooksAndRecordsCommitments commitmentsAndPaymentsConsistent : Prop)
    (commitments payments availableBalance : Nat) : Prop :=
  c.sectionApplies "15" ∧ administeringMinisterKeepsBooksAndRecordsCommitments ∧
    commitmentsAndPaymentsConsistent ∧ commitments ≤ availableBalance ∧ payments ≤ availableBalance

def advanceFromConsolidatedFundAuthorized (c : HistoricalContext)
    (financeMinister governmentAuthorized governmentConditionsMet : Prop) : Prop :=
  c.sectionApplies "16" ∧ financeMinister ∧ governmentAuthorized ∧ governmentConditionsMet

def advanceToConsolidatedFundAuthorized (c : HistoricalContext)
    (financeMinister shortTerm fundsNotNeededForOperations financeMinisterConditionsMet : Prop) :
    Prop :=
  c.sectionApplies "16" ∧ financeMinister ∧ shortTerm ∧ fundsNotNeededForOperations ∧
    financeMinisterConditionsMet

def advanceToAirServiceFundRepayableFromFund (c : HistoricalContext)
    (advancePaidIntoAirServiceFund : Prop) : Prop :=
  c.sectionApplies "16" ∧ advancePaidIntoAirServiceFund

def financingFundLoanAuthorized (c : HistoricalContext)
    (administeringMinisterAsSpecialFundManager fromFinanceMinisterFromStatutoryFinancingFund :
      Prop) : Prop :=
  c.sectionApplies "16.1" ∧ administeringMinisterAsSpecialFundManager ∧
    fromFinanceMinisterFromStatutoryFinancingFund

def financingFundLoanRepayableFromAirServiceFund (c : HistoricalContext)
    (amountPaidIntoAirServiceFundUnderLoan : Prop) : Prop :=
  c.sectionApplies "16.1" ∧ amountPaidIntoAirServiceFundUnderLoan

def employmentCostsPayableFromFund (c : HistoricalContext)
    (employeeAssignedUnderPublicServiceAct toFundActivities compensationBenefitsOrEmploymentCosts :
      Prop) : Prop :=
  c.sectionApplies "17" ∧ employeeAssignedUnderPublicServiceAct ∧ toFundActivities ∧
    compensationBenefitsOrEmploymentCosts

def surplusPayableToConsolidatedRevenueFund (c : HistoricalContext)
    (fundSurplus governmentSetDateReached amountWithinGovernmentDetermination : Prop) : Prop :=
  c.sectionApplies "18" ∧ fundSurplus ∧ governmentSetDateReached ∧
    amountWithinGovernmentDetermination

inductive FinancialAdministrationReference
  | section (number : Nat)
  | chapter (number : Nat)

def referenceListed : FinancialAdministrationReference → Prop
  | .section n => n = 20 ∨ n = 21 ∨ (26 ≤ n ∧ n ≤ 28) ∨ n = 89 ∨ n = 90
  | .chapter n => n = 4 ∨ n = 6

def financialAdministrationRuleAppliesWithAdaptations (c : HistoricalContext)
    (reference : FinancialAdministrationReference) : Prop :=
  c.sectionApplies "19" ∧ referenceListed reference

end QuebecLaw.HistoricalGovernmentAirService.Provisions001To020
