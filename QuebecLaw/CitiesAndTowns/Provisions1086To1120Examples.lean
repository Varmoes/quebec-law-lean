import QuebecLaw.CitiesAndTowns.Provisions1086To1120

namespace QuebecLaw.CitiesAndTowns.Provisions1086To1120

example : ¬ specialReserveTaxAllowed True True True False True := by
  simp [specialReserveTaxAllowed]
example : ¬ governmentExpropriationApprovalGate True False := by
  simp [governmentExpropriationApprovalGate]
example : ¬ municipalPreemptiveAcquisitionAllowed True True True True := by
  simp [municipalPreemptiveAcquisitionAllowed]
example : ¬ ownerAlienationNoticeCompliant True False True True True False := by
  simp [ownerAlienationNoticeCompliant]
example : ¬ preemptiveIntentTimely True True True 61 := by simp [preemptiveIntentTimely]
example : ¬ preemptiveStudyAccessAllowed True True 47 := by simp [preemptiveStudyAccessAllowed]
example : ¬ transfersWithoutNotarialContract True True True True True 29 := by
  simp [transfersWithoutNotarialContract]
example : taxArrearsOwnershipApplicationEligible True True True True False False False
    1500000 := by simp [taxArrearsOwnershipApplicationEligible]
example : ¬ taxArrearsOwnershipApplicationEligible True True True True True True False
    1500001 := by simp [taxArrearsOwnershipApplicationEligible]
example : ¬ registeredRightRemovalNoticeCompliant True True True 29 := by
  simp [registeredRightRemovalNoticeCompliant]
example : ¬ realRightExtinguishedByOwnershipJudgment True True False True False := by
  simp [realRightExtinguishedByOwnershipJudgment]
example : unpaidTaxpayerIndemnityCents 100 20 5 15 = 60 := by decide

end QuebecLaw.CitiesAndTowns.Provisions1086To1120
