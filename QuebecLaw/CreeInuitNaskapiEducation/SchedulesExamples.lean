import QuebecLaw.CreeInuitNaskapiEducation.Schedules

namespace QuebecLaw.CreeInuitNaskapiEducation.Schedules

example : ¬ officialOathFormCoreComplies True True True True True False :=
  fun h => h.1

example : specialWrittenNoticeFormCoreComplies True True True True True :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro⟩

example : ¬ collectionRollNoticeFormCoreComplies .english True True True True False True :=
  fun h => h.2.2.2.2.2 rfl

example : collectionRollNoticeFormCoreComplies .french True True True True False True :=
  ⟨True.intro, True.intro, True.intro, True.intro, True.intro,
    fun h => (by decide : ArchiveLanguage.french ≠ .english) h⟩

example : ¬ schoolTaxDemandFormCoreComplies .french True True True True True True True
    True True True True :=
  fun h => (h.2.2.2.2.2.2 True.intro).1 True.intro

example : ¬ repeal1977EditionApplies (.numberedParagraph 16 3) True True True :=
  fun h => h.2.2.2 (Or.inl ⟨rfl, rfl⟩)

example : repeal1977EditionApplies (.numberedParagraph 16 2) True True True := by
  refine ⟨True.intro, True.intro, True.intro, ?_⟩
  unfold excludedFromFirstRepeal
  decide

example : ¬ repeal1977EditionApplies (.wholeSection 455) True True True :=
  fun h => h.2.2.2 (Or.inr (Or.inr ⟨by decide, by decide⟩))

example : repeal1981EditionApplies 792 True True True :=
  ⟨True.intro, True.intro, True.intro, Or.inr (Or.inr rfl)⟩

example : ¬ repeal1981EditionApplies 792 True False True :=
  fun h => h.2.2.1

example : ¬ repeal1985EditionApplies 780 True True True := by
  intro h
  have excluded : ¬ ((766 ≤ 780 ∧ 780 ≤ 779) ∨ (782 ≤ 780 ∧ 780 ≤ 789) ∨
      780 = 791 ∨ 780 = 793 ∨ 780 = 794) := by decide
  exact excluded h.2.2.2

end QuebecLaw.CreeInuitNaskapiEducation.Schedules
