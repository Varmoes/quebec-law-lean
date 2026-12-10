import QuebecLaw.Derivatives.MarketScopeAndRecognition

namespace QuebecLaw.Derivatives.MarketScopeAndRecognition

example : hybridPredominantlySecurityPresumed True True True := ⟨trivial, trivial, trivial⟩

example : ¬ hybridRegulatedUnderThisAct True True := fun covered => covered.2 trivial

example : titlesThreeAndFourExcluded True True False := Or.inl ⟨trivial, trivial⟩

example : ¬ financialSectorTitleOneChapterThreePointOneExcluded True True :=
  fun exempted => exempted.2 trivial

example : entityExemptFromEnumeratedSections True 35 :=
  ⟨trivial, Or.inr ⟨by decide, by decide⟩⟩

example : ¬ entityExemptFromEnumeratedSections True 26 := by
  intro exempted
  rcases exempted.2 with first | second
  · exact (by decide : ¬ 26 ≤ 25) first.2
  · exact (by decide : ¬ 32 ≤ 26) second.1

example : operatingRuleAmendmentCompliant True False False True :=
  ⟨fun _ => trivial, fun noDifficulty => False.elim (noDifficulty trivial)⟩

example : ¬ amendmentDeemedApproved True none 30 := fun approved => approved.1 trivial

example : ¬ provisionalAdverseDecisionCompliant True True True 16 :=
  fun compliant => (by decide : ¬ 16 ≤ 15) compliant.2.2.2

end QuebecLaw.Derivatives.MarketScopeAndRecognition
