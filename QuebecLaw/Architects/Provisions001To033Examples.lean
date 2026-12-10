import QuebecLaw.Architects.Provisions001To033

namespace QuebecLaw.Architects.Provisions001To033

example : ¬ architectUnderAct True True False :=
  fun h => h.1

example : ¬ architectUnderAct True False True :=
  fun h => h.2.2

example : detachedDwellingException 1 2 1199 2 True True :=
  ⟨True.intro, True.intro, by decide, by decide, by decide, by decide⟩

example : ¬ detachedDwellingException 1 2 600 1 True True :=
  fun h => (by decide : ¬ 600 < 600 * 1) h.2.2.2.2.2

example : agriculturalOccupancyException 1 750 1 True False True True :=
  ⟨True.intro, True.intro, by decide, Or.inr ⟨by decide, Or.inr ⟨True.intro, by decide⟩⟩⟩

example : ¬ coveredPlansMayBeUsed True True True False False True := by
  intro h
  rcases h.2.2 with architectCompliance | technologistCompliance
  · exact architectCompliance.2 True.intro
  · exact technologistCompliance

end QuebecLaw.Architects.Provisions001To033
