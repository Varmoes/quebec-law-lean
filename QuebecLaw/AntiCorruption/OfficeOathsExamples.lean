import QuebecLaw.AntiCorruption.OfficeOaths

namespace QuebecLaw.AntiCorruption.OfficeOaths

example : requiredOathSchedule .associateCommissionerInvestigations = .first := by decide
example : requiredOathSchedule .associateCommissionerAudits = .second := by decide
example : requiredOathSchedule .oversightCommitteeMember = .third := by decide
example : performanceMatchesOath .first true true false = false := by decide
example : performanceMatchesOath .second true true false = true := by decide
example : disclosureConsistentWithOath true false = false := by decide

end QuebecLaw.AntiCorruption.OfficeOaths
