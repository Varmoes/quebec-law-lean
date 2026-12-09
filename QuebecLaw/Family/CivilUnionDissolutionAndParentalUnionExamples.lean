import QuebecLaw.Family.CivilUnionDissolutionAndParentalUnion

namespace QuebecLaw.Family

example : civilUnionNullityMayBeDeclared true true true false true = true := rfl
example : civilUnionNullityHasMarriageNullityEffects = true := rfl
example : civilUnionDissolves .courtJudgment false = false := rfl
example : civilUnionRegimeContinuesUnmodifiedInMarriage .spousesMarryEachOther true = false :=
  rfl
example : CivilUnionNotarialDissolution.meetsArticle521_13
    ⟨true, true, true, false, true, true, true⟩ = false := rfl
example : civilUnionValuationDateWithinWindow .jointDissolutionStep 20 30 30 = true := by decide
example : CivilUnionDissolutionDeclarationContents.complete
    ⟨true, true, true, true, false⟩ = false := rfl
example : civilUnionNotarialActsHaveJudgmentEffects true = true := rfl
example : CivilUnionDissolutionPublication.complies
    ⟨true, true, true, true, false, true⟩ = false := rfl
example : courtMustPronounceCivilUnionDissolution true true = true := rfl
example : childrensCivilUnionAdvantagesSurviveDissolution = true := rfl
example : civilUnionRegimeDissolutionEffectiveEvent .courtJudgment false true =
    some .cessationOfCommunityOfLife := rfl
example : civilUnionGiftLapsesByOperationOfLaw .death .mortisCausaBetweenSpouses = false := rfl
example : courtMayDeferCivilUnionGiftPayment true .interVivos = true := rfl
example : ParentalUnionFormation.forms ⟨false, true, true, true, false, false, false⟩ = true := rfl
example : ParentalUnionFormation.forms ⟨true, true, true, true, false, false, true⟩ = false := rfl
example : parentalUnionPartiesMayDerogate false = false := rfl
example : parentalUnionEnds .marriageOrCivilUnionWithThirdPerson = true := rfl
example : parentalUnionFamilyResidencePresumed false true = false := rfl
example : parentalUnionResidenceProtectionsSubsistAfterCessation 120 = true := by decide
example : parentalUnionResidenceProtectionsSubsistAfterCessation 121 = false := by decide
example : courtMayAuthorizeParentalUnionResidenceActAlone true false true = true := rfl
example : parentalUnionSoleCancellationNoticeMeetsArticle521_26 true 119 = false := by decide
example : parentalUnionSoleCancellationNoticeMeetsArticle521_26 true 120 = true := by decide
example : parentalUnionResidenceAwardApplicationTimely .leaseOfFamilyResidence 120 = true :=
  by decide
example : courtMayAuthorizeTemporaryRetentionOfCommonUseMovables true false = false := rfl

end QuebecLaw.Family
