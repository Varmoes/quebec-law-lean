import QuebecLaw.ProvincialElections.Provisions491To580

namespace QuebecLaw.ProvincialElections.Provisions491To580

example : ¬ mailEnvelopeMayBeRetainedUnopened True True True :=
  fun h => h.2.2 trivial

example : ¬ mailBallotCountTimingGate True True False :=
  fun h => h.2.2

example : mobileFacilityVotingEligible True True True True True 14 :=
  ⟨trivial, trivial, trivial, trivial, trivial, by decide⟩

example : ¬ mobileFacilityVotingEligible True True True True True 13 :=
  fun h => (by decide : ¬ 14 ≤ 13) h.2.2.2.2.2

example : ¬ ordinaryCampusPollingDay True 9 :=
  fun h => (by decide : [10, 6, 5, 4].contains 9 ≠ true) h.2

example : ¬ domiciliaryVotingEligible True True True True False 14 :=
  fun h => h.2.2.2.2.1

example : ordinaryPollingHoursContain True 570 :=
  ⟨trivial, by decide, by decide⟩

example : ¬ employeeVotingLeaveRequired True True 4 :=
  fun h => (by decide : ¬ 4 < 4) h.2.2

example : ¬ verificationDocumentRecordingBar True True True :=
  fun h => h.2.2 trivial

end QuebecLaw.ProvincialElections.Provisions491To580
