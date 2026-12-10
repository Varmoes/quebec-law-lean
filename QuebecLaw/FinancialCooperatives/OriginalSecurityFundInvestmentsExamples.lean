import QuebecLaw.FinancialCooperatives.OriginalSecurityFundInvestments

namespace QuebecLaw.FinancialCooperatives.OriginalSecurityFundInvestments

example : listedInvestmentEligible1 (.depositCertificate 60) = true := by decide
example : listedInvestmentEligible1 (.depositCertificate 61) = false := by decide
example : listedInvestmentEligible1 (.guaranteedInvestmentCertificate true true) =
    false := by decide
example : listedInvestmentEligible1 (.subordinatedBankDebt true true false) = false := by decide
example : groupCreditUnionSecuritiesWithinCap2 30 100 = true := by decide
example : groupCreditUnionSecuritiesWithinCap2 31 100 = false := by decide
example : sameIssuerSecuritiesWithinCap3 5 100 = true := by decide
example : collectiveExposureWithinCap4 26 100 = false := by decide
example : affiliateRestrictionSatisfied5 .derivative .bank true true = true := by decide
example : affiliateRestrictionSatisfied5 .derivative .bank true false = false := by decide
example : affiliateRestrictionSatisfied5 .hedgeFund .caisseCentraleDesjardins true true =
    false := by decide
example : originalVersionApplies 20010630 true = false := by decide
example : originalVersionApplies 20010701 true = true := by decide

end QuebecLaw.FinancialCooperatives.OriginalSecurityFundInvestments
