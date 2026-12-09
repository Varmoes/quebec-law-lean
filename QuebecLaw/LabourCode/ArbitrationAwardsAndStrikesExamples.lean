import QuebecLaw.LabourCode.ArbitrationAwardsAndStrikes

namespace QuebecLaw.LabourCode

example : (grievanceAwardEffects true).appealAvailable = false := by decide
example : (grievanceAwardEffects true).bindsEmployee = true := by decide
example : grievanceAwardFormCompliant true true false = false := by decide
example : grievanceAwardDeadline 10 none (some 7) true = 107 := by decide
example : grievanceAwardDeadline 10 none (some 7) false = 100 := by decide
example : grievanceAwardDeadline 10 (some 95) none false = 95 := by decide
example : tribunalMayOrderGrievanceAwardCompletion true true false = true := by decide
example : tribunalMayOrderGrievanceAwardCompletion false false false = false := by decide
example : grievanceAwardFeeConditionsMet true false = false := by decide
example : grievanceAwardRecordRetentionRequired 2 = false := by decide
example : section102DisagreementCovered true false true = false := by decide
example : section102ImportsArbitrationRules true true = true := by decide
example : section105StrikeProhibited .firefighter false true = true := by decide
example : section105StrikeProhibited .policeOfficer false true = false := by decide
example : section106StrikeProhibited true false = true := by decide
example : section107StrikeProhibited true true false = true := by decide
example : section107StrikeProhibited true true true = false := by decide
example : section108SlowdownConductProhibited true true .encourage = true := by decide
example : section108SlowdownConductProhibited true false .support = false := by decide

end QuebecLaw.LabourCode
