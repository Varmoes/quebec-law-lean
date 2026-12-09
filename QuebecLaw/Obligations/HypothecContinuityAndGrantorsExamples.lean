import QuebecLaw.Obligations.HypothecContinuityAndGrantors

namespace QuebecLaw.Obligations

example : HypothecOrdinaryAlienationFacts.article2674Attachment
    ⟨true, .universality, true, true, false, false⟩ = .replacementProperty := rfl
example : HypothecOrdinaryAlienationFacts.article2674Attachment
    ⟨true, .certainAndDeterminateProperty, true, true, false, true⟩ =
    .noAttachmentEstablished := rfl
example : HypothecOrdinaryAlienationFacts.article2674Attachment
    ⟨true, .universality, false, false, false, true⟩ = .identifiableMonetaryProceeds := rfl
example : article2675UniversalityHypothecSubsists true false = false := rfl
example : article2676ExcludedFromUniversalityOfClaims .insuranceOnGrantorsOtherProperty =
    true := rfl
example : article2677SubsistenceAndPublication true false = (true, false) := rfl
example : article2677ObjectionBasedOnlyOnHypothecBarred true = true := rfl
example : article2678CourtMayAuthorize true false = false := rfl
example : article2678DebtorCannotWithdraw true = true := rfl
example : article2679Attachment true (some .equalizingSum) =
    some .retainedRightsSubjectToSuccessions := rfl
example : article2679Attachment false (some .equalizingSum) =
    some (.qualifyingPaymentAccordingToRank .equalizingSum) := rfl
example : article2680CollocateAccordingToRank .unliquidated true false = false := rfl
example : article2681ConventionalGrantorEligible false = false := rfl
example : article2682SameRestrictionRequired .conditional = true := rfl
example : article2683PropertyEligible true true false false = true := rfl
example : article2683PropertyEligible false false true false = false := rfl
example : article2683ConsumerFormAndContentRequired true = true := rfl
example : article2684EnterpriseGrantorEligible false = false := rfl
example : article2684_1ExceptionPermitsGrant true true .statutorySecuritiesOrSecurityEntitlements =
    true := rfl
example : article2684_1ExceptionPermitsGrant true false .otherPropertyDesignatedByRegulation =
    false := rfl
example : article2685BillOfLadingHypothecGrantorEligible true = true := rfl
example : article2686FloatingHypothecEligible true false = false := rfl

end QuebecLaw.Obligations
