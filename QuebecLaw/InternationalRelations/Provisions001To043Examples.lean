import QuebecLaw.InternationalRelations.Provisions001To043

namespace QuebecLaw.InternationalRelations.Provisions001To043

private def verified : Context := ⟨fun _ => True⟩

example : annualActivitiesReportTabledOnTime verified True (.nextSessionOpeningOrResumption 30) := by
  simp [annualActivitiesReportTabledOnTime, reportTriggerTimely, verified]
example : ¬ annualActivitiesReportTabledOnTime verified True (.fiscalYearEnd 7) := by
  simp [annualActivitiesReportTabledOnTime, reportTriggerTimely]
example : ¬ soleSignatureAvailable verified True False True False False := by
  simp [soleSignatureAvailable]
example : soleSignatureAvailable verified True False True True False := by
  simp [soleSignatureAvailable, verified]
example : ¬ importantInternationalAgreementFormalitiesMet verified True True True False False := by
  simp [importantInternationalAgreementFormalitiesMet]
example : importantInternationalAgreementFormalitiesMet verified True True True False True := by
  simp [importantInternationalAgreementFormalitiesMet, verified]
example : ¬ importantCommitmentDebateRequirementsMet verified False 9 120 := by
  simp [importantCommitmentDebateRequirementsMet]
example : importantCommitmentDebateRequirementsMet verified True 9 80 := by
  simp [importantCommitmentDebateRequirementsMet, verified]
example : ¬ urgentCommitmentFollowUpTablingMet verified True True 31 := by
  simp [urgentCommitmentFollowUpTablingMet]
example : coveredLocalEntityForeignAgreementNull verified True True False False := by
  simp [coveredLocalEntityForeignAgreementNull, verified]
example : ¬ qualifiesAsPublicAgency ⟨fun _ => False⟩ True True False False := by
  simp [qualifiesAsPublicAgency]

end QuebecLaw.InternationalRelations.Provisions001To043
