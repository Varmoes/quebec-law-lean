import QuebecLaw.Obligations.InsuranceContractDocuments

namespace QuebecLaw.Obligations

example : article2398InsuranceContractFormed true = true := rfl
example : (Article2399PolicyParticulars.mk true true true true true true false true).satisfiesWording
    false = true := rfl
example : (Article2399PolicyParticulars.mk true true true true true true false true).satisfiesWording
    true = false := rfl
example : article2400DeliveryRequirementsMet true true false = false := rfl
example : article2400ApplicationPrevails true false = true := rfl
example : article2400ApplicationPrevails true true = false := rfl
example : (Article2401GroupDocuments.mk true true false).distributionRequirementsMet = false := rfl
example : article2401MayExamineAndCopyPolicy true = true := rfl
example : article2401MayChooseDocument true true = true := rfl
example : Article2402Clause.deemedUnwritten (.generalReleaseOfInsurerForViolationOfLaw false) =
    true := rfl
example : Article2402Clause.deemedUnwritten (.generalReleaseOfInsurerForViolationOfLaw true) =
    false := rfl
example : Article2402Clause.deemedUnwritten (.assignmentOfClaimOnLoss true) = true := rfl
example : article2403InsurerBarredForLackOfWriting false true = false := rfl
example : article2404HeadingRequirementMet true false = false := rfl
example : article2405ChangeEvidencedByRider true = true := rfl
example : article2405AdverseChangeWrittenConsentMet false false false = true := rfl
example : article2405AdverseChangeWrittenConsentMet false true false = false := rfl
example : article2405AdverseChangeWrittenConsentMet true false true = true := rfl
example : article2405RenewalAcceptancePresumed true true 29 = false := rfl
example : article2405RenewalAcceptancePresumed true true 30 = true := rfl
example : article2405RenewalAcceptancePresumed true false 30 = false := rfl
example : article2406CopyPrerequisiteMet false = false := rfl
example : Article2407MutualAssociationInstrument.mayBeInvokedAgainstMember (.bylaw false) =
    false := rfl
example : Article2407MutualAssociationInstrument.mayBeInvokedAgainstMember
    .constitutingInstrument = true := rfl
example : article2407EntitledToCurrentArticles true = true := rfl

end QuebecLaw.Obligations
