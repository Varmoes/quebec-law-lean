import QuebecLaw.VoluntaryRetirementSavings.Provisions001To088

namespace QuebecLaw.VoluntaryRetirementSavings.Provisions001To088

private def applicable : Context := ⟨fun _ => True⟩

example : ¬ registeredPlanCountPermitted applicable 2 := fun h => (by decide : ¬ 2 ≤ 1) h.2

example : administrationAuthorizationGate applicable True False True False :=
  ⟨trivial, trivial, Or.inr (Or.inl trivial)⟩

example : optOutPersonalInformationDestructionTimely applicable 60 :=
  ⟨trivial, by decide⟩

example : ¬ optOutPersonalInformationDestructionTimely applicable 61 :=
  fun h => (by decide : ¬ 61 ≤ 60) h.2

example : ¬ nonInsurerIntermediationRequired applicable True True False :=
  fun h => h.2.2.2

example : eligibleEmployee applicable 18 True True := ⟨trivial, by decide, trivial, trivial⟩

example : ¬ automaticEnrollmentRequired applicable True True True False :=
  fun h => h.2.2.2.1 trivial

example : remittanceTimely applicable 10 11 30 30 :=
  ⟨trivial, by decide, Or.inr ⟨rfl, by decide⟩⟩

example : ¬ remittanceTimely applicable 10 12 1 30 :=
  fun h => h.2.2.elim (by decide : 12 ≠ 10) (fun h' => (by decide : 12 ≠ 11) h'.1)

example : lockedInTransferPermitted applicable False False False False True 55 :=
  ⟨trivial, trivial, Or.inr (Or.inl (by decide))⟩

example : fundWindingUpSubdivisionApplies applicable False True False :=
  ⟨trivial, Or.inr (Or.inl trivial)⟩

example : employerMustSubscribeNextYear applicable 5 False False :=
  ⟨trivial, by decide, not_false, not_false⟩

example : lockedInRefundOnDisabilityAndIncome applicable True True 24000 60000 :=
  ⟨trivial, trivial, trivial, by decide⟩

example : survivorPensionOptionAmountComplies applicable False 1000 600 :=
  ⟨trivial, Or.inr (by decide)⟩

end QuebecLaw.VoluntaryRetirementSavings.Provisions001To088
