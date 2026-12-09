import QuebecLaw.ProfessionalCode.HistoricalDentalHygienistGovernance

namespace QuebecLaw.ProfessionalCode.HistoricalDentalHygienistGovernance

def sampleMeeting : HistoricalContext := ⟨20170101, True⟩
example : boardQuorumMet sampleMeeting 8 5 := by
  simp [boardQuorumMet, HistoricalContext.applies, sampleMeeting]
example : ¬ annualPublicationNotice sampleMeeting 60 149 True True True := by
  simp [annualPublicationNotice, HistoricalContext.applies, sampleMeeting]
example : ¬ generalAssemblyQuorum ⟨20180329, True⟩ 20 := by
  simp [generalAssemblyQuorum, HistoricalContext.applies]

end QuebecLaw.ProfessionalCode.HistoricalDentalHygienistGovernance
