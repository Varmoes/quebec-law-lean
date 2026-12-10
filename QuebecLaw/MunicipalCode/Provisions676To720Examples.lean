import QuebecLaw.MunicipalCode.Provisions676To720

namespace QuebecLaw.MunicipalCode.Provisions676To720

example : countyDelegationResponseTimely 60 True := by
  simp [countyDelegationResponseTimely]

example : ¬ countyDelegationResponseTimely 61 True := by
  simp [countyDelegationResponseTimely]

example : ¬ countyBoundWithoutFurtherFormality True False := by
  simp [countyBoundWithoutFurtherFormality]

example : ¬ capitalExpenditureApportionmentComplies true True True False := by
  simp [capitalExpenditureApportionmentComplies]

example : ¬ delegatedJurisdictionScope True False True := by
  simp [delegatedJurisdictionScope]

example : ¬ subsetCapitalExpenseReimbursementBylaw 21 20 True True True True True True := by
  simp [subsetCapitalExpenseReimbursementBylaw]

end QuebecLaw.MunicipalCode.Provisions676To720
