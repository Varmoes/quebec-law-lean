import QuebecLaw.Obligations.PartnershipLiabilityAndMembership

namespace QuebecLaw.Obligations

example : article2219PartnerActBinds true true true = true := rfl
example : article2219PartnerActBinds true false true = false := rfl
example : article2219ContraryStipulationNotOpposable true = true := rfl

example : article2220OwnNameObligationBinds true false = true := rfl
example : article2220OwnNameObligationBinds false true = true := rfl
example : article2220OwnNameObligationBinds false false = false := rfl
example : Article2220DefenseBasis.wouldNotContractIfKnownPartnerActedForPartnership.available =
    true := rfl

example : article2221PartnersLiability true = .solidary := rfl
example : article2221PartnersLiability false = .joint := rfl
example : article2221MaySuePartner false = false := rfl
example : article2221PartnerPropertyAvailableToPartnershipCreditors true false = false := rfl
example : article2221PartnerPropertyAvailableToPartnershipCreditors true true = true := rfl

example : article2222ApparentPartnerMayBeLiable true true = true := rfl
example : article2222ApparentPartnerMayBeLiable true false = false := rfl
example : article2222PartnershipMayBeLiable true true false true = false := rfl
example : article2222PartnershipMayBeLiable true true true true = true := rfl
example : Article2223PartnerDisclosure.silent.subjectToOrdinaryThirdPersonObligations = true := rfl

example : article2224ProhibitedOfferingOrIssue false true = true := rfl
example : article2224Effect true false =
    .contractsOrInstrumentsNullAndPartnersSolidarilyLiable := rfl
example : article2224Effect false false = .noEffectUnderThisArticle := rfl
example : article2224GoodFaithThirdPersonReparationDue true true = true := rfl
example : article2225ProceedingNameAllowed true = true := rfl
example : article2226MembershipCeases (some .homologationOfProtectionMandate) = true := rfl
example : article2226MembershipCeases none = false := rfl

example : Article2226MembershipEndCause.transferOfShare.createsArticle2227ShareValueEntitlement =
    false := rfl
example : Article2226MembershipEndCause.redemptionOfShare.createsArticle2227ShareValueEntitlement =
    true := rfl
example : article2227ValuationMethod false false = .court := rfl
example : article2227ValuationMethod false true = .expertDesignatedByInterestedPersons := rfl
example : article2227ShareValuePaymentDue .death false = false := rfl
example : article2227ShareValuePaymentDue .death true = true := rfl

example : Article2228WithdrawalRegime.withdrawalAllowed
    (.indefiniteTermOrContractuallyReservedRight true) = true := rfl
example : (Article2228WithdrawalRegime.fixedTermDefault false).withdrawalAllowed = false := rfl
example : (Article2228WithdrawalRegime.fixedTermAlternativeUnderContract true).withdrawalAllowed =
    true := rfl

example : article2229MajorityMayExpel true false true = true := rfl
example : article2229MajorityMayExpel false true true = false := rfl
example : article2229CourtWithdrawalResult false false true = .noStatutoryGround := rfl
example : article2229CourtWithdrawalResult true false true = .expelPartnerAtFaultInstead := rfl
example : article2229CourtWithdrawalResult false true false = .authorizeWithdrawal := rfl

example : article2230DissolvedAndProceedsToLiquidation (some .unanimousPartnerConsent) = true := rfl
example : article2230DissolvedAndProceedsToLiquidation none = false := rfl

end QuebecLaw.Obligations
