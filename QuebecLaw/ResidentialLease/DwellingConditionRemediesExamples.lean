import QuebecLaw.ResidentialLease.DwellingConditionRemedies

namespace QuebecLaw.ResidentialLease

example : article1916Effect false false false false .noEffectiveResponse =
    .dwellingStillUnfit := rfl
example : article1916Effect true false false false .noEffectiveResponse =
    .leaseResiliatedMayRelet := rfl
example : article1916Effect true true false true .noEffectiveResponse =
    .lessorMustNotifyOfFitness := rfl
example : article1916Effect true true true false .noEffectiveResponse = .responseWindowOpen := rfl
example : article1916Effect true true true true .noEffectiveResponse = .leaseResiliatedMayRelet :=
  rfl
example : article1916Effect true true true true .gaveNoticeOfIntentionToReturnInTime =
    .timelyReturnIntention := rfl
example : article1916Effect true true true false .gaveNoticeOfIntentionNotToReturn =
    .leaseResiliatedMayRelet := rfl

example : article1917MayDeclareUnfitness true = true := rfl
example : article1917MayIssueProtectiveOrders false = false := rfl
example : article1917MayAwardPunitiveDamages true true = true := rfl
example : article1917MayAwardPunitiveDamages false true = false := rfl

example : article1918MaySeekPerformanceOrder true true = true := rfl
example : article1918MaySeekPerformanceOrder true false = false := rfl

example : article1919BarsSubstanceUseOrStorage false true true = true := rfl
example : article1919BarsSubstanceUseOrStorage true true true = false := rfl
example : article1919BarsSubstanceUseOrStorage false true false = false := rfl

example : article1920OccupancyStandardMet true true = true := rfl
example : article1920OccupancyStandardMet true false = false := rfl

example : article1921IdentificationRequired true true = true := rfl
example : article1921IdentificationRequired false true = false := rfl

end QuebecLaw.ResidentialLease
