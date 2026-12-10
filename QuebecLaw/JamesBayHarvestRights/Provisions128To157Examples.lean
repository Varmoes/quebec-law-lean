import QuebecLaw.JamesBayHarvestRights.Provisions128To157

namespace QuebecLaw.JamesBayHarvestRights.Provisions128To157

example : ¬ ProhibitedEquipmentOffenceFineSatisfied True true 1499 := by
  simp [ProhibitedEquipmentOffenceFineSatisfied]

example : UnlicensedOutfittingFineSatisfied True false true 3000 := by
  simp [UnlicensedOutfittingFineSatisfied]

example : ¬ ConfiscationOrderAvailable True True False := by
  simp [ConfiscationOrderAvailable]

end QuebecLaw.JamesBayHarvestRights.Provisions128To157
