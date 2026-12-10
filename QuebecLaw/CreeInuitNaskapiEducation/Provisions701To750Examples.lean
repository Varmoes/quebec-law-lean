import QuebecLaw.CreeInuitNaskapiEducation.Provisions701To750

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions701To750

private def applicable : Applicability := ⟨True⟩

example : ¬ localEmploymentNegotiation applicable True True True := by
  simp [localEmploymentNegotiation, applicable]

example : executiveComposition applicable 4 True True := by
  simp [executiveComposition, applicable]

example : ¬ remoteOrdinaryParticipationGate applicable True True False True := by
  simp [remoteOrdinaryParticipationGate, applicable]

example : ¬ remoteEmergencyMeetingGate applicable True False True True := by
  simp [remoteEmergencyMeetingGate, applicable]

example : ordinaryCommissionerEligibility applicable True True 36 := by
  simp [ordinaryCommissionerEligibility, applicable]

example : ¬ ordinaryElectoralListEligibility applicable True 11 := by
  simp [ordinaryElectoralListEligibility, applicable]

example : ¬ electoralListInformalityInvalidates applicable True False := by
  simp [electoralListInformalityInvalidates, applicable]

example : nominationElectorGroup applicable 3 := by
  simp [nominationElectorGroup, applicable]

example : unopposedElectionResult applicable True 1 := by
  simp [unopposedElectionResult, applicable]

example : pollHoursComply applicable 9 20 True := by
  simp [pollHoursComply, applicable]

example : ¬ pollHoursComply applicable 9 20 False := by
  simp [pollHoursComply, applicable]

example : ¬ rightToVote ⟨False⟩ True True := by
  simp [rightToVote]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions701To750
