import QuebecLaw.RealEstateBrokerage.OrganizationAndInspection

namespace QuebecLaw.RealEstateBrokerage.OrganizationAndInspection

example : ¬ boardComposition57 12 3 11 := by simp [boardComposition57]
example : ¬ appointmentEligible58 True True False False False := by simp [appointmentEligible58]
example : vacancyAuthority591 true = .minister := rfl
example : conflictForfeiture60 True True True False := by simp [conflictForfeiture60]
example : registerEntryEffects63 True False = (True, True, True ∧ False) := rfl
example : annualReport68 True True True True 4 := by simp [annualReport68]
example : ¬ reviewAvailable75 True False False := by simp [reviewAvailable75, mayRequireTraining75]
example : ¬ entryPermitted78 True False := by simp [entryPermitted78]
example : ¬ inspectorIdentification79 True True False := by simp [inspectorIdentification79]
example : ¬ adHocSyndicPowers831 True True := by simp [adHocSyndicPowers831]
example : ¬ investigationDecisionNotice85 True True False False := by simp [investigationDecisionNotice85]
example : formerLicenseeComplaintPermitted86 True True True := by simp [formerLicenseeComplaintPermitted86]

end QuebecLaw.RealEstateBrokerage.OrganizationAndInspection
