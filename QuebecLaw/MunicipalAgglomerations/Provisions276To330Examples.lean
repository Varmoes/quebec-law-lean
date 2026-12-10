import QuebecLaw.MunicipalAgglomerations.Provisions276To330

namespace QuebecLaw.MunicipalAgglomerations.Provisions276To330

example : arterialNetworkIdentificationAllowed False False True := .inr (.inr trivial)
example : ¬ orderMayIdentifyNonlocalMains False True True := fun h => h.1
example : ¬ orderMayAdjustReorganizationBylawProcess False True := fun h => h.1
example : municipalTaxationActChapterReference = "F-2.1" := rfl
example : firstAssessmentRollFiscalYears 2008 = [2008, 2009, 2010] := rfl
example : transitionalCityRollDeemedApplicationYear 2 2006 = some 3 := rfl
example : transitionalCityRollDeemedApplicationYear 3 2007 = some 3 := rfl
example : transitionalCityRollDeemedApplicationYear 2 2007 = none := rfl
example : ¬ equalizationAssessorFormSentTimely True 20060501 :=
  fun h => (by decide : ¬ 20060501 < 20060501) h.2
example : ¬ relatedCouncilMayActInAnticipation True True True 3 6 :=
  fun h => (by decide : ¬ 6 < 2 * 3) h.2.2.2.1
example : ¬ agglomerationCouncilEstablishmentEarliest True False := fun h => h.2
example : sections156_157_160Through162EffectDate = 20031218 := rfl
example : section159EffectDate = 20041111 := rfl

end QuebecLaw.MunicipalAgglomerations.Provisions276To330
