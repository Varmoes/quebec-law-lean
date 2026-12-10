import QuebecLaw.LongueuilCharter.Provisions083To123

namespace QuebecLaw.LongueuilCharter.Provisions083To123

example : ¬ officeAuditReportTimely 121 True True := by
  simp [officeAuditReportTimely]

example : boroughConsultationMandateApproved 10 15 True True True := by
  simp [boroughConsultationMandateApproved, twoThirdsOfVotesCast]

example : ¬ agglomerationConsultationMandateEffective True True False := by
  simp [agglomerationConsultationMandateEffective]

example : ¬ cityProjectBylawSubjectEligible 25000 False False True False False := by
  simp [cityProjectBylawSubjectEligible]

example : cityProjectBylawSubjectEligible 25001 False False True False False := by
  simp [cityProjectBylawSubjectEligible]

example : socialHousingFundContributionComplies 500 500 True := by
  simp [socialHousingFundContributionComplies]

end QuebecLaw.LongueuilCharter.Provisions083To123
