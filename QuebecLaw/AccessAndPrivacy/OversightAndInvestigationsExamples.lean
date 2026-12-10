import QuebecLaw.AccessAndPrivacy.OversightAndInvestigations

namespace QuebecLaw.AccessAndPrivacy.OversightAndInvestigations

example : oversightRoleAuthorized .assignedOversightMember = true := rfl
example : commissionOverseesAct .privateSectorPrivacy = true := rfl
example : ¬ healthGuidelineConsultationMet True 14 := by
  unfold healthGuidelineConsultationMet
  decide

example : ¬ inspectorMayEnter True True False := by
  unfold inspectorMayEnter
  decide

example : ¬ reviewerMayExamineSecretFile .confidentialFile True .otherStaff := by
  unfold reviewerMayExamineSecretFile
  decide

example : reviewerMayExamineSecretFile .adoptionFile True .otherStaff := by
  unfold reviewerMayExamineSecretFile
  decide

example : incidentOrderAuthorized True True False True := by
  unfold incidentOrderAuthorized
  decide

example : ¬ inquiryCommissionerPowerAvailable True True True := by
  unfold inquiryCommissionerPowerAvailable
  decide

example : ¬ oversightOrderExecutory True False := by
  unfold oversightOrderExecutory
  decide

end QuebecLaw.AccessAndPrivacy.OversightAndInvestigations
