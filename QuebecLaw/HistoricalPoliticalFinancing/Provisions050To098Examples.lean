import QuebecLaw.HistoricalPoliticalFinancing.Provisions050To098

namespace QuebecLaw.HistoricalPoliticalFinancing.Provisions050To098

private def historical : Applicability := ⟨True⟩

example : ¬ independentContributionCollection historical True False False True := by
  simp [independentContributionCollection, historical]

example : independentContributionCollection historical True False True True := by
  simp [independentContributionCollection, historical]

example : ¬ withdrawalForTooFewOfficialCandidates historical True 10 := by
  simp [withdrawalForTooFewOfficialCandidates, historical]

example : annualAllowanceExactProportion historical 100 1 2 1250 := by
  simp [annualAllowanceExactProportion, historical]

example : annualContributionCeiling historical 300000 := by
  simp [annualContributionCeiling, historical]

example : ¬ annualContributionCeiling historical 300001 := by
  simp [annualContributionCeiling, historical]

example : ¬ monetaryContributionPaymentInstrument historical 10001 False := by
  simp [monetaryContributionPaymentInstrument, historical]

example : ¬ unlawfulContributionDisposition historical True false True False := by
  simp [unlawfulContributionDisposition, historical]

example : auditReimbursementAmount historical True 1000000 400000 := by
  simp [auditReimbursementAmount, historical]

example : ¬ auditorDisqualified historical False False := by
  simp [auditorDisqualified, historical]

example : returnDeadlineDuringElection historical True 90 := by
  simp [returnDeadlineDuringElection, historical]

example : ¬ annualContributionCeiling ⟨False⟩ 0 := by
  simp [annualContributionCeiling]

end QuebecLaw.HistoricalPoliticalFinancing.Provisions050To098
