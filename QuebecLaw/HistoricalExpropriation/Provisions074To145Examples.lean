import QuebecLaw.HistoricalExpropriation.Provisions074To145

namespace QuebecLaw.HistoricalExpropriation.Provisions074To145

example : transferNoticeRegistrationRequirements ⟨True⟩ True True True 30 :=
  ⟨trivial, trivial, trivial, Or.inl ⟨trivial, by decide⟩⟩

example : ¬ transferNoticeRegistrationRequirements ⟨True⟩ True True False 89 :=
  fun h => h.2.2.2.elim (fun x => x.1) (fun x => (by decide : ¬ 90 ≤ 89) x.2)

example : ordinaryProvisionalIndemnityMeetsMinimum ⟨True⟩ false 140 100 200 :=
  ⟨trivial, by decide⟩

example : ¬ ordinaryProvisionalIndemnityMeetsMinimum ⟨True⟩ false 139 100 200 :=
  fun h => (by decide : ¬ 70 * max 100 200 ≤ 100 * 139) h.2

example : reserveLapses ⟨True⟩ False False True :=
  ⟨trivial, Or.inr (Or.inr trivial)⟩

example : ¬ reserveLapses ⟨False⟩ True True True := fun h => h.1

end QuebecLaw.HistoricalExpropriation.Provisions074To145
