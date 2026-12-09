import QuebecLaw.AdministrativeJustice.EconomicAffairsSchedule

namespace QuebecLaw.AdministrativeJustice.EconomicAffairsSchedule

example : (⟨"4.1", some "C-11", "204.30", none⟩ : ListedProceeding) ∈ listedProceedings := by
  decide

example : (⟨"6", some "C-24.2", "560", some "2"⟩ : ListedProceeding) ∈ listedProceedings := by
  decide

example : (⟨"6", some "C-24.2", "560", none⟩ : ListedProceeding) ∉ listedProceedings := by
  decide

example : "23" ∈ repealedItems := by decide

end QuebecLaw.AdministrativeJustice.EconomicAffairsSchedule
