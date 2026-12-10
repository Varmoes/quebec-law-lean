import QuebecLaw.HistoricalMunicipalElections.Provisions001To048

namespace QuebecLaw.HistoricalMunicipalElections.Provisions001To048

private def historical : Context := ⟨19860601, True, fun _ => True⟩
private def historicalUnverified : Context := ⟨19860601, True, fun _ => False⟩
private def afterRepeal : Context := ⟨19880101, True, fun _ => True⟩

example : optionalDistrictChapterScope historical 1000 9 6 True := by
  simp [optionalDistrictChapterScope, Context.sectionApplies, historical]

example : ¬ optionalDistrictChapterScope historical 1000 9 5 True := by
  simp [optionalDistrictChapterScope, Context.sectionApplies, historical]

example : ¬ optionalDistrictChapterScope historical 20000 9 6 True := by
  simp [optionalDistrictChapterScope, Context.sectionApplies, historical]

example : ordinaryElectoralDistrictCount historical 50000 16 := by
  simp [ordinaryElectoralDistrictCount, Context.sectionApplies, historical]

example : ¬ ordinaryElectoralDistrictCount historical 49999 16 := by
  simp [ordinaryElectoralDistrictCount, Context.sectionApplies, historical]

example : electoralDistrictNumericalBalance historical 800 8 115 := by
  simp [electoralDistrictNumericalBalance, Context.sectionApplies, historical]

example : ¬ electoralDistrictNumericalBalance historical 800 8 116 := by
  simp [electoralDistrictNumericalBalance, Context.sectionApplies, historical]

example : ¬ nominationDay historicalUnverified 14 := by
  simp [nominationDay, Context.sectionApplies, historicalUnverified]

example : ¬ nominationDay afterRepeal 14 := by
  simp [nominationDay, Context.sectionApplies, afterRepeal]

end QuebecLaw.HistoricalMunicipalElections.Provisions001To048
