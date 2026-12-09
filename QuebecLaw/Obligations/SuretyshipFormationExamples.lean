import QuebecLaw.Obligations.SuretyshipFormation

namespace QuebecLaw.Obligations

example : (SuretyshipContractFacts.mk true true false).meetsArticle2333Definition = false := rfl
example : article2334RecognizedSource .judgment = true := rfl
example : article2335ExpressRequirementMet false = false := rfl
example : article2336EligibleGuaranteedParty .suretyOfPrincipalDebtor = true := rfl
example : article2337DebtorMustReplaceSurety true false true false = true := rfl
example : article2337DebtorMustReplaceSurety true true false false = false := rfl
example : article2338AlternateSecurityPermitted false true = false := rfl
example : article2339CourtDecidesSufficiency true = true := rfl
example : article2340ObligationCanBeGuaranteed (.dischargeableForIncapacity false) = false := rfl
example : article2340ObligationCanBeGuaranteed .purelyNatural = true := rfl
example : article2341AmountAfterReduction 100 150 = 100 := rfl
example : article2341Reducible 100 50 true = true := rfl
example : article2342PartialGuaranteeAllowed true true = true := rfl
example : article2343ContractualLimitsMet false = false := rfl
example : article2344AccessoryCovered .costsOfFirstDemand = true := rfl
example : article2344AccessoryCovered (.otherCosts false) = false := rfl

end QuebecLaw.Obligations
