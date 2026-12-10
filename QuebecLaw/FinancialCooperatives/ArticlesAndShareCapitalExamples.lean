import QuebecLaw.FinancialCooperatives.ArticlesAndShareCapital

namespace QuebecLaw.FinancialCooperatives.ArticlesAndShareCapital

example : federationApprovalRequired38 .english true true true = false := by decide
example : nameConsentRequired41 .french true false true = true := by decide
example : issuanceAttested49 false true = true := by decide
example : qualifyingIssueSufficient50 true true true false = false := by decide
example : seriesResolutionSufficient56 .english true false false = true := by decide
example : seriesResolutionSufficient56 .french true false false = false := by decide
example : relativeShareRank60 true .capital = relativeShareRank60 true .investment := rfl
example : relativeShareRank60 false .capital = relativeShareRank60 false .qualifying := rfl
example : networkPurchaseBar61_1 true false (.federation false true) = true := by decide
example : nonNetworkPurchaseBar61_2 true false true = true := by decide
example : interestFundingAllowed62_1 true false false .generalReserve = false := by decide
example : interestFundingAllowed62_1 false true true .surplusEarnings = true := by decide

end QuebecLaw.FinancialCooperatives.ArticlesAndShareCapital
