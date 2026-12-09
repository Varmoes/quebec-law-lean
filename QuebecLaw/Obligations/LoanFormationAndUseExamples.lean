import QuebecLaw.Obligations.LoanFormationAndUse

namespace QuebecLaw.Obligations

example : (LoanForUseFormationFacts.mk true true true).article2313MeetsDefinition = true := rfl
example : (LoanForUseFormationFacts.mk false true true).article2313MeetsDefinition = false := rfl
example : (SimpleLoanFormationFacts.mk .money true true).article2314MeetsDefinition = true := rfl
example : (SimpleLoanFormationFacts.mk .otherProperty true true).article2314MeetsDefinition =
    false := rfl
example : article2315SimpleLoanTitle true none = .onerous := rfl
example : article2315SimpleLoanTitle false none = .gratuitous := rfl
example : article2315SimpleLoanTitle true (some .gratuitous) = .gratuitous := rfl
example : article2316Remedy true = some .damagesOnly := rfl
example : article2317CustodyAndPreservationDutyMet true false = false := rfl
example : article2318PermittedUse true true false = false := rfl
example : article2318PermittedUse true true true = true := rfl
example : article2318PermittedUse false false true = false := rfl
example : article2319LenderMayClaimEarly (.fixedTerm true) true false false false = false := rfl
example : article2319LenderMayClaimEarly (.fixedTerm true) true true false false = true := rfl
example : article2319LenderMayClaimEarly (.indeterminateTerm true) false false true false =
    true := rfl
example : article2319LenderMayClaimEarly (.fixedTerm false) false false true false = false := rfl
example : article2320PreservationExpenseReimbursable (.preservation true true) = true := rfl
example : article2320PreservationExpenseReimbursable (.preservation false true) = false := rfl
example : article2320PreservationExpenseReimbursable .use = false := rfl
example : article2321LenderOwesReparation true true false true = true := rfl
example : article2321LenderOwesReparation true true true true = false := rfl

end QuebecLaw.Obligations
