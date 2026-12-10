import QuebecLaw.Securities.ProspectusAndRescission

namespace QuebecLaw.Securities.ProspectusAndRescission

example : responsiblePreparer true = .issuer := rfl
example : ¬ outsideQuebecProspectusRequired True True False True True := by
  simp [outsideQuebecProspectusRequired]
example : ¬ preFinalActionAllowed True False (.solicit True) := by
  simp [preFinalActionAllowed, PreFinalAction.allowed]
example : ¬ dealerDeliveryRequired True True True False := by simp [dealerDeliveryRequired]
example : ¬ dealerDeliveryCompliant True 3 := by simp [dealerDeliveryCompliant]
example : ¬ unilateralRescissionEffective True True True False 2 := by
  simp [unilateralRescissionEffective]
example : ordinaryMailReceiptPresumed True .rescissionNotice := by
  simp [ordinaryMailReceiptPresumed, MailedDocument.receiptPresumptionApplies]

end QuebecLaw.Securities.ProspectusAndRescission
