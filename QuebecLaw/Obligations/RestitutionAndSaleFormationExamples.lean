import QuebecLaw.Obligations.RestitutionAndSaleFormation

namespace QuebecLaw.Obligations

private def goodFaith : RestitutionPartyConduct := ⟨false, false⟩
private def badFaith : RestitutionPartyConduct := ⟨true, false⟩
private def causedRestitution : RestitutionPartyConduct := ⟨false, true⟩
private def values : Article1701PropertyValues := ⟨1000, 600, 1250⟩

example : article1701RestitutionEffect goodFaith .alienation values = .returnValue 600 := by decide
example : article1701RestitutionEffect badFaith .alienation values = .returnValue 1250 := by decide
example : article1701RestitutionEffect causedRestitution .totalLossWithoutSuperiorForce values =
    .returnValue 1250 := by decide
example : article1701RestitutionEffect goodFaith
    (.perishedBySuperiorForce false (.received 300)) values =
    .excusedFromRestitutionButTransferApplicableIndemnity (.received 300) := rfl
example : article1701RestitutionEffect badFaith
    (.perishedBySuperiorForce true .rightNotYetReceived) values =
    .excusedFromRestitutionButTransferApplicableIndemnity .rightNotYetReceived := rfl
example : article1701RestitutionEffect badFaith (.perishedBySuperiorForce false .none) values =
    .returnValue 1250 := by decide

example : article1702PartialLossIndemnityInCents 500 true = 0 := rfl
example : article1702PartialLossIndemnityInCents 500 false = 500 := rfl

example : article1703DisbursementRule goodFaith = .propertyBookGoodFaithPossessorRules := rfl
example : article1703DisbursementRule causedRestitution = .propertyBookBadFaithPossessorRules := rfl

example : article1704Effect goodFaith false false =
    ⟨.restitutionDebtorKeepsFruitsAndRevenuesAndBearsProductionCosts, false⟩ := rfl
example : article1704Effect goodFaith false true =
    ⟨.restitutionDebtorKeepsFruitsAndRevenuesAndBearsProductionCosts, true⟩ := rfl
example : article1704Effect badFaith false false =
    ⟨.returnFruitsAndRevenuesAfterCompensatingProductionCosts, true⟩ := rfl

example : article1705CostAllocation goodFaith goodFaith =
    .borneByPartiesProportionallyWhereApplicable := rfl
example : article1705CostAllocation badFaith goodFaith = .firstPartyAlone := rfl
example : article1705CostAllocation goodFaith causedRestitution = .secondPartyAlone := rfl
example : article1705CostAllocation badFaith causedRestitution =
    .bothMeetFaultOrBadFaithConditionNeedsAssessment := rfl

example : article1706Effect .minor none none = .claimantMustProveRetainedEnrichment := rfl
example : article1706Effect .adultUnderTutorship (some 300) (some .ordinary) =
    .limitedToProvedRetainedEnrichment 300 := rfl
example : article1706Effect .adultUnderProtectionMandate (some 300) (some .gross) =
    .fullRestitutionMayBeRequired := rfl

example : (Article1707Act.alienationByOnerousTitle true).isOpposable = true := rfl
example : (Article1707Act.alienationByOnerousTitle false).isOpposable = false := rfl
example : (Article1707Act.alienationByGratuitousTitle false).isOpposable = false := rfl
example : (Article1707Act.alienationByGratuitousTitle true).isOpposable = true := rfl
example : (Article1707Act.otherAct true).isOpposable = true := rfl

example : article1708MeetsSaleDefinition .ownershipOfProperty true true = true := by decide
example : article1708MeetsSaleDefinition .dismembermentOfOwnership true true = true := by decide
example : article1708MeetsSaleDefinition .otherRightHeldBySeller true false = false := by decide

example : Article1709Role.chargedWithSaleOfAnothersProperty.acquisitionBarred = true := rfl
example : (Article1709Role.administrator false).acquisitionBarred = true := rfl
example : (Article1709Role.administrator true).acquisitionBarred = false := rfl
example : Article1709Role.supervisesAdministration.ownPropertySaleBarred true = true := rfl
example : Article1709Role.supervisesAdministration.ownPropertySaleBarred false = false := rfl
example : (Article1709Role.administrator true).barredFromSeekingAnnulment = true := rfl

example : article1710PromiseEquivalentToSale true true true = true := rfl
example : article1710PromiseEquivalentToSale true true false = false := rfl
example : article1711PresumedPaymentOnAccount true false = true := rfl
example : article1711PresumedPaymentOnAccount true true = false := rfl
example : article1712BeneficiaryMayObtainJudgmentInLieuOfTitle true true = true := rfl
example : article1712BeneficiaryMayObtainJudgmentInLieuOfTitle true false = false := rfl

end QuebecLaw.Obligations
