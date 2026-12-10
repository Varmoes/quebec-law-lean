import QuebecLaw.Cooperatives.MemberBusinessAndRegulatoryFees

open QuebecLaw.Cooperatives.MemberBusinessAndRegulatoryFees

example : memberBusinessThresholdMet 5 10 := by
  simp [memberBusinessThresholdMet]

example : ¬ memberBusinessThresholdMet 4 10 := by
  simp [memberBusinessThresholdMet]

example : businessMetric .housing = .dwellingsInUse := rfl

example : businessMetric .shareholdingWorkersOneEstablishment = .companyEstablishmentRemuneration := rfl

example : ¬ isSubsidiary 50 100 False := by
  simp [isSubsidiary]

example : april2026ApplicationFeeDollars true = 80 := rfl

example : roundIndexedFeeCents 3249 = 3000 := rfl

example : roundIndexedFeeCents 3250 = 3500 := rfl

example : ¬ documentRegistrationComplies True True False := by
  simp [documentRegistrationComplies]
