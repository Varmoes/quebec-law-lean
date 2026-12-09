import QuebecLaw.IndustrialAccidents.LegacyBenefitsAndElections

namespace QuebecLaw.IndustrialAccidents

example : formerWorkersCompensationRegulationContinuesUnderAct true true false = true := rfl
example : TransitionalApplicabilityEvent.newActApplies (.classificationOrAssessment 1985) =
    false := by decide
example : legacyPermanentDisabilityBenefitsContinue true true = false := rfl
example : section555IncomeReplacementExcluded false false false 65 = true := by decide
example : section555RecurrentInjuryGrossIncome none 10000 = 10000 := rfl
example : adaptedSection89AppliesToLegacyPermanentDisability true false = false := rfl
example : legacyDeathIndemnityContinues true true false = true := rfl
example : electedDeathIndemnityGrossAnnualIncome 50000 40000 30000 = 40000 := by decide
example : minorChildReceivesSection102Instead true true true = true := rfl
example : adultDependantKeepsMonthlyShareAfterSection559Election true true false = false := rfl
example : legacyDependantSharePercent 75 2 = some 10 := by decide
example : legacyBeneficiaryMayElectMonthlyRecalculation .smoothing 65 true false true =
    false := by decide
example : (legacyRedistributionAmounts 100 2 150).map LegacyRedistributionAmounts.fromAge65 =
    some 50 := by decide
example : legacySmoothingBenefitsFrom65 100 20 2 = 120 := by decide
example : legacySpouseMonthlyBasisForRedistributionOrSmoothing 100 = 55 := by decide
example : dependantEligibleAfterLegacySpouseRedistributionOrSmoothing true false true =
    false := rfl
example : legacyMonthlyBenefitsMustBeRevalorizedUnderFormerSection41 true = true := rfl
example : legacyDependantRecoversUnelectedMonthlyBenefit true true = true := rfl
example : commissionMustSupportInformedLegacyBenefitElection true = true := rfl
example : legacyProgramBenefitMayContinueOrBegin false true true true = true := rfl
example : legacyProgramInterimEffectDecisionMaker true = .commission := rfl
example : legacyProgramInterimEffectDecisionMaker false = .administrativeLabourTribunal := rfl
example : legacyPermanentDisabilityAmountAfterOffset 100 20 = 80 := rfl

end QuebecLaw.IndustrialAccidents
