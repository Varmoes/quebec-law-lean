import QuebecLaw.AntiCorruption.CommissionerAndPermanentUnit

namespace QuebecLaw.AntiCorruption

example : ¬ otherEducationalInstitutionFundingThreshold 100 50 := by
  simp [otherEducationalInstitutionFundingThreshold]

example : assemblyTwoThirdsApproved 120 80 := by simp [assemblyTwoThirdsApproved]
example : ¬ assemblyTwoThirdsApproved 120 79 := by simp [assemblyTwoThirdsApproved]

example : commissionerNewApplicationCallRequired 1 True := by
  simp [commissionerNewApplicationCallRequired]

example : ¬ unpaidCommissionerSuspensionAllowed 4 True True True := by
  simp [unpaidCommissionerSuspensionAllowed]

example : ¬ ethicsInquiryPowerAllowed True True True := by simp [ethicsInquiryPowerAllowed]

example : commissionerPaidProvisionalRelief True False True True := by
  simp [commissionerPaidProvisionalRelief]

example : ¬ interimCommissionerAppointment 19 True True := by simp [interimCommissionerAppointment]

example : antiCorruptionOathSchedule .associateAudits = 2 := rfl
example : hasQuebecWidePeaceOfficerStatus .associateInvestigations = true := rfl

example : listedAsPoliceMember .auditsAssociate = false := rfl

example : policeNoticeOfWrongdoingRequired True True := by simp [policeNoticeOfWrongdoingRequired]

end QuebecLaw.AntiCorruption
