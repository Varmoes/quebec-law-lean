import QuebecLaw.MedicalAct.PerfusionistAuthorization

namespace QuebecLaw.MedicalAct.PerfusionistAuthorization

example : withinRegulationScope True False True True False := by simp [withinRegulationScope]

example : ¬ withinRegulationScope False True True True True := by simp [withinRegulationScope]

example : ¬ studentMeetsFrenchTextGate True True True False := by
  simp [studentMeetsFrenchTextGate]

example : trainingSupervisorQualifies False False True := by simp [trainingSupervisorQualifies]

example : textualEndDate = (2013, 4, 1) := rfl

end QuebecLaw.MedicalAct.PerfusionistAuthorization
