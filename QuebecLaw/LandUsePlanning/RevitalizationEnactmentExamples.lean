import QuebecLaw.LandUsePlanning.RevitalizationEnactment

namespace QuebecLaw.LandUsePlanning.RevitalizationEnactment

example : formerSectionRepealedBeforeRevitalizationEnactment 19960620 := by
  simp [formerSectionRepealedBeforeRevitalizationEnactment, earlierRepealEffectiveDate,
    revitalizationEnactmentEffectiveDate]

example : ¬ revitalizationProgramAuthority87 20230531 True True True := by
  simp [revitalizationProgramAuthority87, revitalizationEnactmentEffectiveDate,
    Provisions271To315.FrenchArchiveRevitalizationProgramAvailable]

example : revitalizationProgramAuthority87 20230601 True True True := by
  simp [revitalizationProgramAuthority87, revitalizationEnactmentEffectiveDate,
    Provisions271To315.FrenchArchiveRevitalizationProgramAvailable]

example : revitalizationProgramAssistance87 True True True 120 := by
  simp [revitalizationProgramAssistance87]

example : ¬ revitalizationProgramAssistance87 True True True 121 := by
  simp [revitalizationProgramAssistance87]

example : ¬ revitalizationProgramAssistance87 True True False 120 := by
  simp [revitalizationProgramAssistance87]

end QuebecLaw.LandUsePlanning.RevitalizationEnactment
