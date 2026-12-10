import QuebecLaw.ForestStandards2017.Provisions085To112

namespace QuebecLaw.ForestStandards2017.Provisions085To112

example : ¬ motorizedAccessControlConditions ⟨True⟩ True True True True 100 :=
  fun h => (by decide : ¬ 100 < 100) h.2.2.2.2.1
example : ¬ spawningGroundCrossingWorkProhibited ⟨True⟩ True True False True :=
  fun h => h.2.2.2 trivial
example : peakFlowCalculationsProvidedTimely ⟨True⟩ True True True 48 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩
example : ¬ freeFlowOfFishRequired ⟨False⟩ True False := fun h => h.1
example : fishPassageCulvertAlternativePermitted ⟨True⟩ True False True :=
  ⟨trivial, trivial, Or.inr trivial⟩
example : outsideBankStructureRemovalTimely ⟨True⟩ False True False True :=
  ⟨trivial, Or.inr ⟨trivial, trivial⟩⟩

end QuebecLaw.ForestStandards2017.Provisions085To112
