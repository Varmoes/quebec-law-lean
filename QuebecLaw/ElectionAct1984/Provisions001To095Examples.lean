import QuebecLaw.ElectionAct1984.Provisions001To095

namespace QuebecLaw.ElectionAct1984.Provisions001To095

private def historical : Context := ⟨19860101, True, fun _ => True, fun _ => False⟩
private def unverifiedAfterReplacement : Context := ⟨19890424, True, fun _ => True, fun _ => False⟩
private def verifiedSaving : Context := ⟨19890424, True, fun _ => True, fun p => p = "60.1"⟩

example : chiefAppointment historical 9 6 True True True := by
  simp [chiefAppointment, Context.sectionApplies, historical]

example : ¬ chiefAppointment historical 9 5 True True True := by
  simp [chiefAppointment, Context.sectionApplies, historical]

example : ¬ advisoryBoardQuorum historical 8 4 True := by
  simp [advisoryBoardQuorum, Context.sectionApplies, historical]

example : ¬ advisoryBoardQuorum historical 8 5 False := by
  simp [advisoryBoardQuorum, Context.sectionApplies, historical]

example : qualifiedHistoricalElector historical 18 12 True False False False False := by
  simp [qualifiedHistoricalElector, Context.sectionApplies, historical]

example : ¬ ordinarySubdivisionSize historical 301 := by
  simp [ordinarySubdivisionSize, Context.sectionApplies, historical]

example : ¬ ordinarySubdivisionSize unverifiedAfterReplacement 300 := by
  simp [ordinarySubdivisionSize, Context.sectionApplies, unverifiedAfterReplacement]

example : ordinarySubdivisionSize verifiedSaving 300 := by
  simp [ordinarySubdivisionSize, Context.sectionApplies, verifiedSaving]

example : ¬ chiefTerm verifiedSaving 7 := by
  simp [chiefTerm, Context.sectionApplies, verifiedSaving]

example : ¬ enumerationRegistrationRequest historical True False False True := by
  simp [enumerationRegistrationRequest, Context.sectionApplies, historical]

end QuebecLaw.ElectionAct1984.Provisions001To095
