import QuebecLaw.Police.SureteScheduleServices

namespace QuebecLaw.Police.SureteScheduleServices

example : candidateEligible .localMunicipality .electedWarden true = false := by decide
example : candidateEligible .regionalCountyMunicipality .electedWarden true = true := by decide
example : committeeCompositionComplies 4 2 true false = true := by decide
example : committeeCompositionComplies 4 2 true true = false := by decide
example : ministerMayDesignateMunicipalMembers false = false := by decide

end QuebecLaw.Police.SureteScheduleServices
