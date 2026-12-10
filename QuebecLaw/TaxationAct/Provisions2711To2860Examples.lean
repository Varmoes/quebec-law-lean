import QuebecLaw.TaxationAct.Provisions2711To2860

namespace QuebecLaw.TaxationAct.Provisions2711To2860

example : usufructGiftPercentage ⟨True⟩ (some 10) (87/100) :=
  ⟨True.intro, by decide⟩

example : usufructGiftPercentage ⟨True⟩ (some 20) (74/100) :=
  ⟨True.intro, by decide⟩

example : usufructGiftPercentage ⟨True⟩ none (61/100) :=
  ⟨True.intro, rfl⟩

example : artGiftDeemedValue ⟨True⟩ 1000 900 900 :=
  ⟨True.intro, by decide⟩

example : ordinaryOptionBenefitDeduction ⟨True⟩ True 800 200 :=
  ⟨True.intro, True.intro, by decide⟩

example : ¬ qualifiedCorporationSection49HalfDeduction ⟨False⟩ True True True 800 400 := by
  intro h
  exact h.1

end QuebecLaw.TaxationAct.Provisions2711To2860
