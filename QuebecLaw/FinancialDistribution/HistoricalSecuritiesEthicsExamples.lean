import QuebecLaw.FinancialDistribution.HistoricalSecuritiesEthics

namespace QuebecLaw.FinancialDistribution.HistoricalSecuritiesEthics

example : retainedApplication 2 .mutualFund True False True := by simp [retainedApplication]
example : ¬ retainedApplication 20 .scholarshipPlan True True True := by simp [retainedApplication]
example : ¬ retainedApplication 21 .mutualFund True False True := by simp [retainedApplication]

example : ¬ loyalty2 ⟨False⟩ True True True := by simp [loyalty2]
example : warningRequired5 ⟨True⟩ True True := by simp [warningRequired5]
example : ¬ warningRequired5 ⟨True⟩ False True := by simp [warningRequired5]
example : disclosureBar8 ⟨True⟩ True False False False := by simp [disclosureBar8]
example : ¬ disclosureBar8 ⟨True⟩ True False False True := by simp [disclosureBar8]
example : ¬ educationRequirement15 ⟨True⟩ False := by simp [educationRequirement15]
example : ¬ privilegedInformationBar17 ⟨False⟩ True True := by simp [privilegedInformationBar17]

end QuebecLaw.FinancialDistribution.HistoricalSecuritiesEthics
