import QuebecLaw.PublicEducation.Provisions251To300

namespace QuebecLaw.PublicEducation.Provisions251To300

example : ¬ parentRepresentationDesignationComplies True True True False :=
  fun h => h.1

example : ¬ designationOathDutyComplies 31 True False True True True :=
  fun h => (by decide : ¬ 31 ≤ 30) (h.2 ⟨True.intro, False.elim⟩).1

example : ¬ substituteChairAvailable True False True False True False False False True :=
  fun h => h.2.1 True.intro

example : substituteChairAvailable False False True True False False True True True :=
  ⟨True.intro, False.elim, True.intro,
    Or.inr ⟨True.intro, Or.inr ⟨True.intro, True.intro⟩⟩⟩

example : boardHasQuorum 9 5 True := ⟨True.intro, by decide, by decide⟩

example : ¬ boardHasQuorum 10 5 True :=
  fun h => (by decide : ¬ 10 < 2 * 5) h.2.2

example : boardDecisionVotePasses 8 4 True True :=
  ⟨True.intro, by decide, by decide, Or.inr ⟨rfl, True.intro⟩⟩

example : ¬ specialMeetingMayDecideMatter False False True True := by
  intro h
  rcases h.2 with noticed | otherwise
  · exact noticed
  · exact otherwise.1

example : improperlyCalledSpecialMeetingDecisionAbsolutelyNull True True False True :=
  ⟨True.intro, True.intro, True.intro, False.elim⟩

end QuebecLaw.PublicEducation.Provisions251To300
