import QuebecLaw.LandUsePlanning.FormerRevitalizationPrograms

namespace QuebecLaw.LandUsePlanning.FormerRevitalizationPrograms

example : formerProgramMayBeAdopted 20230831 True True := by simp [formerProgramMayBeAdopted]
example : ¬ formerProgramMayBeAdopted 20230901 True True := by simp [formerProgramMayBeAdopted]
example : formerProgramRemainsInForce True True False := by simp [formerProgramRemainsInForce]
example : ¬ formerProgramRemainsInForce True True True := by simp [formerProgramRemainsInForce]

end QuebecLaw.LandUsePlanning.FormerRevitalizationPrograms
