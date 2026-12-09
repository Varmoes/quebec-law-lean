import QuebecLaw.IndustrialAccidents.FinancingReservesAndWageDeclarations

namespace QuebecLaw.IndustrialAccidents.FinancingReservesAndWageDeclarations

example : section281EmployerCollectionRequired true = true := rfl
example : section282FundAsset true = true := rfl
example : section283AccountingComplies true = true := rfl
example : section283FundAssetsIndivisibleForPaymentOfBenefits = true := rfl
example : section284FinancingModeComplies true false = false := rfl
example : section284_1AssessmentComplies false true = false := rfl
example : section284_2AgreementPermitted .both ⟨true, true, true, true, false⟩ = false := rfl
example : section284_2AgreementPermitted .retrospectiveAssessmentAdjustment
    ⟨true, true, true, true, true⟩ = true := rfl
example : section284_2ArbitrationExclusiveUnderAct true = true := rfl
example : section285AnnualReserveValuationComplies true true false = false := rfl
example : section286ActuaryQualified .section314 false true = true := rfl
example : section289SickLeavePortionExcluded 105 = false := rfl
example : section289SickLeavePortionExcluded 106 = true := rfl
example : section289RecognizedWages (section289GrossWages 105000 3000) 98000 = 98000 :=
  by decide
example : section289_1MinimumUnitPayrollShareMet 39 100 = false := rfl
example : section289_1MinimumUnitPayrollShareMet 40 100 = true := rfl
example : section289_1WeeklyRuleApplies false true 40 100 = true := rfl
example : section289_1WeeklyRuleApplies false false 40 100 = false := rfl
example : section289_1CountsAsWholeWorkweek true true = false := rfl
example : section289_1RecognizedWagesForWeek true 2000 1500 = 1500 := rfl
example : section289_1RecognizedWagesForWeek false 2000 1500 = 0 := rfl
example : section290StartOfOperationsNoticeComplies true false = false := rfl
example : section291WageDeclarationComplies true true false false = true := rfl
example : section291WageDeclarationComplies true true true false = false := rfl
example : section295FormUseComplies true false = false := rfl
example : section296RecordkeepingRegulationPermitted .retainSupportingDocuments true = true := rfl
example : section296ProductionComplies (some .sendOriginal) (some .sendCopy) = false := rfl

end QuebecLaw.IndustrialAccidents.FinancingReservesAndWageDeclarations
