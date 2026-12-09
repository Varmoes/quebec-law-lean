import Std.Time
import QuebecLaw.Obligations.LoanFormationAndUse

namespace QuebecLaw.Obligations

inductive Article2322LoanLossResult where
  | borrowerLiable
  | borrowerNotLiableUnderArticle2322
  | noResultUnderArticle2322
  deriving Repr, DecidableEq

/-- Assumes that the property was lost. The result concerns this article alone. -/
def article2322LoanLoss
    (useUndesignatedOrLongerThanAgreed lossWouldOccurAnywayBySuperiorForce
      lossResultedFromUseForWhichPropertyWasLoaned : Bool) :
    Article2322LoanLossResult :=
  if useUndesignatedOrLongerThanAgreed then
    if lossWouldOccurAnywayBySuperiorForce then .borrowerNotLiableUnderArticle2322
    else .borrowerLiable
  else if lossResultedFromUseForWhichPropertyWasLoaned then .borrowerNotLiableUnderArticle2322
  else .noResultUnderArticle2322

/-- The second alternative assumes the borrower could not save both items. -/
def article2323BorrowerLiable
    (loanedPropertyPerishedBySuperiorForce couldProtectItUsingOwnProperty
      couldSaveOnlyOneAndChoseOwn : Bool) : Bool :=
  loanedPropertyPerishedBySuperiorForce &&
    (couldProtectItUsingOwnProperty || couldSaveOnlyOneAndChoseOwn)

def article2324BorrowerMayRetainForDebt
    (lenderOwesExpense expenseForPreservation expenseNecessary expenseUrgent : Bool) : Bool :=
  lenderOwesExpense && expenseForPreservation && expenseNecessary && expenseUrgent

inductive LoanDamageClaimant where
  | lender
  | borrower
  deriving Repr, DecidableEq

/-- Relative diligence is established separately. -/
def article2325LoanDamageClaimant (injuryToLoanedPropertyFromThirdPersonFault : Bool)
    (moreDiligent : LoanDamageClaimant) : Option LoanDamageClaimant :=
  if injuryToLoanedPropertyFromThirdPersonFault then some moreDiligent else none

def article2326BorrowersSolidarilyLiable (numberBorrowingSamePropertyTogether : Nat) : Bool :=
  decide (2 ≤ numberBorrowingSamePropertyTogether)

/-- Delivery of property under a simple loan establishes the borrower's ownership
and is the starting point of the borrower's risk of loss. -/
def article2327BorrowerOwnsAndBearsRisk
    (simpleLoan propertyHandedOver : Bool) : Bool :=
  simpleLoan && propertyHandedOver

/-- Article 2328 imports the lender-for-use liability conditions from article 2321. -/
def article2328SimpleLenderLiable
    (simpleLoan latentDefect lenderKnew lenderWarned borrowerInjuryResulted : Bool) : Bool :=
  simpleLoan && article2321LenderOwesReparation latentDefect lenderKnew lenderWarned
    borrowerInjuryResulted

/-- The kind and quality match is assessed independently of the change in price. -/
def article2329PropertyRepaymentMatches (receivedQuantity repaidQuantity : Nat)
    (sameKindAndQuality : Bool) : Bool :=
  receivedQuantity == repaidQuantity && sameKindAndQuality

/-- The principal due is denominated in the original nominal units. -/
def article2329NominalMoneyPrincipal (nominalAmountReceived : Nat) : Nat :=
  nominalAmountReceived

def article2330MoneyLoanInterestStart (moneyLoan : Bool)
    (dateHandedOver : Option Std.Time.PlainDate) : Option Std.Time.PlainDate :=
  if moneyLoan then dateHandedOver else none

def article2331InterestDischarged (moneyLoan capitalDischarged : Bool) : Bool :=
  moneyLoan && capitalDischarged

inductive MoneyLoanLesionRemedy where
  | nullity
  | reductionOfObligations
  | revisionOfPerformanceTerms
  deriving Repr, DecidableEq

/-- The court's finding is assessed in light of risk and all circumstances.
A true result makes the remedy available without selecting it or its extent. -/
def article2332MayGrantMoneyLoanLesionRemedy
    (moneyLoan courtFoundLesionConsideringRiskAndCircumstances : Bool)
    (_remedy : MoneyLoanLesionRemedy) : Bool :=
  moneyLoan && courtFoundLesionConsideringRiskAndCircumstances

end QuebecLaw.Obligations
