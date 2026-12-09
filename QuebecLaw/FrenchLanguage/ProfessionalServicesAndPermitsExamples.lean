import QuebecLaw.FrenchLanguage.ProfessionalServicesAndPermits

namespace QuebecLaw.FrenchLanguage

example : section30FrenchServiceRequired .publicUtilityEnterprise = true := rfl
example : section30_1TranslationCost true false = .legalPersonClientPays := rfl
example : section30_1TranslationCost true true = .noTranslationChargeToRequester := rfl
example : section31FrenchWrittenCommunicationRequired .professionalOrder .legalPerson true true =
    false := rfl
example : section32FrenchOnlyRequired .allOrSomeMembersOrApplicants true = true := rfl
example : section32FrenchOnlyRequired .individualMemberOrApplicant true = false := rfl
example : section33ExemptsSections30And31 false true = false := rfl
example : section34DesignationComplies false = false := rfl
example : section35LanguageRequirementMet ⟨3, false, false, false, false⟩ = true := by decide
example : section35LanguageRequirementMet ⟨2, false, false, false, false⟩ = false := by decide
example : section35LanguageRequirementMet ⟨2, false, false, false, true⟩ = true := by decide
example : section35_1RefusalProhibited true true true false = false := rfl
example : section35_1RefusalProhibited true true true true = true := rfl
example : section35_2OrderMayRequireOfficeCertificate true false = false := rfl
example : section36ProofMayBeGivenBeforeDiploma true false true = false := rfl
example : section37TemporaryPermitException .section187_3_1_1 true true false true = false := rfl
example : section38RenewalAvailable true true true true 2 = true := by decide
example : section38RenewalAvailable true true true true 3 = false := by decide
example : section40RestrictedPracticeInScope true false = false := rfl
example : section40_1AnnualReportMatchesTransmittedCounts true ⟨1, 2, 3⟩ ⟨1, 2, 4⟩ =
    false := by decide
example : section40_2OtherLanguagePermitted .applicantRequestingSection37Permit true (.written false) =
    false := rfl
example : section40_2OtherLanguagePermitted .applicantRequestingSection37Permit true .oral =
    true := rfl
example : section40_2_1PsychotherapistPermitAndHolderIncluded .section30_1 true = true := rfl
example : section40_2_1PsychotherapistPermitAndHolderIncluded .outsideListedScope true = false := rfl
example : section40_3GroupAgreement true true true = false := rfl
example : section40_3Employer false false true = false := rfl

end QuebecLaw.FrenchLanguage
