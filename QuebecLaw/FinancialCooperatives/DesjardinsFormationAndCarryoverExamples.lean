import QuebecLaw.FinancialCooperatives.DesjardinsFormationAndCarryover

namespace QuebecLaw.FinancialCooperatives.DesjardinsFormationAndCarryover

example : ¬ protectedDesjardinsNameAllowed True False False := fun h => h (Or.inl trivial)
example : ¬ legacyCreditRenewalExempt 19890315 True False :=
  fun h => (by decide : ¬ 19890315 < 19890315) h.1
example : predecessorIncluded .confederation none := trivial
example : predecessorIncluded .caissesEconomie (some 20010630) :=
  ⟨20010630, rfl, by unfold transitionDate; decide⟩
example : ¬ predecessorIncluded .caissesEconomie (some 20010701) := by
  intro h
  obtain ⟨date, eq, before⟩ := h
  have dateEq : date = 20010701 := (Option.some.inj eq).symm
  subst date
  exact (by unfold transitionDate; decide : ¬ 20010701 < transitionDate) before
example : economyFederationDeemed 20010701 False := ⟨Nat.le_refl _, id⟩
example : ¬ economyFederationOfficerContinuity True True True False False :=
  fun h => h.1 trivial
example : predecessorSuccessionEffective 20010701 True := ⟨Nat.le_refl _, trivial⟩

end QuebecLaw.FinancialCooperatives.DesjardinsFormationAndCarryover
