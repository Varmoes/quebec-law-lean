import QuebecLaw.MontrealCharter.Provisions101To150

namespace QuebecLaw.MontrealCharter.Provisions101To150

example : ¬ inspectorGeneralRecourseBarred True True True := by
  simp [inspectorGeneralRecourseBarred]

example : inspectorGeneralOfficialInformationCompulsionBarred True True True := by
  simp [inspectorGeneralOfficialInformationCompulsionBarred]

example : ¬ publicSafetyMeetingCadenceComplies 4 1 := by
  simp [publicSafetyMeetingCadenceComplies]

example : consultationPresidentDesignationComplies 8 12 4 True True := by
  simp [consultationPresidentDesignationComplies, officeTwoThirdsOfVotesCast]

example : ¬ consultationOfficeDisqualified False False True := by
  simp [consultationOfficeDisqualified]

example : ¬ planningProgramAmendmentConsultationRequired True True := by
  simp [planningProgramAmendmentConsultationRequired]

end QuebecLaw.MontrealCharter.Provisions101To150
