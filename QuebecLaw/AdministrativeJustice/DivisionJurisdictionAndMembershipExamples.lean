import QuebecLaw.AdministrativeJustice.DivisionJurisdictionAndMembership

namespace QuebecLaw.AdministrativeJustice

example : divisionForScheduledAdministrativeProceeding .scheduleISection2_1 =
    .socialAffairs := by decide
example : divisionForScheduledAdministrativeProceeding .scheduleIII =
    .territoryAndEnvironment := by decide
example : healthEducationAndRoadSafetyPanel "2.1" false =
    some .advocateOrNotaryAndEducationSpecialist := by decide
example : healthEducationAndRoadSafetyPanel "2.1.1" false = some .singleAdvocateOrNotary :=
  by decide
example : healthEducationAndRoadSafetyPanel "8.1" true = some .advocateOrNotaryAndPhysician :=
  by decide
example : healthEducationAndRoadSafetyPanel "8.1" false = some .singleAdvocateOrNotary :=
  by decide
example : healthEducationAndRoadSafetyPanel "4" false = none := by decide
example : pensionPlanProceedingPanel true false = .singleAdvocateOrNotary := by decide
example : pensionPlanProceedingPanel true true = .advocateOrNotaryAndPhysician := by decide
example : immovablePropertyProceedingPanel true (some 99) 100 =
    .singleAdvocateNotaryOrCharteredAppraiser := by decide
example : immovablePropertyProceedingPanel true (some 100) 100 =
    .advocateOrNotaryAndCharteredAppraiser := by decide
example : immovablePropertyProceedingPanel false (some 99) 100 =
    .advocateOrNotaryAndCharteredAppraiser := by decide
example : socialAffairsDivisionStaffingMinimumsMet 10 4 2 2 = true := by decide
example : socialAffairsDivisionStaffingMinimumsMet 10 3 2 2 = false := by decide
example : administrativeTribunalMemberEligible true 9 = false := by decide

end QuebecLaw.AdministrativeJustice
