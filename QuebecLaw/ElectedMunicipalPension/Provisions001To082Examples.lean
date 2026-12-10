import QuebecLaw.ElectedMunicipalPension.Provisions001To082

namespace QuebecLaw.ElectedMunicipalPension.Provisions001To082

private def verified : Context := ⟨fun _ => True⟩

example : mayorOnlyElection verified True 19999 :=
  ⟨trivial, trivial, by decide⟩

example : ¬ mayorOnlyElection verified True 20000 := by
  intro h
  exact (by decide : ¬ 20000 < 20000) h.2.2

example : age69PensionDate verified 2 2026 20261231 :=
  ⟨trivial, by decide, by decide⟩

example : post1991PensionCredit verified True 1992 50000 1000 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : greaterPensionComparison verified 40000 50000 50000 :=
  ⟨trivial, by decide⟩

example : ¬ annuityElectionServiceBand verified True 8 := by
  intro h
  exact (by decide : ¬ (8 : Std.Internal.Rat) < 8) h.2.2.2

example : ¬ ordinaryPensionEligibility ⟨fun _ => False⟩ True 60 2 := by
  intro h
  exact h.1

end QuebecLaw.ElectedMunicipalPension.Provisions001To082
