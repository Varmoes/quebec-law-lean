import QuebecLaw.TaxAdministration.Provisions001To087

namespace QuebecLaw.TaxAdministration.Provisions001To087

private def verified : Context := ⟨fun _ => True⟩

example : smallDutiesDiscretion verified 199 := ⟨trivial, by decide⟩

example : ¬ smallDutiesDiscretion verified 200 := by
  intro h
  exact (by decide : ¬ 200 < 200) h.2

example : recoveryCharge verified True 100 50 :=
  ⟨trivial, trivial, by decide⟩

example : recoveryCharge verified True 750 75 :=
  ⟨trivial, trivial, by decide⟩

example : recoveryCharge verified True 200000 10000 :=
  ⟨trivial, trivial, by decide⟩

example : transfereeLiabilityCap verified True 1500 1000 400 400 :=
  ⟨trivial, trivial, by decide, by decide⟩

example : ordinaryExParteNoticeDeadline verified True False 5 8 :=
  ⟨trivial, trivial, id, by decide, by decide⟩

example : ¬ ordinaryExParteNoticeDeadline verified True False 5 9 := by
  intro h
  exact (by decide : ¬ 9 ≤ 5 + 3) h.2.2.2.2

example : ¬ authorizationReviewDeadline ⟨fun _ => False⟩ True 10 40 := by
  intro h
  exact h.1

end QuebecLaw.TaxAdministration.Provisions001To087
