import QuebecLaw.DepositProtection.GuaranteeAndConfidentiality

namespace QuebecLaw.DepositProtection.GuaranteeAndConfidentiality

example : supervisoryConfidentialityChapterExcluded False True True :=
  Or.inr ⟨trivial, trivial⟩

example : ¬ ordinaryGuaranteeRequired True True True := fun required => required.2.2 trivial

example : temporaryGuaranteeDeterminationValid True 24 none :=
  ⟨trivial, by decide, trivial⟩

example : ¬ temporaryGuaranteeDeterminationValid True 25 (some 20000000) :=
  fun valid => (by decide : ¬ 25 ≤ 24) valid.2.1

example : ¬ depositGuaranteeEnforceable True True False True False :=
  fun enforceable => enforceable.2.2 trivial

example : exchangeRateSourceValue none (some 142) (some 141) = some 142 := rfl

example : ¬ historicalDepositDateEligible 19700701 := Nat.lt_irrefl 19700701

example : newDepositCoveredPortionCents (some 10000000) 9000000 2000000 = 1000000 := rfl

example : ¬ mixedGuaranteeWithinCap (some 10000000) 7500000 3500000 :=
  by unfold mixedGuaranteeWithinCap withinCap; decide

end QuebecLaw.DepositProtection.GuaranteeAndConfidentiality
