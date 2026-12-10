import QuebecLaw.JamesBayHarvestRights.Provisions068To097

open QuebecLaw.JamesBayHarvestRights.Provisions068To097

example : ¬ latestEstablishmentFirstRefusalWindow 20241109 ∧
    latestEstablishmentFirstRefusalWindow 20241110 ∧
    ¬ latestEstablishmentFirstRefusalWindow 20291110 := by
  unfold latestEstablishmentFirstRefusalWindow
  unfold QuebecLaw.JamesBayHarvestRights.Renewal2025.withinRenewedPeriod
  unfold QuebecLaw.JamesBayHarvestRights.Renewal2025.renewalBegins
  unfold QuebecLaw.JamesBayHarvestRights.Renewal2025.fifthAnniversary
  decide

example : ¬ tenApplicationGroupCompliance 2 ∧ tenApplicationGroupCompliance 3 := by
  unfold tenApplicationGroupCompliance
  decide

example : transferFirstRefusalClassified 3 2 False False True False ∧
    ¬ transferFirstRefusalClassified 3 1 False False True False := by
  unfold transferFirstRefusalClassified
  decide

example : ¬ cashPaymentComplies 31 True False True := by
  unfold cashPaymentComplies
  decide

example : cancellationContestTimely 30 ∧ ¬ cancellationContestTimely 31 := by
  unfold cancellationContestTimely
  decide

example : ¬ cancellationExecutionSuspended True True := by
  unfold cancellationExecutionSuspended
  decide

example : ¬ historicSchedule7LicenceExemption False True True := by
  unfold historicSchedule7LicenceExemption
  decide
