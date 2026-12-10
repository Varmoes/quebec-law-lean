import QuebecLaw.Securities.MarketIntegrityAndDesignatedOrganizations

namespace QuebecLaw.Securities.MarketIntegrityAndDesignatedOrganizations

example : courseOfActionAvailable172 true false true = true := by decide
example : inspectionAvailable186_3 false true = false := by decide
example : regulationBar186_5 false true = true := by decide

private def case187 : InsiderTradeFacts187 := ⟨true,true,false,true,true,false,false,false⟩

example : prohibitedTrade187 case187 = true := by decide
example : prohibitedTrade187 {case187 with tradeNecessaryInIssuersBusiness := true} =
    false := by decide
example : extendedRoleCovered189 .french (.otherPersonWithPrivilegedInformation true false) =
    true := by decide
example : extendedRoleCovered189 .english (.otherPersonWithPrivilegedInformation true false) =
    false := by decide
example : prohibitedMaterialOrderConduct191_1 .recommend ⟨true,false,false,true,false,false⟩ =
    true := by decide
example : prohibitedMaterialOrderConduct191_1 .trade ⟨true,false,false,true,false,false⟩ =
    false := by decide
example : prohibitedRegistrationRepresentation192_1 true true false = true := by decide
example : representativeEmploymentOffence195_1 true true false = true := by decide
example : misrepresentationOffence196 .other true = false := by decide

end QuebecLaw.Securities.MarketIntegrityAndDesignatedOrganizations
