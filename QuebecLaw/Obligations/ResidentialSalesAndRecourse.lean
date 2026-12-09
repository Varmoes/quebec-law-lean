namespace QuebecLaw.Obligations

/-- The warranty of a seller of succession rights is limited where the property is not detailed. -/
def article1779WarrantyLimitedToHeirStatus (propertySubjectToRightsSpecifiedInDetail : Bool) :
    Bool :=
  !propertySubjectToRightsSpecifiedInDetail

/-- Classified monetary amounts that art. 1780 requires the seller to hand over. -/
structure Article1780Amounts where
  fruitsAndRevenuesReceived : Nat
  capitalOfClaimsDue : Nat
  proceedsOfSuccessionPropertySold : Nat
  deriving Repr

def Article1780Amounts.totalToHandOver (amounts : Article1780Amounts) : Nat :=
  amounts.fruitsAndRevenuesReceived + amounts.capitalOfClaimsDue +
    amounts.proceedsOfSuccessionPropertySold

/-- Each amount is classified separately to avoid charging the same debt twice. -/
structure Article1781Amounts where
  successionDebtsSellerPaid : Nat
  successionLiquidationExpensesSellerPaid : Nat
  amountsSuccessionOwesSeller : Nat
  unpaidSuccessionDebtsForWhichSellerIsLiable : Nat
  deriving Repr

def Article1781Amounts.reimbursementToSeller (amounts : Article1781Amounts) : Nat :=
  amounts.successionDebtsSellerPaid + amounts.successionLiquidationExpensesSellerPaid +
    amounts.amountsSuccessionOwesSeller

def Article1781Amounts.successionDebtsBuyerMustPay (amounts : Article1781Amounts) : Nat :=
  amounts.unpaidSuccessionDebtsForWhichSellerIsLiable

structure Article1782RightFacts where
  rightUncertain : Bool
  contestedByDebtor : Bool
  contestableByDebtor : Bool
  actionPending : Bool
  reasonToPresumeActionWillBeNecessary : Bool
  deriving Repr

def Article1782RightFacts.isLitigious (facts : Article1782RightFacts) : Bool :=
  (facts.rightUncertain || facts.contestedByDebtor || facts.contestableByDebtor) &&
    (facts.actionPending || facts.reasonToPresumeActionWillBeNecessary)

inductive Article1783BuyerRole where
  | judge
  | advocate
  | notary
  | officerOfJustice
  | other
  deriving Repr, DecidableEq

/-- Applies to a sale to a buyer in a prohibited role. -/
def article1783SaleIsAbsolutelyNull (buyer : Article1783BuyerRole)
    (rightSoldIsLitigious : Bool) : Bool :=
  rightSoldIsLitigious && decide (buyer ≠ .other)

structure Article1784WithdrawalFacts where
  litigiousRightSold : Bool
  rightClaimedAgainstPersonSeekingWithdrawal : Bool
  soldToCreditorInPaymentOfWhatIsDue : Bool
  soldToCoheirOrCoownerOfRight : Bool
  soldToPossessorOfPropertySubjectToRight : Bool
  courtAffirmedRightByJudgment : Bool
  rightEstablishedAndCaseReadyForJudgment : Bool
  deriving Repr

def Article1784WithdrawalFacts.mayWithdraw (facts : Article1784WithdrawalFacts) : Bool :=
  facts.litigiousRightSold && facts.rightClaimedAgainstPersonSeekingWithdrawal &&
    !facts.soldToCreditorInPaymentOfWhatIsDue && !facts.soldToCoheirOrCoownerOfRight &&
    !facts.soldToPossessorOfPropertySubjectToRight && !facts.courtAffirmedRightByJudgment &&
    !facts.rightEstablishedAndCaseReadyForJudgment

/-- Interest is assessed from the day the sale price was paid. Amounts share one unit. -/
structure Article1784WithdrawalAmounts where
  salePrice : Nat
  costs : Nat
  interestOnPrice : Nat
  deriving Repr

def Article1784WithdrawalAmounts.totalToPayBuyer (amounts : Article1784WithdrawalAmounts) :
    Nat :=
  amounts.salePrice + amounts.costs + amounts.interestOnPrice

/-- The person is discharged by paying the buyer the full withdrawal amount. -/
def Article1784WithdrawalFacts.dischargedByPaymentToBuyer
    (facts : Article1784WithdrawalFacts) (amounts : Article1784WithdrawalAmounts)
    (paidToBuyer : Nat) : Bool :=
  facts.mayWithdraw && decide (amounts.totalToPayBuyer ≤ paidToBuyer)

end QuebecLaw.Obligations
