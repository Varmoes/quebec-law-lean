import QuebecLaw.RemuneratedPassengerTransport.Provisions271To323

namespace QuebecLaw.RemuneratedPassengerTransport.Provisions271To323

example : tripDuesCents = 90 := rfl
example : tripDuesPayable True True False False False False :=
  ⟨trivial, trivial, fun h => h.elim id (fun h => h.elim id (fun h => h.elim id id))⟩
example : ¬ tripDuesPayable True True False False False True :=
  fun h => h.2.2 (Or.inr (Or.inr (Or.inr trivial)))
example : ¬ ministerMayRegisterAfterNotice True False False 30 :=
  fun h => (by decide : ¬ 30 < 30) h.2.1
example : ministerMayRegisterAfterNotice True False False 31 :=
  ⟨trivial, by decide, id, id⟩
example : conversionNoticeTimely True True 20200811 := ⟨trivial, trivial, by decide⟩
example : ¬ temporaryDutyExemptionApplies True False 20240902 (some 20240901) :=
  fun h => (by decide : ¬ 20240902 < min 20241010 20240901) h.2.2
example : specifiedAmendmentsHaveEffect 271 20180612 := ⟨Or.inr rfl, by decide⟩

end QuebecLaw.RemuneratedPassengerTransport.Provisions271To323
