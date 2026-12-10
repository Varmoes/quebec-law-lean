namespace QuebecLaw.Cooperatives.ScheduleOneFinancialStatements

/-- Schedule 1 applies via section 4, using revenues in the fiscal year before
appointment of the auditor, stated in dollars. Its particulars apply insofar as relevant. -/
def scheduleApplies (priorRevenues : Nat) : Prop := priorRevenues < 250000

def annualStatementPackageCompliant (balanceSheet earnings generalReserve
    applicableFutureRebatesReserve applicableEnhancementReserve notes : Prop) : Prop :=
  balanceSheet ∧ earnings ∧ generalReserve ∧ applicableFutureRebatesReserve ∧
    applicableEnhancementReserve ∧ notes

/-- Numbered Schedule 1 balance-sheet entries, including the decimal provision. -/
inductive BalanceItem where
  | cash | receivablesAndProvision | nonordinaryOrOverdueDirectorAmounts | inventory
  | prepaidExpenses | shortTermAssetsTotal | investments | capitalAssets | deferredCharges
  | assetsTotal | shortTermBorrowings | payables | accruedExpenses | deferredIncome
  | debtMaturingDuringYear | shortTermLiabilitiesTotal | longTermDebts | rebatesAsLoans
  | liabilitiesTotal | qualifyingShareSubscriptions | paidCommonShares | paidPreferredShares
  | memberEquityTotal | allocableSurplus | futureRebatesReserve | enhancementReserve
  | generalReserve | contributedSurplusAndAppraisalCredits | cooperativeEquityTotal
  | equityTotal | liabilitiesAndEquityTotal
  deriving DecidableEq

def memberEquityItem : BalanceItem → Bool
  | .qualifyingShareSubscriptions | .paidCommonShares | .paidPreferredShares
  | .memberEquityTotal => true
  | _ => false

def balanceSheetCompliant (fairFiscalYearEndPosition properEquitySections : Prop)
    (applicable separatelyPresentedWithRequiredDetail : BalanceItem → Prop) : Prop :=
  fairFiscalYearEndPosition ∧ properEquitySections ∧
    (∀ item, applicable item → separatelyPresentedWithRequiredDetail item)

inductive EarningsItem where
  | grossSalesAndRevenue | merchandiseCost | grossSurplus | expenditures
  | operatingResult | otherEarnings | annualResult | preferredShareInterest | allocableResult
  deriving DecidableEq

def earningsStatementCompliant (fairFiscalYearTransactions : Prop)
    (applicable separatelyPresentedWithRequiredDetail : EarningsItem → Prop) : Prop :=
  fairFiscalYearTransactions ∧ (∀ item, applicable item → separatelyPresentedWithRequiredDetail item)

def operatingSurplusTerminologyAllowed (cooperativeSuppliesGoodsOrServices : Prop) : Prop :=
  cooperativeSuppliesGoodsOrServices

/-- The repealed paragraph 4 adds no reporting field. -/
def generalReserveStatementCompliant (previousEndingBalance priorAllocableSurplus
    lastAnnualMeetingRebates paidOrRecoveredTaxes requiredAdjustments
    currentDeficitAndPreferredInterestNetOfEnhancementCharges : Prop) : Prop :=
  previousEndingBalance ∧ priorAllocableSurplus ∧ lastAnnualMeetingRebates ∧
    paidOrRecoveredTaxes ∧ requiredAdjustments ∧
    currentDeficitAndPreferredInterestNetOfEnhancementCharges

def futureRebatesReserveCompliant (applicable previousEndingBalance priorSurplusAllocatedByBoard
    currentFiscalYearRebatesFromReserve : Prop) : Prop :=
  applicable →
    previousEndingBalance ∧ priorSurplusAllocatedByBoard ∧ currentFiscalYearRebatesFromReserve

def enhancementReserveCompliant (applicable previousEndingBalance priorSurplusAllocatedByBoard
    currentFiscalYearRebatesFromReserve applicableDeficitAndPreferredInterestDisclosed :
    Prop) (availableBalance amountCharged : Nat) : Prop :=
  applicable →
    previousEndingBalance ∧ priorSurplusAllocatedByBoard ∧ currentFiscalYearRebatesFromReserve ∧
    applicableDeficitAndPreferredInterestDisclosed ∧ amountCharged ≤ availableBalance

def boardRecommendationNoteCompliant (allocationRecommendations resultingTaxes statementEffects :
    Prop) : Prop :=
  allocationRecommendations ∧ resultingTaxes ∧ statementEffects

def exitedMemberShareValueDisclosureRequired (exitedMemberSharesValue paidUpSharesValue : Nat) :
    Prop :=
  100 * exitedMemberSharesValue > 5 * paidUpSharesValue

inductive Edition where
  | french | english

inductive CooperativeClass where
  | workerShareholder | producer | other

/-- Paragraph 7(5) is represented by edition pending interpretation of the variance. -/
def employingCompanyShareNoteRequired : Edition → CooperativeClass → Bool
  | .french, .workerShareholder => true
  | .english, .producer => true
  | _, _ => false

structure SeparateNotes where
  loanRebateInterestAndRepayment : Prop
  qualifyingShareCountsAndPaymentTerms : Prop
  exitedMemberShareValue : Prop
  preferredShareTermsAndInterestArrears : Prop
  businessWithMembersProportion : Prop
  employingCompanySharesBookValue : Prop

def separateNotesCompliant (edition : Edition) (cooperativeClass : CooperativeClass)
    (exitedShareValue paidUpSharesValue : Nat) (n : SeparateNotes) : Prop :=
  n.loanRebateInterestAndRepayment ∧ n.qualifyingShareCountsAndPaymentTerms ∧
    (exitedMemberShareValueDisclosureRequired exitedShareValue paidUpSharesValue →
      n.exitedMemberShareValue) ∧ n.preferredShareTermsAndInterestArrears ∧
    n.businessWithMembersProportion ∧
    (employingCompanyShareNoteRequired edition cooperativeClass = true →
      n.employingCompanySharesBookValue)

end QuebecLaw.Cooperatives.ScheduleOneFinancialStatements
