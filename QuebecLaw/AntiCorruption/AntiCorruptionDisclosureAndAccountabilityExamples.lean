import QuebecLaw.AntiCorruption.AntiCorruptionDisclosureAndAccountability

namespace QuebecLaw.AntiCorruption

example : section19PrescriptionSuspended .suspendAudit true true 20 10 740 (some 20) =
    false := by decide
example : section19PrescriptionSuspended .suspendAudit true true 19 10 740 (some 20) =
    true := by decide
example : section20JudicialProceedingsBarred .authorizedAuditor true false = false := rfl
example : section21RemedyBarred .authorizedAuditor .injunction true true = false := rfl
example : section22ActivityReportingComplies 2 9 = false := by decide
example : section25ReportSubmissionTimely 731 = true := by decide
example : section25ReportSubmissionTimely 801 = false := by decide
example : section25TablingTimely (.fromResumption 30) = true := by decide
example : section25ReportContentsComply .french ⟨true, true, false, true, true, true, true, true⟩ =
    true := rfl
example : section25ReportContentsComply .english ⟨true, true, false, true, true, true, true, true⟩ =
    false := rfl
example : section26MayDiscloseToCommissioner .discloserAskedToCommitWrongdoing true = true := rfl
example : section27OverridesRestriction true .lawyerOrNotaryClientProfessionalSecrecy = false := rfl
example : section29CommissionerMayDeclineAfterExamination true false true = true := rfl
example : section31IdentityCommunicationException false true = false := rfl
example : section32ConductProhibited .disclosure (.threatensReprisal true) = true := rfl
example : section33PresumedReprisal true (.disciplineOrOtherMeasure false) = false := rfl
example : section34ReprisalOffenceFine true .legalPerson true = some (30000, 500000) := rfl
example : section35CommitsSameOffence .helpsByOmission true = true := rfl

end QuebecLaw.AntiCorruption
