import QuebecLaw.PublicDigitalTransformation.Provisions001To013

namespace QuebecLaw.PublicDigitalTransformation.Provisions001To013

example : designationOrderCommencement True 30 none 30 := by
  simp [designationOrderCommencement]

example : designationOrderCommencement True 30 (some 32) 32 := by
  simp [designationOrderCommencement]

example : ¬ incompatibleProvisionDisplaced True True False := by
  simp [incompatibleProvisionDisplaced]

example : ¬ externalPrivacyAudit True True False False := by
  simp [externalPrivacyAudit]

example : externalPrivacyAudit True True True False := by
  simp [externalPrivacyAudit]

example : ¬ specialPrivacyRulesForDesignatedUse True True True False True True 16 := by
  simp [specialPrivacyRulesForDesignatedUse]

example : designationOrderDuration True 5 2 := by
  simp [designationOrderDuration]

example : ¬ designationOrderDuration True 5 3 := by
  simp [designationOrderDuration]

example : designationOrderEnd True 50 (some 42) 43 := by
  unfold designationOrderEnd
  decide

example : designationOrderEnd True 50 (some 52) 50 := by
  unfold designationOrderEnd
  decide

example : governmentDesignationPowerDateLimit True 20291010 := by
  simp [governmentDesignationPowerDateLimit]

example : ¬ governmentDesignationPowerDateLimit True 20291011 := by
  simp [governmentDesignationPowerDateLimit]

example : ¬ governmentDesignationPowerDateLimit False 20291010 := by
  simp [governmentDesignationPowerDateLimit]

end QuebecLaw.PublicDigitalTransformation.Provisions001To013
