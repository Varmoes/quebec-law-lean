import QuebecLaw.LabourStandards.TransitionalAndFinalProvisions

namespace QuebecLaw.LabourStandards

example : legacyRegulationOrResolutionContinues true true false = false := by decide
example : legacyOrdinanceHasRegulatoryEffect true true false = true := by decide
example : legacyMinimumWageMatterContinues false true = true := by decide
example : legacyCommissionerMayContributeOnFullTimeSalary true false = false := by decide
example : legacyCollectiveInstrumentContinues (.labourCodeAgreementSignedDaysAfter1980April16 90)
    true false = true := by decide
example : legacyCollectiveInstrumentContinues (.decreeMadeExtendedOrRenewedDaysAfter1980April16 91)
    true false = false := by decide
example : legacyCollectiveInstrumentContinues .decreeInForceOn1980April16 true true =
    false := by decide
example : actAppliesUnder158 true true true false = true := by decide
example : interimClothingIndustryStandardCanApply true true false 41 = true := by decide
example : interimClothingIndustryStandardCanApply true true false 42 = false := by decide
example : caregiverActApplicationUnder158_3 true false true true = false := by decide
example : statutoryLabourStandardsAdministration .chapterIII_1 = .revenue := by decide
example : exercisingLabourStandardsFunctions true .chapterIII_1 = .finance := by decide
example : exercisingLabourStandardsFunctions true .sections84_0_9Through84_0_12 =
    .employmentAndSocialSolidarity := by decide
example : original1979ProvisionRepealedUnderSchedule true true 150 = false := by decide
example : original1979ProvisionRepealedUnderSchedule true true 171 = false := by decide
example : original1979ProvisionRepealedUnderSchedule true true 151 = true := by decide
example : originalSection75RepealedUnderUpdatingSchedule true false = false := by decide

end QuebecLaw.LabourStandards
