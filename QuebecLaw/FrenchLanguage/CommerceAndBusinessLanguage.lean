namespace QuebecLaw.FrenchLanguage

structure CommercialInscriptionFacts where
  frenchInscriptionPresent : Bool
  inscriptionAlsoInOtherLanguage : Bool
  otherLanguageNotMoreProminentThanFrench : Bool
  otherLanguageNotAvailableOnMoreFavourableTerms : Bool
  deriving Repr

/-- Applies to covered product inscriptions and accompanying materials, menus and wine lists,
subject to the relevant statutory or regulatory exceptions. -/
def CommercialInscriptionFacts.section51RequirementsMet (facts : CommercialInscriptionFacts) :
    Bool :=
  facts.frenchInscriptionPresent &&
    (!facts.inscriptionAlsoInOtherLanguage ||
      (facts.otherLanguageNotMoreProminentThanFrench &&
        facts.otherLanguageNotAvailableOnMoreFavourableTerms))

/-- A generic term or description included in the trademark must appear in French on
the product or on a medium permanently attached to it. -/
def section51_1NonFrenchProductTrademarkPermitted (registeredTrademark
    correspondingFrenchVersionInRegister containsGenericTermOrProductDescription
    genericTermOrDescriptionInFrenchOnProductOrPermanentMedium : Bool) : Bool :=
  registeredTrademark && !correspondingFrenchVersionInRegister &&
    (!containsGenericTermOrProductDescription || genericTermOrDescriptionInFrenchOnProductOrPermanentMedium)

def section52PublicCommercialDocumentRequirementsMet (coveredCommercialDocumentAvailableToPublic
    frenchVersionDrawnUp documentMadeAvailableInOtherLanguage frenchAtLeastEquallyAvailable :
      Bool) : Bool :=
  !coveredCommercialDocumentAvailableToPublic ||
    (frenchVersionDrawnUp && (!documentMadeAvailableInOtherLanguage || frenchAtLeastEquallyAvailable))

structure SoftwareLanguageAvailabilityFacts where
  frenchVersionExists : Bool
  frenchVersionAvailable : Bool
  otherLanguageVersionAvailable : Bool
  frenchNonPriceTermsNoLessFavourable : Bool
  frenchPriceNoLessFavourableOrReflectsHigherCosts : Bool
  frenchTechnicalCharacteristicsAtLeastEquivalent : Bool
  deriving Repr

def SoftwareLanguageAvailabilityFacts.section52_1RequirementsMet
    (facts : SoftwareLanguageAvailabilityFacts) : Bool :=
  !facts.frenchVersionExists ||
    (facts.frenchVersionAvailable &&
      (!facts.otherLanguageVersionAvailable ||
        (facts.frenchNonPriceTermsNoLessFavourable &&
          facts.frenchPriceNoLessFavourableOrReflectsHigherCosts &&
          facts.frenchTechnicalCharacteristicsAtLeastEquivalent)))

def section54ToyOrGameBarredFromQuebecMarket (coveredToyOrGameOutsideSoftwareRule
    requiresNonFrenchVocabularyToOperate frenchVersionAvailableInQuebecOnNoLessFavourableTerms :
      Bool) : Bool :=
  coveredToyOrGameOutsideSoftwareRule && requiresNonFrenchVocabularyToOperate &&
    !frenchVersionAvailableInQuebecOnNoLessFavourableTerms

def section54_1RegulatoryExceptionApplies (ruleWithinSections51To54
    governmentRegulationProvidesException prescribedConditionsMet : Bool) : Bool :=
  ruleWithinSections51To54 && governmentRegulationProvidesException && prescribedConditionsMet

inductive FrenchContractLanguageRegime where
  | ordinaryAdhesionFirstParagraph
  | residualAdhesionOrStandardClausesFifthParagraph
  | employmentExcludedFromSection55Regimes
  | notCoveredUnderSection55
  deriving Repr, DecidableEq

/-- The listed first-paragraph exceptions also include section 21(2) or 21.5
contracts and those used in relations with persons outside Québec. -/
def section55ContractRegime (employmentContract adhesionContract containsStandardClauses
    isListedNonEmploymentExceptionToFirstParagraph : Bool) : FrenchContractLanguageRegime :=
  if employmentContract then .employmentExcludedFromSection55Regimes
  else if adhesionContract && !isListedNonEmploymentExceptionToFirstParagraph then
    .ordinaryAdhesionFirstParagraph
  else if adhesionContract || containsStandardClauses then .residualAdhesionOrStandardClausesFifthParagraph
  else .notCoveredUnderSection55

/-- The first paragraph's express election follows delivery to the adhering party.
In the covered regimes the other party's explicit agreement is required before
concluding or sending an exclusively non-French document as addressed by the rule. -/
def section55NonFrenchOnlyContractOrRelatedDocumentPermitted (regime : FrenchContractLanguageRegime)
    (frenchContractRemittedBeforeElection partiesExpresslyChoseOtherLanguage : Bool) : Option Bool :=
  match regime with
  | .ordinaryAdhesionFirstParagraph =>
      some (frenchContractRemittedBeforeElection && partiesExpresslyChoseOtherLanguage)
  | .residualAdhesionOrStandardClausesFifthParagraph => some partiesExpresslyChoseOtherLanguage
  | _ => none

def section55MayChargeOtherPartyForFrenchDrafting (regime : FrenchContractLanguageRegime) :
    Option Bool :=
  match regime with
  | .ordinaryAdhesionFirstParagraph | .residualAdhesionOrStandardClausesFifthParagraph => some false
  | _ => none

def section55TitleFiveChaptersOneAndTwoExcludedForBreach
    (breachOfFifthOrSixthParagraph : Bool) : Bool :=
  breachOfFifthOrSixthParagraph

inductive ResidentialTransactionLanguageDocument where
  | saleExchangeOrPromiseForChieflyResidentialImmovable
      (dwellings : Nat)
  | saleExchangeOrPromiseForQualifyingChieflyResidentialFraction
  | civilCode1785PreliminaryContract
  | civilCode1787Memorandum
  | other
  deriving Repr, DecidableEq

def section55_1Applies (alreadyCoveredBySection55 : Bool) :
    ResidentialTransactionLanguageDocument → Bool
  | .saleExchangeOrPromiseForChieflyResidentialImmovable dwellings =>
      !alreadyCoveredBySection55 && decide (dwellings < 5)
  | .saleExchangeOrPromiseForQualifyingChieflyResidentialFraction
  | .civilCode1785PreliminaryContract | .civilCode1787Memorandum => !alreadyCoveredBySection55
  | .other => false

def section55_1LanguageRequirementsMet (sectionApplies frenchDrafted
    partiesExpresslyWishExclusivelyOtherLanguage : Bool) : Bool :=
  !sectionApplies || frenchDrafted || partiesExpresslyWishExclusivelyOtherLanguage

def section56ProductDocumentExceptionAvailable (coveredBySection51 requiredByActOrderOrRegulation
    languagesCoveredByFederalProvincialInterprovincialOrInternationalAgreement : Bool) : Bool :=
  coveredBySection51 && requiredByActOrderOrRegulation &&
    languagesCoveredByFederalProvincialInterprovincialOrInternationalAgreement

def section57CommercialTransactionDocumentRequirementsMet
    (frenchVersionDrafted otherLanguageDocumentSent
      frenchAvailableToRecipientOnAtLeastEquallyFavourableTerms : Bool) : Bool :=
  frenchVersionDrafted &&
    (!otherLanguageDocumentSent || frenchAvailableToRecipientOnAtLeastEquallyFavourableTerms)

inductive SignOrAdvertisingLanguageRegime where
  | ordinaryMarkedPredominance
  | frenchOnlyByRegulation
  | noFrenchPredominanceRequiredByRegulation
  | otherLanguageAlonePermittedByRegulation
  deriving Repr, DecidableEq

def section58RequirementsMet (regime : SignOrAdvertisingLanguageRegime)
    (frenchPresent otherLanguagePresent frenchMarkedlyPredominant : Bool) : Bool :=
  match regime with
  | .ordinaryMarkedPredominance =>
      frenchPresent && (!otherLanguagePresent || frenchMarkedlyPredominant)
  | .frenchOnlyByRegulation => frenchPresent && !otherLanguagePresent
  | .noFrenchPredominanceRequiredByRegulation => frenchPresent
  | .otherLanguageAlonePermittedByRegulation => frenchPresent || otherLanguagePresent

def section58_1NonFrenchTrademarkPermitted (registeredTrademark correspondingFrenchVersionInRegister
    publicSignVisibleFromOutsidePremises frenchMarkedlyPredominant : Bool) : Bool :=
  registeredTrademark && !correspondingFrenchVersionInRegister &&
    (!publicSignVisibleFromOutsidePremises || frenchMarkedlyPredominant)

def section59OutsideSection58
    (advertisingInNewsMediaPublishingInOtherLanguage
      messageReligiousPoliticalIdeologicalOrHumanitarian notForProfitMotive : Bool) : Bool :=
  advertisingInNewsMediaPublishingInOtherLanguage ||
    (messageReligiousPoliticalIdeologicalOrHumanitarian && notForProfitMotive)

end QuebecLaw.FrenchLanguage
