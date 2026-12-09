import QuebecLaw.ConstructionLabour.SocialBenefitsAndAssociationFinance

namespace QuebecLaw.ConstructionLabour.SocialBenefitsAndAssociationFinance

example : benefitReviewAvailable true true 60 = true := by decide
example : benefitReviewAvailable true true 61 = false := by decide
example : missingBenefitDecisionApplicationAvailable false true false 1 = false := by decide
example : missingBenefitDecisionApplicationAvailable false true true 60 = true := by decide
example : financialAssurance false 249999 = .noEngagementByReceiptThreshold := by decide
example : financialAssurance false 250000 = .review := by decide
example : financialAssurance false 500000 = .review := by decide
example : financialAssurance false 500001 = .audit := by decide
example : financialAssurance true 0 = .audit := by decide
example : expenseMustBeItemized .representativeOrAffiliatedEmployees 500000 5001 false =
    true := by decide
example : expenseMustBeItemized .representativeOrAffiliatedEmployees 500001 5001 false =
    false := by decide
example : expenseMustBeItemized .unionFederationOrConfederation 0 25001 true = false := by decide
example : memberVoteAuthorizesPublication 10 5 = false := by decide
example : memberVoteAuthorizesPublication 10 6 = true := by decide
example : fundAdministrationComplies true true true = false := by decide
example : trainingUsePermitted true .residential .industrial = false := by decide
example : trainingUsePermitted true .multiSector .civilEngineeringAndRoads = true := by decide
example : employeeMembershipLimitRespected 2 = false := by decide

end QuebecLaw.ConstructionLabour.SocialBenefitsAndAssociationFinance
