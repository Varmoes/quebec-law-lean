import QuebecLaw.AutomobileInsurance.SubrogationAndOverlappingBenefits

namespace QuebecLaw.AutomobileInsurance.SubrogationAndOverlappingBenefits

example : decisionExecutable true false = false := by decide
example : bodilyInjuryActionBarred false true true true = false := by decide
example : privateInsuranceClaimPreserved true = true := rfl
example : foreignExcessRemedyPreserved true false true = false := by decide
example : societeReleasedForObstruction true true true = false := by decide
example : foreignSubrogation true ⟨true, false, true⟩ = true := by decide
example : quebecSubrogationEnforceable true true false ⟨true, true, false⟩ = false := by decide
example : parallelSubrogationRemedy .healthInsuranceBoard true true false = true := by decide
example : industrialBenefitsMustBeClaimed true true = true := by decide
example : mayElectCompensation true false = false := by decide
example : electedAssistanceDisplacesAutoRight true = true := rfl
example : overlapProhibited true true false = false := by decide
example : interimAutoPaymentsContinue true true true false = true := by decide
example : interimAutoPaymentsContinue true true true true = false := by decide
example : agreementCounterparty .industrialAccident = .labourCommission := rfl
example : agreementCounterparty .crimeVictim = .justiceMinister := rfl
example : coordinationAgreementCoversRequiredMatters true true false = false := by decide
example : jointDecisionRequired true false = false := by decide
example : mayContestJointDecision .industrialAccident .goodCitizenship true false = false :=
  by decide
example : mayContestJointDecision .crimeVictim .automobile true true = false := by decide
example : mayContestJointDecision .crimeVictim .goodCitizenship true false = true := by decide

end QuebecLaw.AutomobileInsurance.SubrogationAndOverlappingBenefits
