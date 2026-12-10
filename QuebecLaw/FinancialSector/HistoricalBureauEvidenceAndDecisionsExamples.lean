import QuebecLaw.FinancialSector.HistoricalBureauEvidenceAndDecisions

namespace QuebecLaw.FinancialSector.HistoricalBureauEvidenceAndDecisions

example : ¬ witnessMayTestify False := by simp [witnessMayTestify]
example : ¬ hearsayAdmissible True False := by simp [hearsayAdmissible]
example : ¬ legalNoticeCompliant (.unpublishedStatutoryInstrument False) := by
  simp [legalNoticeCompliant, LegalSource.compliant]
example : ¬ decisionTimely 7 none := by simp [decisionTimely]
example : decisionTimely 7 (some 8) := by simp [decisionTimely]
example : ¬ historicalVersionApplies 20041124 True := by simp [historicalVersionApplies]
example : ¬ historicalVersionApplies 20041125 False := by simp [historicalVersionApplies]

example : ¬ historicalVersionApplies 20230331 True := by simp [historicalVersionApplies]

end QuebecLaw.FinancialSector.HistoricalBureauEvidenceAndDecisions
