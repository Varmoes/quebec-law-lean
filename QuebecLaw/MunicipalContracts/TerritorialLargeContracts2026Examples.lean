import QuebecLaw.MunicipalContracts.TerritorialLargeContracts2026

open QuebecLaw.MunicipalContracts.TerritorialLargeContracts2026

example : ¬ inForceFromCommencement 20260331 ∧ inForceFromCommencement 20260401 := by
  unfold inForceFromCommencement commencementDate
  decide

example : governmentAuthorizationRequired 20260401 2000000000 (some .section9) False ∧
    ¬ governmentAuthorizationRequired 20260401 1999999999 (some .section9) False := by
  unfold governmentAuthorizationRequired inForceFromCommencement commencementDate
    authorizationThresholdCents
  decide

example : ¬ governmentAuthorizationRequired 20260401 2000000000 (some .section7ForSection6Paragraph2b)
    True := by
  unfold governmentAuthorizationRequired inForceFromCommencement commencementDate
    authorizationThresholdCents
  decide

example : ¬ governmentAuthorizationRequired 20260401 3000000000 none False := by
  unfold governmentAuthorizationRequired inForceFromCommencement commencementDate
    authorizationThresholdCents
  decide

example : ¬ governmentAuthorizationShowingMet True False ∧
    ¬ awardCompliesWithOrder True False True := by
  unfold governmentAuthorizationShowingMet awardCompliesWithOrder
  decide
