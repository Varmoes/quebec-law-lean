namespace QuebecLaw.RemStatute.Provisions047To093

/-- R-25.02, s. 47. Models scope of exemption for the Fund and the specified partnership. -/
def remMunicipalChargeExemptionApplies (fundOrSpecifiedLimitedPartnership remConstructionOrManagementActivity chargeWithinStatutoryList : Prop) : Prop :=
  fundOrSpecifiedLimitedPartnership ∧ remConstructionOrManagementActivity ∧ chargeWithinStatutoryList

/-- R-25.02, s. 77. Models the $1.283 billion cap and expiry on April 1, 2020. -/
def historicalRemShareSubscriptionFundingAuthorized (dateKey amountDollars : Nat) (verifiedHistoricalApplicability coveredSubscription : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ coveredSubscription ∧ dateKey < 20200401 ∧ amountDollars ≤ 1283000000

/-- R-25.02, s. 77.1. Models the $24.7 million authorization cap. -/
def remShareSubscriptionFundingAuthorized (amountDollars : Nat) (qualifyingWhollyOwnedSubsidiaryShares : Prop) : Prop :=
  qualifyingWhollyOwnedSubsidiaryShares ∧ amountDollars ≤ 24700000

/-- R-25.02, s. 78. Models government permission scope notwithstanding P-41.1. -/
def remNonagriculturalLotAuthorizationAvailable (requiredForRemProject qualifyingSpecifiedLand governmentConditionsMet : Prop) : Prop :=
  requiredForRemProject ∧ qualifyingSpecifiedLand ∧ governmentConditionsMet

/-- R-25.02, s. 79. Models nine entire lots added to the zone. -/
def remWholeLotsAddedToAgriculturalZone : List Nat :=
  [5126417, 5583376, 5583377, 5583378, 5583379, 5583380, 5583381, 5583382, 5583383]

/-- R-25.02, s. 80. Models the exception for the identified line and territory. -/
def deuxMontagnesEnvironmentalReviewExceptionApplies (plannedDeuxMontagnesLineDevelopment withinMontrealMetropolitanCommunity : Prop) : Prop :=
  plannedDeuxMontagnesLineDevelopment ∧ withinMontrealMetropolitanCommunity

/-- R-25.02, s. 81. Models the transfer of the specified reserve benefit. -/
def remReserveTransferredByOperationOfLaw (formerExpropriationActSection75Reserve fundHeldOnSeptember26_2017 eligibleFundSubsidiary : Prop) : Prop :=
  formerExpropriationActSection75Reserve ∧ fundHeldOnSeptember26_2017 ∧ eligibleFundSubsidiary

/-- R-25.02, s. 81.1. Models preservation of the previously applicable version for eligible proceedings. -/
def remExpropriationPriorRulesPreserved (proceedingUnderSection6FirstParagraph noticeServedUnderE25Section9 inProgressOnJune11_2026 : Prop) : Prop :=
  proceedingUnderSection6FirstParagraph ∧ noticeServedUnderE25Section9 ∧ inProgressOnJune11_2026

/-- R-25.02, s. 82. Models interim coverage minimum and deductible ceiling. -/
def interimRemOperatorInsuranceMeetsLimits (firstRegulationNotYetInForce : Prop) (coverageDollars deductibleDollars : Nat) : Prop :=
  firstRegulationNotYetInForce → 100000000 ≤ coverageDollars ∧ deductibleDollars ≤ 5000000

/-- R-25.02, s. 83. Models mandatory ministerial fallback after initial agreement deadline. -/
def historicalMinisterSetsFirstRemAgreementTerms (historicalScopeVerified missedNovember26_2017AgreementDeadline : Prop) : Prop :=
  historicalScopeVerified ∧ missedNovember26_2017AgreementDeadline

/-- R-25.02, s. 83.1. Models the September 12, 2026 deadline. -/
def bridgeBonaventureAgreementAmendmentDeadlineSatisfied (amendedForStationIntegration : Prop) (dateKey : Nat) : Prop :=
  amendedForStationIntegration ∧ dateKey ≤ 20260912

/-- R-25.02, s. 84. Models discretionary fallback enactment. -/
def historicalRemDuesBylawMinisterialFallback (historicalScopeVerified authorityMissedNovember26_2017BylawDeadline : Prop) : Prop :=
  historicalScopeVerified ∧ authorityMissedNovember26_2017BylawDeadline

/-- R-25.02, s. 84.1. Models both authority obligations by September 12, 2026. -/
def bridgeBonaventureDuesActionsTimely (stationZoneIdentified duesBylawAmended : Prop) (dateKey : Nat) : Prop :=
  stationZoneIdentified ∧ duesBylawAmended ∧ dateKey ≤ 20260912

/-- R-25.02, s. 85. Models the three transitional rate multipliers as percentages given verified coverage of the period. -/
def historicalRemDuesRatePercentage (dateKey : Nat) (statutoryPeriodApplies : Bool) : Option Nat :=
  if !statutoryPeriodApplies then none else if dateKey ≤ 20181231 then some 50 else if dateKey ≤ 20191231 then some 65 else if dateKey ≤ 20201231 then some 80 else none

/-- R-25.02, s. 86. Models deemed resiliation from March 27, 2018. -/
def remFundLeaseAndSubleaseResiliated (coveredLeaseOrSublease verifiedCoveredFundImmovable : Prop) (dateKey : Nat) : Prop :=
  coveredLeaseOrSublease ∧ verifiedCoveredFundImmovable ∧ 20180327 ≤ dateKey

/-- R-25.02, s. 87. Models the designated responsible minister. -/
def remStatuteAdministrator : String :=
  "Minister of Transport"

/-- R-25.02, s. 88. Models April 19, 2016 as the effective start of s. 11. -/
def remSection11HasTemporalEffect (dateKey : Nat) : Prop :=
  20160419 ≤ dateKey

end QuebecLaw.RemStatute.Provisions047To093
