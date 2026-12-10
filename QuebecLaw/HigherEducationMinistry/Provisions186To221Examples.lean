import QuebecLaw.HigherEducationMinistry.Provisions186To221

namespace QuebecLaw.HigherEducationMinistry.Provisions186To221Examples

open QuebecLaw.HigherEducationMinistry.Provisions186To221

example : educationMinistrySectionTransfer True "13.3" 18 :=
  ⟨True.intro, Or.inr (Or.inl ⟨rfl, rfl⟩)⟩

example : economicDevelopmentResearchSectionTransfer True 64 0 42 :=
  ⟨True.intro, by decide⟩

example : economicDevelopmentResearchSectionTransfer True 76 1 56 :=
  ⟨True.intro, by decide⟩

example : economicDevelopmentScienceSectionTransfer True 14 77 :=
  ⟨True.intro, by decide, by decide, rfl⟩

example : ¬ higherEducationReferenceSubstitutionGate True False True True True :=
  fun rule => rule.2.2.1 True.intro

example : privateEducationSingleGuaranteeTransition True True True 20140630 :=
  ⟨True.intro, True.intro, True.intro, by decide, by decide⟩

example : ¬ privateEducationSingleGuaranteeTransition True True True 20140701 :=
  fun rule => (by decide : ¬ 20140701 ≤ 20140630) rule.2.2.2.2

example : ¬ higherEducationTransitionRegulationDateGate True True True True 20140104 :=
  fun rule => (by decide : ¬ 20140105 ≤ 20140104) rule.2.2.2.2

end QuebecLaw.HigherEducationMinistry.Provisions186To221Examples
