import QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050

private def historical : Context :=
  ⟨.historical, True, fun _ => True, fun _ => False⟩

private def presentUnverified : Context :=
  ⟨.present, True, fun _ => True, fun _ => False⟩

private def presentVerified : Context :=
  ⟨.present, True, fun _ => False, fun _ => True⟩

example : ordinaryQuorum historical 7 4 := by
  simp [ordinaryQuorum, Context.sectionApplies, historical]

example : ¬ ordinaryQuorum historical 8 4 := by
  simp [ordinaryQuorum, Context.sectionApplies, historical]

example : ¬ historicClergyVisitor presentUnverified True True := by
  simp [historicClergyVisitor, Context.sectionApplies, presentUnverified]

example : placedChildAdmission presentVerified True True True False := by
  simp [placedChildAdmission, Context.sectionApplies, presentVerified]

example : ¬ placedChildAdmission presentVerified True True True True := by
  simp [placedChildAdmission, Context.sectionApplies, presentVerified]

example : excludedNoticeEndpointDates historical 1 5 3 := by
  simp [excludedNoticeEndpointDates, Context.sectionApplies, historical]

example : ¬ municipalityChangeGrantTiming historical 14 := by
  simp [municipalityChangeGrantTiming, Context.sectionApplies, historical]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050
