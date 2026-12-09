import QuebecLaw.IndustrialAccidents.GrossIncomeAndSpecialIndemnities

namespace QuebecLaw.IndustrialAccidents

example : section67ContractAndTipIncome 100 10 true = 110 := rfl
example : section67ContractAndTipIncome 100 10 false = 100 := rfl
example : section67Or68Or72ChooseIncome 100 (some 90) = 100 := by decide
example : section68AlternativeProofSourceQualifies true false = false := rfl
example : section69FormerEmploymentIncome 100 110 true = 110 := rfl
example : section70RecurrenceIncome 95 100 110 false = 100 := by decide
example : section70RecurrenceIncome 95 100 110 true = 110 := by decide
example : section71MultipleJobsIncome (.multipleAffectedJobs 30 20 [25, 60, 10]) = 60 := by decide
example : section71MinimumEmploymentIncomeApplies (.oneAffectedJob 30) = false := rfl
example : section72AlternativeProofSourceQualifies false true = false := rfl
example : section73NewIndemnityWithinCeiling 120 119 = false := by decide
example : section74RegisteredPersonGrossIncome 80 = 80 := rfl
example : section75EquitableBasisPermitted true 90 100 = false := by decide
example : section76HigherBasisAvailable false true = false := rfl
example : section77SpecialSubdivisionApplies .fullTimeStudent true = true := rfl
example : section78SpecialIncomeReplacementAvailable .section12_1 true (.usualEmployment true false) =
    false := rfl
example : section79StudentIncomeReplacementAvailable true false true false = true := rfl
example : section80OrdinaryBasis 17 16 30000 = .weeklyIndemnity 272 := by decide
example : section80OrdinaryBasis 18 16 30000 = .annualGrossIncomeBasis 30000 := by decide
example : section80StudentReviewReplacesSection76 true 20 = false := by decide
example : section80StudentReviewReplacesSection76 true 21 = true := by decide
example : section81MinimumWageBasisApplies .section11Paragraph2_1 false true = false := rfl
example : section81_1MinimumEmploymentIncomeApplies
    .spouseOrOtherDependantsIndemnityOnSection12_1PersonsDeath = true := rfl
example : section82VolunteerUnderEighteenUsesSection80 18 = false := by decide
example : section82VolunteerMinimumWageAnnualBasisAvailable true false = false := rfl

end QuebecLaw.IndustrialAccidents
