import QuebecLaw.GovernmentEmployeesRetirement.Provisions316To420

namespace QuebecLaw.GovernmentEmployeesRetirement.Provisions316To420

example : combinedDefunctBodyCreditCap True True True 15 15 := by
  simp [combinedDefunctBodyCreditCap]

example : ¬ combinedDefunctBodyCreditCap True True True 16 15 := by
  simp [combinedDefunctBodyCreditCap]

example : formerCohabitantsPensionPartition True True True True True 12 50 100 := by
  simp [formerCohabitantsPensionPartition]

example : ¬ formerCohabitantsPensionPartition True True True True True 12 51 100 := by
  simp [formerCohabitantsPensionPartition]

example : pensionDefaultFundShares True true 5 7 12 := by
  simp [pensionDefaultFundShares]

example : pensionDefaultFundShares True false 6 6 12 := by
  simp [pensionDefaultFundShares]

example : annualDedicatedFundTransfer True 100000 224 := by
  simp [annualDedicatedFundTransfer]

example : participationDecisionIrrevocableOrdinaryDate True 150 (some 130) 130 := by
  unfold participationDecisionIrrevocableOrdinaryDate
  decide

example : ¬ improperRefundElectionPeriod True True True 91 := by
  simp [improperRefundElectionPeriod]

example : ¬ pensionDefaultFundShares False true 5 7 12 := by
  simp [pensionDefaultFundShares]

end QuebecLaw.GovernmentEmployeesRetirement.Provisions316To420
