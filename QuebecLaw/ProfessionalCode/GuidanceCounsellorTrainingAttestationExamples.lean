import QuebecLaw.ProfessionalCode.GuidanceCounsellorTrainingAttestation

namespace QuebecLaw.ProfessionalCode.GuidanceCounsellorTrainingAttestation

example : attestationRequired False False True False := by simp [attestationRequired]
example : ¬ initialNoticeCompliant .partlyGranted 30 True False := by simp [initialNoticeCompliant]
example : ¬ reviewRequestTimely 31 True := by simp [reviewRequestTimely]
example : hoursForCredits 6 = 270 := by decide
example : practicalThresholdsMet ⟨500, 100, 30, 14, 14⟩ True True (some 14) True := by
  simp [practicalThresholdsMet]
example : ¬ trainerRecognized false .classification True True True := by simp [trainerRecognized]
example : ¬ supervisorRecognized .nurses True False True := by simp [supervisorRecognized]

end QuebecLaw.ProfessionalCode.GuidanceCounsellorTrainingAttestation
