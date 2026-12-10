import QuebecLaw.ConsumerProtection.ServiceAndDebtContracts

namespace QuebecLaw.ConsumerProtection.ServiceAndDebtContracts

example : ¬ distanceSequentialDivisionApplies True True := fun h => h.2 trivial

example : ¬ renewalStipulationProhibited True False 60 :=
  fun h => Nat.lt_irrefl 60 h.2.1

example : expiryNoticeCompliant True 61 90 :=
  fun _ => ⟨trivial, by decide, by decide⟩

example : deprivedServicesChargeBar True False False False True :=
  ⟨trivial, Or.inr trivial⟩

example : fixedTermIndemnityWithinCap false 0 30000 3000 := ⟨by decide, by decide⟩

example : ¬ fixedTermIndemnityWithinCap false 0 30000 3001 :=
  fun h => (by decide : ¬ 10 * 3001 ≤ 30000) h.2

example : depositBarsNonpaymentCancellation True True 5000 5000 :=
  ⟨trivial, trivial, by decide⟩

example : resolutionAvailable (some 10) False False False False :=
  Or.inl ⟨10, rfl, by decide⟩

example : ¬ resolutionAvailable none True False False True := by
  intro available
  rcases available with window | late
  · rcases window with ⟨_, copyDate, _⟩
    contradiction
  · rcases late.2 with general | special
    · exact general
    · exact special.1

example : substituteRestitutionCents 3000 4000 = 4000 := rfl

example : proposalDeemedRefused True 30 True := ⟨trivial, Or.inl trivial⟩

end QuebecLaw.ConsumerProtection.ServiceAndDebtContracts
