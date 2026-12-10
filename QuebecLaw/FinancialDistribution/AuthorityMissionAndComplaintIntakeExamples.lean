import QuebecLaw.FinancialDistribution.AuthorityMissionAndComplaintIntake

namespace QuebecLaw.FinancialDistribution.AuthorityMissionAndComplaintIntake

example : missionIncludesComplianceOversight .independentPartnership = true := rfl
example : ¬ ministerialAdviceRequired True False := And.right
example : section186ComplaintIntakeRequired .certificateHolder = true := rfl
example : certificateComplaintNoticeCompliant True False False := ⟨trivial, id⟩
example : ¬ certificateComplaintNoticeCompliant True True False := fun h => h.2 trivial
example : distributorComplaintIntakeRequired True := trivial
example : requiredDistributorComplaintAction .civil = .examine := rfl
example : ¬ distributorComplaintProceedingsRequired True False := And.right

end QuebecLaw.FinancialDistribution.AuthorityMissionAndComplaintIntake
