import QuebecLaw.ConsumerProtection.OpenCredit

namespace QuebecLaw.ConsumerProtection.OpenCredit

example : ¬ applicationDecisionCompliant none (some 1000) := id

example : ¬ renewalOrReplacementPermitted True True True :=
  fun permits => permits.2.2 trivial

example : unauthorizedUseLiabilityCents false false 7000 = 5000 := rfl
example : unauthorizedUseLiabilityCents false true 7000 = 0 := rfl
example : unauthorizedUseLiabilityCents true true 7000 = 7000 := rfl

example : creditCardMinimumCompliant True 10000 2000 400 := ⟨trivial, by decide⟩

example : ¬ creditCardMinimumCompliant True 10000 2000 399 :=
  fun h => (by decide : ¬ 5 * (10000 - 2000 : Nat) ≤ 100 * 399) h.2

example : allocationPhaseOrder true =
    [.minimumByRate, .requiredInstalment, .remainderByRate] := rfl

example : descendingRateOrder [24, 21, 21, 15] :=
  ⟨by decide, by decide, by decide, trivial⟩

example : ¬ creditIncreasePermitted False 20000 20000 := fun permitted => permitted.1

example : ¬ transactionForOverLimitRule True True := fun h => h.2 trivial

end QuebecLaw.ConsumerProtection.OpenCredit
