import QuebecLaw.PublicTransitAuthorities.Provisions001To057

namespace QuebecLaw.PublicTransitAuthorities.Provisions001To057

example : ¬ ordinaryBoardSize 10 := by simp [ordinaryBoardSize]
example : montrealBoardComposition 10 7 True True True True := by
  simp [montrealBoardComposition]
example : ¬ montrealBoardComposition 10 7 True True False True := by
  simp [montrealBoardComposition]
example : protectedAbsence True 18 := by simp [protectedAbsence]
example : ¬ protectedAbsence True 19 := by simp [protectedAbsence]
example : ¬ residentAgendaRequestGate True 250 14 := by simp [residentAgendaRequestGate]
example : questionPeriodMinimumGate 35 True := by simp [questionPeriodMinimumGate]
example : ¬ recordingAndReleaseRequired 3 6 := by simp [recordingAndReleaseRequired]
example : recordingAndReleaseRequired 4 6 := by simp [recordingAndReleaseRequired]
example : ¬ facsimileEquivalentSignature True False := by simp [facsimileEquivalentSignature]
example : ordinaryBylawCommencement True False 10 27 (some 27) := by
  unfold ordinaryBylawCommencement
  decide

end QuebecLaw.PublicTransitAuthorities.Provisions001To057
