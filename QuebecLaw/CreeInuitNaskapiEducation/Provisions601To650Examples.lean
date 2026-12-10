import QuebecLaw.CreeInuitNaskapiEducation.Provisions601To650

namespace QuebecLaw.CreeInuitNaskapiEducation.Provisions601To650

open QuebecLaw.CreeInuitNaskapiEducation.Provisions001To050 (Context)

private def historical : Context :=
  ⟨.historical, True, fun _ => True, fun _ => False⟩

private def presentUnverified : Context :=
  ⟨.present, True, fun _ => True, fun _ => False⟩

example : executiveCommitteeMembership historical 7 30 True True True True := by
  simp [executiveCommitteeMembership, Context.sectionApplies, historical]

example : ¬ executiveCommitteeMembership historical 7 31 True True True True := by
  simp [executiveCommitteeMembership, Context.sectionApplies, historical]

example : ¬ councilOrdinaryMeetingAndDecision historical 8 4 2 True := by
  simp [councilOrdinaryMeetingAndDecision, Context.sectionApplies, historical]

example : historicSchoolTaxApprovalTrigger historical 61 1000 1 400 := by
  simp [historicSchoolTaxApprovalTrigger, Context.sectionApplies, historical]

example : ¬ historicSchoolTaxApprovalTrigger historical 60 1000 1 400 := by
  simp [historicSchoolTaxApprovalTrigger, Context.sectionApplies, historical]

example : historicSchoolTaxApprovalTrigger historical 60 1000 1 399 := by
  simp [historicSchoolTaxApprovalTrigger, Context.sectionApplies, historical]

example : ¬ historicSchoolTaxApprovalTrigger presentUnverified 61 1000 1 399 := by
  simp [historicSchoolTaxApprovalTrigger, Context.sectionApplies, presentUnverified]

example : electorApprovalNextYearsLimit historical True 1985 1987 := by
  simp [electorApprovalNextYearsLimit, Context.sectionApplies, historical]

example : ¬ electorApprovalNextYearsLimit historical True 1985 1988 := by
  simp [electorApprovalNextYearsLimit, Context.sectionApplies, historical]

end QuebecLaw.CreeInuitNaskapiEducation.Provisions601To650
