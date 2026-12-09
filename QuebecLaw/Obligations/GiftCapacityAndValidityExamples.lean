import QuebecLaw.Obligations.GiftCapacityAndValidity

namespace QuebecLaw.Obligations

example : Article1809Renunciation.rightNotYetAcquired.excludedFromGifts = true := rfl
example : Article1809Renunciation.other.excludedFromGifts = false := rfl

example : article1810GiftPortion 100 35 = 65 := by decide
example : article1810GiftPortion 35 100 = 0 := by decide
example : article1811ChapterAppliesExceptAsToForm true = true := rfl
example : article1812RelianceDamages true 10 20 = some 30 := by decide
example : article1812RelianceDamages false 10 20 = none := rfl
example : article1813ProtectedDonorMayGive false false = false := rfl
example : article1813ProtectedDonorMayGive false true = true := rfl

example : article1814AcceptanceEffect .conceivedChildNotYetBorn .dulyAuthorizedParent false =
    .mayAcceptSubjectToLiveAndViableBirth := rfl
example : article1814AcceptanceEffect .adultUnderTutorship .dulyAuthorizedParent true =
    .unavailableUnderThisRule := rfl
example : article1814AcceptanceEffect .adultUnderProtectionMandate .mandatary false =
    .mayAccept := rfl
example : article1814AcceptanceEffect .adultUnderProtectionMandate .doneeActingAlone true =
    .mayAccept := rfl
example : article1814AcceptanceEffect .minor .doneeActingAlone false =
    .unavailableUnderThisRule := rfl

example : article1816GiftNull false false = true := rfl
example : article1816GiftNull false true = false := rfl
example : article1817GiftWithoutEffect (.qualifyingFacilityRole true) true = false := rfl
example : article1817GiftWithoutEffect (.qualifyingFacilityRole false) true = true := rfl
example : article1817GiftWithoutEffect .fosterFamilyMember true = true := rfl
example : article1817GiftWithoutEffect .fosterFamilyMember false = false := rfl
example : GiftPropertyTime.present.deemedMortisCausaUnderArticle1818 = false := rfl
example : GiftPropertyTime.future.deemedMortisCausaUnderArticle1818 = true := rfl

example : article1819MortisCausaGiftNull false false = true := rfl
example : article1819MortisCausaGiftNull false true = false := rfl
example : (Article1820IllnessGiftFacts.mk true false false true).nullAsMortisCausa = true := rfl
example : (Article1820IllnessGiftFacts.mk true false true true).nullAsMortisCausa = false := rfl
example : (Article1820IllnessGiftFacts.mk true true false false).nullAsMortisCausa = false := rfl

end QuebecLaw.Obligations
