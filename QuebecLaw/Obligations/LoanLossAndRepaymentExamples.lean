import QuebecLaw.Obligations.LoanLossAndRepayment

namespace QuebecLaw.Obligations

example : article2322LoanLoss false false true = .borrowerNotLiableUnderArticle2322 := rfl
example : article2322LoanLoss false false false = .noResultUnderArticle2322 := rfl
example : article2322LoanLoss true false false = .borrowerLiable := rfl
example : article2322LoanLoss true true false = .borrowerNotLiableUnderArticle2322 := rfl
example : article2323BorrowerLiable true false true = true := rfl
example : article2323BorrowerLiable false true true = false := rfl
example : article2324BorrowerMayRetainForDebt true true true false = false := rfl
example : article2324BorrowerMayRetainForDebt true true true true = true := rfl
example : article2325LoanDamageClaimant true .borrower = some .borrower := rfl
example : article2325LoanDamageClaimant false .lender = none := rfl
example : article2326BorrowersSolidarilyLiable 1 = false := rfl
example : article2326BorrowersSolidarilyLiable 2 = true := rfl
example : article2327BorrowerOwnsAndBearsRisk true false = false := rfl
example : article2327BorrowerOwnsAndBearsRisk true true = true := rfl
example : article2328SimpleLenderLiable true true true false true = true := rfl
example : article2328SimpleLenderLiable true true true true true = false := rfl
example : article2329PropertyRepaymentMatches 12 12 true = true := rfl
example : article2329PropertyRepaymentMatches 12 13 true = false := rfl
example : article2329NominalMoneyPrincipal 12000 = 12000 := rfl
example (delivery : Std.Time.PlainDate) :
    article2330MoneyLoanInterestStart true (some delivery) = some delivery := rfl
example : article2330MoneyLoanInterestStart true none = none := rfl
example : article2331InterestDischarged true true = true := rfl
example : article2332MayGrantMoneyLoanLesionRemedy true true .revisionOfPerformanceTerms = true :=
  rfl
example : article2332MayGrantMoneyLoanLesionRemedy true false .nullity = false := rfl

end QuebecLaw.Obligations
