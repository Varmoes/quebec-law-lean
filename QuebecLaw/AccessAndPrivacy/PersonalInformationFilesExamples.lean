import QuebecLaw.AccessAndPrivacy.PersonalInformationFiles

namespace QuebecLaw.AccessAndPrivacy.PersonalInformationFiles

example : ¬ individualProcessingExempt True True True .scientificResearch := by
  simp [individualProcessingExempt]

example : section79Disapplies .nationalLibraryAndArchives True [68, 1] := by
  simp [section79Disapplies, sectionInRange, compare, List.compareLex, compareOfLessAndEq]
example : ¬ section79Disapplies .statisticsInstitute True [68, 1] := by
  simp [section79Disapplies, sectionInRange, compare, List.compareLex, compareOfLessAndEq]

example : orderProcedureCompliant True True 15 := by simp [orderProcedureCompliant]
example : ¬ orderProcedureCompliant True True 16 := by simp [orderProcedureCompliant]

example : ¬ section83IndividualAccessAvailable .obtainInformation True True 13 True True := by
  simp [section83IndividualAccessAvailable]
example : section83IndividualAccessAvailable .obtainInformation True True 14 True True := by
  simp [section83IndividualAccessAvailable]

end QuebecLaw.AccessAndPrivacy.PersonalInformationFiles
