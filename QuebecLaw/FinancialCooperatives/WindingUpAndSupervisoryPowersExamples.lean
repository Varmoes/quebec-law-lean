import QuebecLaw.FinancialCooperatives.WindingUpAndSupervisoryPowers

namespace QuebecLaw.FinancialCooperatives.WindingUpAndSupervisoryPowers

example : booksMustBePreserved547_68 false true = true := by decide
example : courtSupervisionApplicationSufficient547_69 true true false false true = true := by decide
example : appraisalObjectMatches549 .french true false = true := by decide
example : appraisalObjectMatches549 .english true false = false := by decide
example : priorAppraisalProcessSufficient550 true true false true = false := by decide
example : qualifiedInspectionRequest557 false 100 500 = true := by decide
example : qualifiedInspectionRequest557 false 50 150 = true := by decide
example : qualifiedInspectionRequest557 false 49 150 = false := by decide
example : retentionTimeSatisfied563 91 false none = false := by decide
example : retentionTimeSatisfied563 61 true (some 60) = false := by decide
example : evidenceException564_2 false true true true false false false = false := by decide
example : separateEntityRequirementAvailable564_5 true true true 199 = false := by decide

end QuebecLaw.FinancialCooperatives.WindingUpAndSupervisoryPowers
