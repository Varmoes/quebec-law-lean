import QuebecLaw.CourtsOfJustice.ConcurrentDistrictJurisdiction

namespace QuebecLaw.CourtsOfJustice.ConcurrentDistrictJurisdiction

example : concurrentDistrictEntries.length = 32 := by decide

example : districtsForRow 2 = ["Abitibi", "Rouyn-Noranda"] := by decide

example : districtsForRow 33 = [] := by decide

example : ¬ concurrentJurisdictionApplies 2 "Abitibi" True False := by
  simp [concurrentJurisdictionApplies]

end QuebecLaw.CourtsOfJustice.ConcurrentDistrictJurisdiction
