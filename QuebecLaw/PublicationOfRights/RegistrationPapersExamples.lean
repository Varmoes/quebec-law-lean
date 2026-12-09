import QuebecLaw.PublicationOfRights.RegistrationPapers

namespace QuebecLaw.PublicationOfRights

private def commonContents : Article2981ApplicationContents :=
  ⟨true, true, true, true, false, false⟩

example : commonContents.complies .land = true := rfl
example : commonContents.complies .personalAndMovableRealRights = false := rfl
example : Article2981ApplicationContents.complies
    ⟨true, true, true, true, true, true⟩ .personalAndMovableRealRights = true := rfl
example : article2981_1DivisionMentionComplies false true = true := rfl
example : article2981_1DivisionMentionComplies false false = false := rfl
example : article2981_1DivisionMentionComplies true false = true := rfl
example : article2981_2ExpiryDateEffect .land .hypothec = .mayFix := rfl
example : article2981_2ExpiryDateEffect .personalAndMovableRealRights .restrictionOnRightToDispose =
    .mustFix := rfl
example : article2981_2ExpiryDateEffect .personalAndMovableRealRights .other = .outsideThisRule :=
  rfl

private def form : Article2982LandApplicationForm := ⟨true, true, true, true, true⟩

example : article2982PresentationComplies true true .authenticExtract form = true := rfl
example : article2982PresentationComplies true true (.notice false) form = false := rfl
example : article2982PresentationComplies true false .actItself form = false := rfl
example : article2982PresentationComplies true true .actItself
    { form with completedBeforePresentation := false } = false := rfl

example : (Article2982_1TransferAttestation.mk .bailiff true true true true true).complies =
    true := rfl
example : (Article2982_1TransferAttestation.mk .notary false true true true true).complies =
    false := rfl
example : (Article2982_1TransferAttestation.mk .other true true true true true).complies =
    false := rfl
example : Article2982_1TransferAttestation.standsInLieuOfSection17Documentation
    ⟨.advocate, true, true, true, true, false⟩ = false := rfl
example : Article2982_1TransferAttestation.standsInLieuOfSection17Documentation
    ⟨.landSurveyor, true, true, true, true, true⟩ = true := rfl

example : article2983PresentationComplies true 1 .noticeUnderDefaultRule = true := rfl
example : article2983PresentationComplies true 1 .alternateAuthorizedByLawOrRegulations =
    true := rfl
example : article2983PresentationComplies true 2 .noticeUnderDefaultRule = false := rfl
example : (Article2984ApplicationFormalities.mk true true true false).complies = false := rfl
example : (Article2984ApplicationFormalities.mk true true true true).complies = true := rfl
example : article2985SummaryAccompanimentComplies true false = false := rfl
example : article2985SummaryAccompanimentComplies false false = true := rfl
example : article2986RightPublishedUnderApplication true false = false := rfl
example : article2986RightPublishedUnderApplication true true = true := rfl
example : article2986DocumentReferenceAllowed true .defineExtentOfRight = true := rfl
example : article2986DocumentReferenceAllowed false .defineSitusOfRight = false := rfl
example : article2986DocumentReferenceAllowed true .other = false := rfl

example : Article2987SummaryDocuments.singleDocument.oneSummaryPermitted = true := rfl
example : (Article2987SummaryDocuments.multipleDocuments true true false).oneSummaryPermitted =
    true := rfl
example : (Article2987SummaryDocuments.multipleDocuments false true false).oneSummaryPermitted =
    false := rfl
example : (Article2987SummaryDocuments.multipleDocuments true false true).oneSummaryPermitted =
    true := rfl

example : article2988NotarialSignatureAttestation true .registrationOfRight =
    some ⟨true, true, true, true⟩ := rfl
example : article2988NotarialSignatureAttestation true .removalOfRight =
    some ⟨true, true, true, true⟩ := rfl
example : article2988NotarialSignatureAttestation true .reductionOfEntry =
    some ⟨true, true, true, true⟩ := rfl
example : article2988NotarialSignatureAttestation false .reductionOfEntry = none := rfl
example : article2989SurveyorSignatureAttestation true = some ⟨true, true, true, true⟩ := rfl
example : article2990IdentityAttestationRequired true false true = true := rfl
example : article2990IdentityAttestationRequired true true true = false := rfl
example : article2990IdentityAttestationRequired true false false = false := rfl

end QuebecLaw.PublicationOfRights
