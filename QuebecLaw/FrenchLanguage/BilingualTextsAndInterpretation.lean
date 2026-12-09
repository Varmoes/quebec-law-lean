namespace QuebecLaw.FrenchLanguage

/-- Section 89. The permission concerns use of French alongside another language.
    It does not itself excuse a civil-administration agency's section 13.1 breach. -/
def frenchAndOtherLanguageMayBeUsedTogetherUnderSection89
    (actRequiresFrenchExclusively civilAdministrationAgency
      useCompliesWithSection13_1 : Bool) : Bool :=
  !actRequiresFrenchExclusively && (!civilAdministrationAgency || useCompliesWithSection13_1)

/-- Section 89.1. Classifies an interpretation barred by the non-exclusion rule. -/
def interpretationOfLanguageCharterBarredUnderSection89_1
    (enterpriseOrEmployerCarriesOnActivitiesInQuebec interpretationPreventsActApplying : Bool) :
    Bool :=
  enterpriseOrEmployerCarriesOnActivitiesInQuebec && interpretationPreventsActApplying

inductive Section90PublicationRequirement where
  | frenchAndEnglishPublication
  | frenchAndEnglishNewspapers

inductive Section90PrescribingInstrument where
  | quebecAct
  | britishParliamentActApplicableToQuebecWithinProvincialJurisdiction
  | otherAct
  | regulation
  | orderInCouncil
  | other

/-- Section 90. This models publication, common to both language texts. Section 7
    is expressly reserved in the first paragraph. -/
def frenchOnlyPublicationPermittedUnderSection90
    (format : Section90PublicationRequirement) (instrument : Section90PrescribingInstrument)
    (bilingualPublicationRequired section7PrecludesFrenchOnly : Bool) : Bool :=
  bilingualPublicationRequired && match format, instrument with
    | .frenchAndEnglishPublication, .otherAct | _, .other => false
    | .frenchAndEnglishPublication, _ => !section7PrecludesFrenchOnly
    | .frenchAndEnglishNewspapers, _ => true

/-- Section 91. Applies when multilingual drafting is authorized by this Act.
    Prominence is compared with every other language version. -/
def frenchVersionMeetsSection91
    (authorizedMultilingualDraft frenchAtLeastAsProminentAsEveryOtherVersion
      frenchUnderstandableWithoutAnotherVersion : Bool) : Bool :=
  authorizedMultilingualDraft && frenchAtLeastAsProminentAsEveryOtherVersion &&
    frenchUnderstandableWithoutAnotherVersion

inductive Section91VersionClaimant where
  | adheringPartyInAdhesionContract
  | consumerInConsumerContract
  | nonDrafterInOtherCase
  | other

def section91ClaimantMayInvokeEitherVersion
    (claimant : Section91VersionClaimant)
    (authorizedMultilingualText versionDiscrepancy : Bool) : Bool :=
  authorizedMultilingualText && versionDiscrepancy && match claimant with
    | .other => false
    | _ => true

/-- Section 92. Each ground is sufficient for the modeled exception. -/
def languageDerogationPermittedUnderSection92
    (governmentDesignatedInternationalOrganization internationalUsageRequiresOtherLanguage
      quotingStatementMadeInLanguageOtherThanFrench : Bool) : Bool :=
  governmentDesignatedInternationalOrganization || internationalUsageRequiresOtherLanguage ||
    quotingStatementMadeInLanguageOtherThanFrench

end QuebecLaw.FrenchLanguage
