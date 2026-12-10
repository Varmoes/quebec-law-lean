import QuebecLaw.ProvincialElections.Provisions321To400

namespace QuebecLaw.ProvincialElections.Provisions321To400

example : revisorAppointmentTiming 26 3 := by
  simp [revisorAppointmentTiming]

example : ¬ revisorAppointmentTiming 25 3 := by
  simp [revisorAppointmentTiming]

example : specialRequestTiming 4 840 := by
  simp [specialRequestTiming]

example : ¬ specialRequestTiming 4 841 := by
  simp [specialRequestTiming]

example : ¬ preRemovalWrittenNoticeRequired True False False False True := by
  simp [preRemovalWrittenNoticeRequired]

example : ¬ inApplicableEdition False (ordinaryRevisionRequestTiming 14) := by
  simp [inApplicableEdition]

end QuebecLaw.ProvincialElections.Provisions321To400
