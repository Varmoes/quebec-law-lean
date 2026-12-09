import QuebecLaw.IndustrialAccidents.DependantsExpensesAndRevalorization

namespace QuebecLaw.IndustrialAccidents.DependantsExpensesAndRevalorization

example : section102MonthlyIndemnity true true = some 250 := rfl
example : section102MonthlyIndemnity true false = none := rfl
example : section102LumpSumAtMajority true true true = some 9000 := rfl
example : section103ReplacementLumpSum true true true true none = some 50000 := rfl
example : section103ReplacementLumpSum true true true true (some .automobileInsuranceAct) =
    some 9000 := rfl
example : section104LumpSum true true 24 = some 9000 := rfl
example : section104LumpSum true true 25 = none := rfl
example : section105LumpSum true true false 20 none (fun _ => some 20000) = some 20000 := rfl
example : section105LumpSum true true true 20 (some .thisAct) (fun _ => none) =
    some 9000 := rfl
example : section106LumpSum true true 35 38000 = some (.fractionOfAmount 3 4 38000) := rfl
example : section106LumpSum true true 34 38000 = some (.dollars 6000) := rfl
example : section107LumpSum true true true 34 38000 none (fun _ => some 20000) =
    some (.dollars 20000) := rfl
example : section107LumpSum true true true 34 38000 (some .goodCitizenshipAct) (fun _ => none) =
    some (.dollars 6000) := rfl
example : section108LumpSum true 24 100 = some 3000 := rfl
example : section108LumpSum true 25 100 = some 6000 := rfl
example : section108LumpSum true 51 100 = none := rfl
example : section109Payment true 3 = some .spouse := rfl
example : section109Payment false 3 = some (.otherDependants (.fractionOfAmount 1 3 1000)) := rfl
example : section110Payment true false .entitled .deprivedOfParentalAuthority =
    some ⟨49174, 0, 0⟩ := rfl
example : section110Payment true false .deceased .deceased = some ⟨0, 0, 49174⟩ := rfl
example : section110Payment true true .deceased .deceased = some ⟨0, 0, 0⟩ := rfl
example : section111FuneralReimbursement true 5000 = 4599 := rfl
example : section111BodyTransportReimbursable true false true = true := rfl
example : section112ClothingExpensePerAccidentOrYear true true true .requiredProsthesisOrOrthesis
    325 = 300 := rfl
example : section113RepairOrReplacementEligible true true true true true = false := rfl
example : section113MaximumIndemnity (.contactLenses 2) 0 = 120 := rfl
example : section114Deductible .dentalProsthesis = 25 := rfl
example : section114Deductible .clothingDamagedByRequiredProsthesisOrOrthesis = 0 := rfl
example : section115TravelAndLivingExpensesEligible .receiveCare true true false true = true :=
  rfl
example : section115TravelAndLivingExpensesEligible .other true true true true = false := rfl
example : section116RetirementParticipationContinues true false = false := rfl
example : section116CommissionAssumesEmployerShare true true true = false := rfl
example : section117RevalorizationDue .commissionAssessmentUnderSection50Paragraph1 true =
    true := rfl

end QuebecLaw.IndustrialAccidents.DependantsExpensesAndRevalorization
