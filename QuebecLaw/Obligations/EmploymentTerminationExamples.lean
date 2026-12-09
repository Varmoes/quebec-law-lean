import QuebecLaw.Obligations.EmploymentTermination

namespace QuebecLaw.Obligations

example : Article2093DeathEvent.employeeDied.terminatesEmploymentContract = true := rfl
example : Article2093DeathEvent.terminatesEmploymentContract (.employerDied false) = false := rfl
example : Article2093DeathEvent.terminatesEmploymentContract (.employerDied true) = true := rfl

example : article2094AllowsResiliationWithoutPriorNotice true true = true := rfl
example : article2094AllowsResiliationWithoutPriorNotice true false = false := rfl
example : article2094AllowsResiliationWithoutPriorNotice false true = false := rfl

example : article2095BarsEmployerInvokingNonCompete true false = true := rfl
example : article2095BarsEmployerInvokingNonCompete false true = true := rfl
example : article2095BarsEmployerInvokingNonCompete false false = false := rfl

example : article2096EmploymentCertificateRequired true true = true := rfl
example : article2096EmploymentCertificateRequired true false = false := rfl
example : article2096EmploymentCertificateRequired false true = false := rfl
example : Article2096EmploymentCertificateFacts.complies ⟨true, true, true, false⟩ = true := rfl
example : Article2096EmploymentCertificateFacts.complies ⟨true, true, true, true⟩ = false := rfl
example : Article2096EmploymentCertificateFacts.complies ⟨true, false, true, false⟩ = false := rfl

example : Article2097EnterpriseEvent.alienation.effect = .doesNotTerminateAndBindsSuccessor :=
  rfl
example : Article2097EnterpriseEvent.changeInLegalStructure.effect =
    .doesNotTerminateAndBindsSuccessor := rfl
example : Article2097EnterpriseEvent.other.effect = .noConclusionUnderArticle2097 := rfl

end QuebecLaw.Obligations
