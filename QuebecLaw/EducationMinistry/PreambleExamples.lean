import QuebecLaw.EducationMinistry.Preamble

namespace QuebecLaw.EducationMinistry.Preamble

example : archivedRecitals.length = 4 := rfl

example : preambleRecites .parentalChoiceRespectingChildRights True :=
  ⟨True.intro, by decide⟩

example : ¬ preambleRecites .autonomousInstitutionsAndMeansSubjectToCommonWelfare False :=
  fun h => h.1

end QuebecLaw.EducationMinistry.Preamble
