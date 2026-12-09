import QuebecLaw.LabourStandards.DefinitionsAndScope

namespace QuebecLaw.LabourStandards

example : section1_delivery True True False := ⟨trivial, trivial⟩

example : ¬ section1_deemedCohabitation False True True :=
  fun cohabitation => cohabitation.elim id (fun permanent => permanent.2 trivial)

example : section1_spouses False True True True False := Or.inr (Or.inl ⟨trivial, trivial, trivial⟩)

example : ¬ section1_contractWorkerIncluded ⟨True, False, True⟩ :=
  fun fact => fact.2.1

example : section1_uninterruptedService True False False := Or.inl trivial

example : section1_week 11 18 := rfl

example : section2_crossBorderCoverage True True False True True :=
  ⟨trivial, trivial, Or.inr ⟨trivial, trivial⟩⟩

example : ¬ section3_occasionalOrMutualHelpCareExcluded True True True False :=
  fun excluded => excluded.2.elim (fun occasional => occasional.2 trivial) id

example : section3_occasionalOrMutualHelpCareExcluded True False False True :=
  ⟨trivial, Or.inr trivial⟩

example : section3_constructionStandardRetained (.section79_2 True) := trivial

example : ¬ section3_seniorManagerStandardRetained (.section79_2 True) := id

example : ¬ section3_constructionStandardRetained .section81_20_1 := id

example : section3_seniorManagerStandardRetained .section81_20_1 := trivial

example : section3_1_appliesRegardlessOfSection3 (.section122FirstParagraphSubparagraph 20) :=
  Or.inr ⟨by decide, Nat.le_refl _⟩

example : ¬ section3_1_appliesRegardlessOfSection3 (.section122FirstParagraphSubparagraph 21) :=
  fun applies => applies.elim (by decide : (21 : Nat) ≠ 7)
    (fun interval => (by decide : ¬ 21 ≤ 20) interval.2)

end QuebecLaw.LabourStandards
