import QuebecLaw.FireSafety.Provisions135To200

namespace QuebecLaw.FireSafety.Provisions135To200

example : ¬ commissionerBanOverridesAccessRight True True False :=
  fun h => h.1

example : nonpublicReportDisclosureException True False True True :=
  ⟨True.intro, True.intro, Or.inr True.intro⟩

example : ¬ ministerMayOrderDeficiencyCorrection True True False True True True :=
  fun h => h.2.2.2.1

example : ¬ outsideZoneProtectionAgreementAvailable False False True True := by
  intro h
  exact h.2.1.elim id id

example : forestSafetyOrderContraventionFine 50000 True True :=
  ⟨True.intro, True.intro, by decide, by decide⟩

example : subsequentFineBoundsDouble 500 50000 1000 100000 True True :=
  ⟨True.intro, True.intro, rfl, rfl⟩

example : ¬ transitionCoverPlanDutyCanApply False False True :=
  fun h => h.2.elim id id

example : transitionCoverPlanDutyCanApply False True True :=
  ⟨True.intro, Or.inr True.intro⟩

example : incumbentChiefExemptFromFirefighterQualification True True True :=
  ⟨True.intro, True.intro, True.intro⟩

end QuebecLaw.FireSafety.Provisions135To200
