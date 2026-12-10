import QuebecLaw.MunicipalTerritory.Provisions161To200

namespace QuebecLaw.MunicipalTerritory.Provisions161To200

example : ¬ annexationBylawAdoptionAllowed True True True False 5 10 := by
  simp [annexationBylawAdoptionAllowed]

example : annexationBylawAdoptionAllowed True True True False 6 10 := by
  simp [annexationBylawAdoptionAllowed]

example : ¬ annexationBylawAdoptionAllowed True True True True 10 10 := by
  simp [annexationBylawAdoptionAllowed]

example : temporaryWardTreatmentEndsAtElectionNumber true = 2 := rfl

example : ¬ ministerialAnnexationStatusNoticeCompliant .noTimelyVote True False := by
  simp [ministerialAnnexationStatusNoticeCompliant]

example : ¬ annexationAfterAffectedApprovalCompliant True False True True False True := by
  simp [annexationAfterAffectedApprovalCompliant]

example : regionalApprovalPresumed True False := by simp [regionalApprovalPresumed]

example : ¬ annexingAmendmentDecisionCompliant True True False 31 := by
  simp [annexingAmendmentDecisionCompliant]

example : ¬ annexationAmendmentProcedureContinues True False := by
  simp [annexationAmendmentProcedureContinues]

example : amendmentObjectionAdmissible True True 30 := by simp [amendmentObjectionAdmissible]

example : ¬ annexationApportionmentConciliationDue True True True True False := by
  simp [annexationApportionmentConciliationDue]

example : ¬ annexationApportionmentConciliationDue True True False False True := by
  simp [annexationApportionmentConciliationDue]

end QuebecLaw.MunicipalTerritory.Provisions161To200
