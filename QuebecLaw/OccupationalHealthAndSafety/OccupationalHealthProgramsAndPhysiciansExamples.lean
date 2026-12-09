import QuebecLaw.OccupationalHealthAndSafety.OccupationalHealthProgramsAndPhysicians

namespace QuebecLaw.OccupationalHealthAndSafety

example : section107OccupationalHealthProgramPreparationComplies .territory false true = false := rfl
example : section107ProgramMaintenanceComplies true false true = false := rfl
example : section107_1CoreProgramObjectsCovered ⟨true, true, false⟩ = false := rfl
example : section107_2PublicationComplies true = true := rfl
example : section108SpecificationsComply .santeQuebec true true false = false := by decide
example : section108SpecificationsComply .nunavikRegionalBoard true true false = true := by decide
example : section108TerritoryDeemedPartOfRegion true false = false := rfl
example : section109SeparateRegionalReportingRequired .santeQuebec = true := by decide
example : section109_1ServiceOfferComplies .creeBoardOfJamesBay true true false = true := by decide
example : section109_2ServiceContractRequirements .santeQuebec true true true true false =
    false := rfl
example : section110BudgetExpenseAuthorized (.contractedProfessionalTechnicalOrClericalStaff true)
    true = false := rfl
example : section110BudgetExpenseAuthorized .necessaryExpertServices true = true := rfl
example : section111RemunerationComplies true false = false := rfl
example : section117PhysicianMayBeAppointed .creeBoardOfJamesBay true true false = false := rfl
example : section117_1PreventionOrActionPlanCooperationRequired .otherOccupationalHealthProvider
    false true = true := rfl
example : section120UnfavourableDecisionMayBeContested true 60 = true := by decide
example : section120UnfavourableDecisionMayBeContested true 61 = false := by decide
example : section120NoDecisionReferralAvailable true 150 = true := by decide
example : section120NoDecisionReferralAvailable true 151 = false := by decide

end QuebecLaw.OccupationalHealthAndSafety
