import QuebecLaw.Obligations.FloatingAndLegalHypothecs

namespace QuebecLaw.Obligations

example : Article2715FloatingFacts.crystallizationTrigger ⟨true, true, true, true⟩ = true := rfl
example : Article2715FloatingFacts.crystallizationTrigger ⟨true, true, true, false⟩ = false := rfl
example : Article2716PublicationFacts.meetsPriorPublicationRequirement ⟨true, false, false, false⟩ =
    true := rfl
example : Article2716PublicationFacts.meetsThirdPersonPublicationRequirements
    ⟨true, true, false, true⟩ = false := rfl
example : Article2716PublicationFacts.meetsThirdPersonPublicationRequirements
    ⟨true, true, true, true⟩ = true := rfl
example : article2717RestrictionBindsBetweenPartiesBeforeCrystallization true = true := rfl
example : Article2718ClaimsNoticeFacts.meetsClaimDebtorPublicationRequirements
    ⟨true, true, false, true⟩ = true := rfl
example : Article2718ClaimsNoticeFacts.meetsClaimDebtorPublicationRequirements
    ⟨true, false, false, true⟩ = false := rfl
example : Article2718ClaimsNoticeFacts.meetsClaimDebtorPublicationRequirements
    ⟨true, true, true, false⟩ = true := rfl

example : article2719PropertyWithinCrystallizedHypothec true
    .afterAcquiredPropertyWithinChargedUniversality = true := rfl
example : article2719PropertyWithinCrystallizedHypothec false
    .rightGrantorRetainedAtCrystallization = false := rfl
example : Article2720EnterpriseTransaction.inopposableToFloatingHypothecHolder
    .enterpriseReorganization = true := rfl

example : article2721MayTakePossessionToAdminister true true = true := rfl
example : article2721HasPreferenceToAdminister true true true = true := rfl
example : article2721HasPreferenceToAdminister true true false = false := rfl
example : article2722OtherHoldersMayRegisterCrystallizationNotices true true = true := rfl
example : article2722OtherHoldersMayRegisterCrystallizationNotices false true = false := rfl
example : article2723MustRequestCancellation true = true := rfl
example : article2723HypothecEffectsAgainSuspended false = false := rfl
example : article2723HypothecEffectsAgainSuspended true = true := rfl

example : Article2724LegalHypothecClaim.syndicateCommonExpenses.canGiveRiseToLegalHypothec =
    true := rfl
example : Article2724LegalHypothecClaim.other.canGiveRiseToLegalHypothec = false := rfl
example : Article2725PublicLegalHypothecFacts.meetsRegistrationRequirements
    ⟨true, true, true, true, false⟩ = true := rfl
example : Article2725PublicLegalHypothecFacts.meetsRegistrationAndServiceRequirements
    ⟨true, true, true, true, false⟩ = false := rfl
example : article2725MayStillEnforceStateFiscalPriorClaim true true = true := rfl

example : article2726ConstructionHypothecExists .subcontractor true true true = true := rfl
example : article2726ConstructionHypothecExists .engineer false true true = false := rfl
example : article2726ConstructionHypothecExists .materialSupplier true true false = false := rfl
example : Article2727ConstructionPreservationFacts.meetsPreservationRequirements
    ⟨false, false, false, false⟩ .initialThirtyDayPeriodOpen = true := rfl
example : Article2727ConstructionPreservationFacts.meetsPreservationRequirements
    ⟨true, true, false, false⟩ .initialPeriodExpiredSixMonthPeriodOpen = true := rfl
example : Article2727ConstructionPreservationFacts.meetsPreservationRequirements
    ⟨false, false, true, true⟩ .sixMonthPeriodExpired = false := rfl
example : Article2727ConstructionPreservationFacts.meetsPreservationRequirements
    ⟨true, true, false, false⟩ .sixMonthPeriodExpired = false := rfl
example : Article2727ConstructionPreservationFacts.meetsPreservationRequirements
    ⟨true, true, false, true⟩ .sixMonthPeriodExpired = true := rfl

example : article2728ContributionWithinSecuredScope true false false = true := rfl
example : article2728ContributionWithinSecuredScope false true false = true := rfl
example : article2728ContributionWithinSecuredScope false false true = true := rfl
example : article2728ContributionWithinSecuredScope false false false = false := rfl
example : article2728SecuredCeiling 301 300 = 300 := by decide
example : Article2729SyndicateNoticeFacts.meetsAcquisitionConditions ⟨true, 30, true, true, true⟩ =
    false := by decide
example : Article2729SyndicateNoticeFacts.meetsAcquisitionConditions ⟨true, 31, true, true, true⟩ =
    true := by decide

example : Article2730JudgmentNoticeFacts.meetsAcquisitionRequirements
    ⟨true, true, true, true, true, true, .ordinary true⟩ = true := rfl
example : Article2730JudgmentNoticeFacts.meetsAcquisitionRequirements
    ⟨true, true, true, true, true, true,
      .immovableAfterFamilyJudgment true true .notarialNoticeSignedByNotary⟩ = true := rfl
example : Article2730JudgmentNoticeFacts.meetsAcquisitionRequirements
    ⟨true, true, true, true, true, true,
      .immovableAfterFamilyJudgment true true .absent⟩ = false := rfl
example : Article2730JudgmentNoticeFacts.meetsAcquisitionRequirements
    ⟨true, true, true, true, true, false, .ordinary true⟩ = false := rfl
example : article2731CourtMayGrantRelief false true (.substituteSecurity true) = true := rfl
example : article2731CourtMayGrantRelief true true .designateChargedProperty = false := rfl
example : article2731CourtMayGrantRelief false true (.substituteSecurity false) = false := rfl
example : article2732RetainsRightToFollow true true false = true := rfl
example : article2732RetainsRightToFollow true true true = false := rfl

end QuebecLaw.Obligations
