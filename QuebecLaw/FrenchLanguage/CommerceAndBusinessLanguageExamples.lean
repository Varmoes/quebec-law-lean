import QuebecLaw.FrenchLanguage.CommerceAndBusinessLanguage

namespace QuebecLaw.FrenchLanguage

example : CommercialInscriptionFacts.section51RequirementsMet ⟨true, true, false, true⟩ =
    false := rfl
example : section51_1NonFrenchProductTrademarkPermitted true false true false = false := rfl
example : section52PublicCommercialDocumentRequirementsMet true true true false = false := rfl
example : SoftwareLanguageAvailabilityFacts.section52_1RequirementsMet
    ⟨true, true, true, true, true, false⟩ = false := rfl
example : section54ToyOrGameBarredFromQuebecMarket true true false = true := rfl
example : section54_1RegulatoryExceptionApplies true true false = false := rfl
example : section55ContractRegime true true false false = .employmentExcludedFromSection55Regimes :=
  rfl
example : section55NonFrenchOnlyContractOrRelatedDocumentPermitted
    .ordinaryAdhesionFirstParagraph false true = some false := rfl
example : section55NonFrenchOnlyContractOrRelatedDocumentPermitted
    .residualAdhesionOrStandardClausesFifthParagraph false true = some true := rfl
example : section55MayChargeOtherPartyForFrenchDrafting .residualAdhesionOrStandardClausesFifthParagraph =
    some false := rfl
example : section55_1Applies false (.saleExchangeOrPromiseForChieflyResidentialImmovable 4) =
    true := rfl
example : section55_1Applies false (.saleExchangeOrPromiseForChieflyResidentialImmovable 5) =
    false := rfl
example : section56ProductDocumentExceptionAvailable true true false = false := rfl
example : section57CommercialTransactionDocumentRequirementsMet true true false = false := rfl
example : section58RequirementsMet .ordinaryMarkedPredominance true true false = false := rfl
example : section58RequirementsMet .noFrenchPredominanceRequiredByRegulation true true false =
    true := rfl
example : section58_1NonFrenchTrademarkPermitted true false true false = false := rfl
example : section59OutsideSection58 false true false = false := rfl

end QuebecLaw.FrenchLanguage
