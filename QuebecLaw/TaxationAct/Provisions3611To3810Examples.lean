import QuebecLaw.TaxationAct.Provisions3611To3810

namespace QuebecLaw.TaxationAct.Provisions3611To3810

example : remuneratedHoursQualification True 5001 0 := by
  unfold remuneratedHoursQualification
  decide

example : ¬ remuneratedHoursQualification True 5000 5000 := by
  unfold remuneratedHoursQualification
  decide

example : ¬ remuneratedHoursQualification False 5001 0 := by
  unfold remuneratedHoursQualification
  decide

example : ordinaryCorporateBusinessLimit True True 500000 := by
  unfold ordinaryCorporateBusinessLimit
  decide

example : ¬ partnershipDeemedControlForIncomeMajority True 100 50 := by
  unfold partnershipDeemedControlForIncomeMajority
  decide

example : partnershipDeemedControlForIncomeMajority True 100 51 := by
  unfold partnershipDeemedControlForIncomeMajority
  decide

example : fundDeductionWeightedLimit True 100 100 100 60 := by
  unfold fundDeductionWeightedLimit
  decide

example : ¬ fundDeductionWeightedLimit True 100 100 100 61 := by
  unfold fundDeductionWeightedLimit
  decide

example : labourCreditSecondReceiptBalanceDueDay True true 100 150 150 := by
  unfold labourCreditSecondReceiptBalanceDueDay
  decide

example : labourCreditFirstUnusedPortionOrdering True True True 100 70 30 := by
  unfold labourCreditFirstUnusedPortionOrdering
  decide

end QuebecLaw.TaxationAct.Provisions3611To3810
