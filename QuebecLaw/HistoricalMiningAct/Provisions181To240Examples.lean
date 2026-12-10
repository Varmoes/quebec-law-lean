import QuebecLaw.HistoricalMiningAct.Provisions181To240

namespace QuebecLaw.HistoricalMiningAct.Provisions181To240Examples

open QuebecLaw.HistoricalMiningAct.Provisions181To240

example : ¬ storageLeaseTerm False 20 :=
  fun lease => lease.1

example : operatingLeaseRenunciationGate True True True True False 200 :=
  ⟨True.intro, True.intro, fun _ => ⟨True.intro, Or.inl (by decide)⟩⟩

example : ¬ operatingLeaseRenunciationGate True True True True False 199 := by
  intro permit
  rcases (permit.2.2 True.intro).2 with largeEnough | authorization
  · exact (by decide : ¬ 200 ≤ 199) largeEnough
  · exact authorization

example : timelyRegistrationRelationBack True True 60 :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ ministerialTaxRevocationAfterNotice True True 100 89 :=
  fun revocation => (by decide : ¬ 90 ≤ 89) revocation.2.2.2

example : ¬ historicalCrownRevocationClass True True True 19820915 :=
  fun revocation => revocation.2.2.1 True.intro

end QuebecLaw.HistoricalMiningAct.Provisions181To240Examples
