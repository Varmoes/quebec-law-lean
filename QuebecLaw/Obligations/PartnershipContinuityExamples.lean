import QuebecLaw.Obligations.PartnershipContinuity

namespace QuebecLaw.Obligations

example : article2231ContinuationPermitted true false = false := rfl
example : article2232ConcentrationDoesNotDissolve true true 120 = true := rfl
example : article2232ConcentrationDoesNotDissolve true true 121 = false := rfl
example : article2233PartnerPowerRetained true = true := rfl
example : article2233OrdinaryCourseActBinds true true true = true := rfl
example : article2233OrdinaryCourseActBinds true false true = false := rfl
example : article2234ThirdPersonRightsPreserved true true true = true := rfl
example : PartnershipLiquidationRequirement.requiredNoticeFiledUnderLegalPublicityAct ∈
    article2235LiquidationRequirements := by decide
example : article2236HasRequiredPartnerRoles 1 0 = false := rfl
example : LimitedPartnershipRole.specialPartner.article2236MayAdministerAndBind = false := rfl
example : LimitedPartnershipRole.specialPartner.article2236ContributionRequired = true := rfl
example : article2237FinancingCovered .issueNegotiableInstruments = true := rfl
example : article2237ThirdPersonBecomesSpecialPartner true = true := rfl
example : GeneralPartnerRoleRequirement.renderAccountToSpecialPartners ∈
    article2238GeneralPartnerRequirements := by decide
example : article2238RestrictionInopposable true true = true := rfl
example : (LimitedPartnershipRegisterFacts.mk true false true true).article2239MeetsRequirement =
    false := rfl
example : article2240PropertyContributionTimingCovered true .additionalCommonStockContribution =
    true := rfl
example : article2240SpecialPartnerBearsLossRisk true false = true := rfl
example : article2240SpecialPartnerBearsLossRisk true true = false := rfl

end QuebecLaw.Obligations
