import QuebecLaw.NursesAct.Regulation15_2

namespace QuebecLaw.NursesAct.Regulation15_2

private def checked (archive : ArchiveText) (label : String) : Context :=
  ⟨fun a s => a = archive ∧ s = label⟩

example : frenchScheduleHours (checked .french2026 "Schedule I") .adult 510 950 :=
  ⟨⟨rfl, rfl⟩, by decide, by decide⟩

example : ¬ frenchScheduleHours (checked .french2026 "Schedule I") .mental 659 950 :=
  fun h => (by decide : ¬ (660 ≤ (659 : Nat))) h.2.1

example : ¬ olderNeonatalScheduleHours
    (checked .frenchTextIn2018EnglishPlaceholder "Schedule I") 3360 510 950 :=
  fun h => (by decide : ¬ (980 ≤ (950 : Nat))) h.2.2.2

example : olderDiplomaTrainingRoute (checked .french2026 "5") .french2026
    True True False True :=
  ⟨⟨rfl, rfl⟩, trivial, trivial⟩

example : ¬ olderDiplomaTrainingRoute
    (checked .frenchTextIn2018EnglishPlaceholder "5") .frenchTextIn2018EnglishPlaceholder
    True True False True :=
  fun h => h.2.2.2

example : writtenReviewRequest (checked .french2026 "12") .french2026 True True 30 :=
  ⟨⟨rfl, rfl⟩, trivial, trivial, by decide⟩

end QuebecLaw.NursesAct.Regulation15_2
