import QuebecLaw.AutomobileInsurance.HistoricalContributionScope

namespace QuebecLaw.AutomobileInsurance.HistoricalContributionScope

example : historicalApplies True 20120901 := ⟨trivial, by decide, by decide⟩

example : ¬ historicalApplies True 20151001 :=
  fun h => (by decide : ¬ 20151001 < 20151001) h.2.2

example : ¬ historicalApplies False 20140101 := fun h => h.1

example : historicalAmount true 20151001 trailerRegistrationCents = none := rfl

example : annualRetentionExempt True False := Or.inl trivial
example : monthlyVehicleContribution 11743 = (11743, 12) := rfl
example : classOneToFiveScaledCents 1200 2 = 12000000 := rfl
example : motorcycleScaledCents 10000 [.apr, .may] = 96000000 := rfl

example : combinedLicenceScaledCents 1200 (fun points => 10000 * points) 7 [.apr, .may] =
    300000000 := rfl

example : learnerLicenceCents 2012 false true = some 4311 := rfl
example : learnerLicenceCents 2016 false true = none := rfl

end QuebecLaw.AutomobileInsurance.HistoricalContributionScope
