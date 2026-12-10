import QuebecLaw.FinancialCooperatives.DesjardinsTransitionAndFinalProvisions

namespace QuebecLaw.FinancialCooperatives.DesjardinsTransitionAndFinalProvisions

example : priorCreditUnionActAppliesToApplication True 20010701 := ⟨trivial, Nat.le_refl _⟩
example : investmentDepositProportion 1 4 = some (1 / 4) := by decide
example : investmentDepositProportion 1 0 = none := rfl
example : ¬ qualifyingShareDeemed 20010630 20000101 True False :=
  fun h => (by decide : ¬ 20010701 ≤ 20010630) h.1
example : qualifyingShareDeemed 20010701 20000101 True False :=
  ⟨Nat.le_refl _, by decide, trivial, id⟩
example : windupRank .preferred > windupRank .capitalOrPermanent := by decide
example : ¬ formerSecurityFundProvisionContinues 34 True := fun h => h.2.2 trivial
example : ¬ formerActReplaced .confederationPrivateAct1989 True := And.right

end QuebecLaw.FinancialCooperatives.DesjardinsTransitionAndFinalProvisions
