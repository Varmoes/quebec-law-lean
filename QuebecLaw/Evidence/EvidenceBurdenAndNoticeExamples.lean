import QuebecLaw.Evidence.EvidenceBurdenAndNotice

namespace QuebecLaw.Evidence

example : Article2803Claim.assertsRight.personAdvancingClaimMustProveSupportingFacts =
    true := by decide
example : Article2803Claim.allegesModification.personAdvancingClaimMustProveSupportingFacts =
    true := by decide
example : Article2803Claim.allegesExtinction.personAdvancingClaimMustProveSupportingFacts =
    true := by decide

example : article2804EvidenceSufficient .ordinary 51 49 = true := by decide
example : article2804EvidenceSufficient .ordinary 50 50 = false := by decide
example : article2804EvidenceSufficient (.moreConvincingProofRequired false) 51 49 = false := rfl

example : article2805GoodFaithPresumed false = true := rfl
example : article2805GoodFaithPresumed true = false := rfl
example : article2806ProofDispensed true = true := rfl
example : article2806ProofDispensed false = false := rfl

example : (Article2807LawSource.statutoryInstrumentInForceInQuebec true).treatment =
    .judicialNoticeRequired := rfl
example : (Article2807LawSource.statutoryInstrumentInForceInQuebec false).treatment =
    .mustBePleaded := rfl
example : Article2807LawSource.applicableInternationalTreatyOrAgreementNotEmbodiedInLaw.treatment =
    .mustBePleaded := rfl

example : article2808JudicialNoticeRequired true false = false := rfl
example : article2808JudicialNoticeRequired true true = true := rfl

example : article2809Treatment .foreignState true true = ⟨true, true, false⟩ := rfl
example : article2809Treatment .foreignState true false = ⟨true, true, true⟩ := rfl
example : article2809Treatment .otherCanadianProvinceOrTerritory false true =
    ⟨false, false, true⟩ := rfl
example : Article2809ProofMethod.jurisconsultCertificate.expresslyIdentified = true := by decide

example : article2810CourtMayObserveDisputedFacts false true = true := rfl
example : article2810CourtMayObserveDisputedFacts false false = false := rfl
example : article2810CourtMayGoToScene true false false = false := rfl
example : article2810CourtMayGoToScene false true true = true := rfl

example : Article2811EvidenceMethod.testimony.availableUnderArticle2811 true = true := by decide
example : Article2811EvidenceMethod.presumption.availableUnderArticle2811 false = false := by decide
example : Article2811EvidenceMethod.realEvidence.availableUnderArticle2811 true = true := by decide

example : article2812CopyEffect true .publishedByAuthorizedPublisher =
    ⟨true, true⟩ := by decide
example : article2812CopyEffect true .attestedByCompetentPublicOfficer =
    ⟨true, true⟩ := by decide
example : article2812CopyEffect true .other = ⟨false, false⟩ := by decide

end QuebecLaw.Evidence
