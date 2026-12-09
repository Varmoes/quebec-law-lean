import QuebecLaw.LabourCode.PenalProvisions

namespace QuebecLaw.LabourCode

example : section144Offence .tribunalDecisionUnderCode true = true := by decide
example : section144Offence .other true = false := by decide
example : section144Fine .employee = ⟨500, 2500⟩ := by decide
example : section145PartyLiability true false true true true = true := by decide
example : section145PartyLiability true false false true true = false := by decide
example : section146CommonIntentionLiability true false = false := by decide
example : section146_1Offence true true .applicationOfSection110_1 = true := by decide
example : section146_1BaseFine 2 = ⟨10000, 10000⟩ := by decide
example : section146_2Offence .section111_22_8 false true false true = false := by decide
example : section146_2Offence .section111_22_8 true false false true = true := by decide
example : section146_2BaseFine 3 = ⟨3000, 30000⟩ := by decide
example : section147Fine true true = some ⟨5000, 50000⟩ := by decide
example : section148Article10Standing .sections20_1_1Through20_3_4Or47_1Or47_1_1 true false =
    false := by decide
example : section148Article10Standing .sections47_0_1Through47_0_4 true false = true := by decide
example : section149AdjustedFine (section144Fine .employee) 1 = ⟨1000, 5000⟩ := by decide
example : section149AdjustedFine (section146_2BaseFine 2) 3 = ⟨6000, 60000⟩ := by decide

end QuebecLaw.LabourCode
