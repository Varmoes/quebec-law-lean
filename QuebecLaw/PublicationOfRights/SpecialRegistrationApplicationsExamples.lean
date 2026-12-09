import QuebecLaw.PublicationOfRights.SpecialRegistrationApplications

namespace QuebecLaw.PublicationOfRights

example : article3000LandPublicationRequired true .saleUnderJudicialAuthority = true := rfl
example : article3000SaleActCopyBarred true false = true := rfl
example : PropertyTaxAuctionListFacts.article3001ListMeetsRequirements
    ⟨true, true, true, true⟩ 10 = true := rfl
example : PropertyTaxAuctionListFacts.article3001ListMeetsRequirements
    ⟨true, true, true, true⟩ 11 = false := rfl
example : article3002ApplicationBarredForLackOfFinality .recognizeImmovableOwnership false =
    true := rfl
example : article3003RequiredRegister false = .registerOfPersonalAndMovableRealRights := rfl
example : HypothecTransferDeliveryFacts.article3003FormalitiesMet
    ⟨true, true, true, true, true, false⟩ = false := rfl
example : HypothecTransferDeliveryFacts.article3003FormalitiesMet
    ⟨true, true, false, false, true, false⟩ = true := rfl
example : article3003InopposableToSubsequentAssignee false true = true := rfl
example : article3004Filing false = .presentNoticeStatingCausesOfSubrogation := rfl
example : article3004_1SeparateApplicationsRequired 2 false false = true := rfl
example : article3004_1SeparateApplicationsRequired 2 false true = false := rfl
example : DissolvedCorporationClaimsNoticeFacts.article3004_2MeetsRequirements
    ⟨true, true, true, true, false⟩ = false := rfl
example : article3005MayAddOmittedDetail .advocate .geographicOrPlaneRectangularCoordinates =
    false := rfl
example : article3005MayAddOmittedDetail .advocate .municipalityOrRegistrationDivisionName =
    true := rfl
example : article3006RequiredDocumentsMeetTranslationRule true false false = false := rfl
example : article3006_1PresentationRecordComplete true true false = false := rfl
example : article3006_1ApplicationTakesPrecedence .registerRight .strikeOrReduceEarlierEntry
    2 1 = true := rfl
example : article3006_1ApplicationTakesPrecedence .registerRight .registerRight 2 1 =
    false := rfl

end QuebecLaw.PublicationOfRights
