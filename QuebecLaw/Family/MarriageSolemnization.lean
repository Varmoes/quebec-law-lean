namespace QuebecLaw.Family

def article365MarriageFormMet (contractedOpenly twoWitnessesPresent competentOfficiant : Bool) :
    Bool :=
  contractedOpenly && twoWitnessesPresent && competentOfficiant

inductive Article366OfficiantBasis where
  | superiorCourtClerkOrDeputy (designatedByMinister : Bool)
  | notary (authorizedToExecuteNotarialActs : Bool)
  | otherMinisterDesignate (withinTerritoryOfDesignation : Bool)
  | residentMinisterOfReligion (authorizedByReligiousSociety residentInQuebec
      ministryWhollyOrPartlyInQuebec confessionAndRitesPermanent appropriateVenue
      authorizedByMinister : Bool)
  | temporaryNonresidentMinisterOfReligion (temporarilyInQuebec ministerialAuthorizationCurrent : Bool)
  | governmentMohawkAgreement (withinAgreementTerritory designatedByMinisterAndCommunity : Bool)
  deriving Repr

def Article366OfficiantBasis.competent (basis : Article366OfficiantBasis) : Bool :=
  match basis with
  | .superiorCourtClerkOrDeputy designated => designated
  | .notary authorized => authorized
  | .otherMinisterDesignate withinTerritory => withinTerritory
  | .residentMinisterOfReligion society resident ministry permanent venue authorized =>
    society && resident && ministry && permanent && venue && authorized
  | .temporaryNonresidentMinisterOfReligion temporary authorized => temporary && authorized
  | .governmentMohawkAgreement territory designation => territory && designation

/-- The condition concerns the minister's religion and the discipline of the religious society. -/
def article367MinisterOfReligionCannotBeCompelled (religiousImpediment : Bool) : Bool :=
  religiousImpediment

/-- For the publication rule alone, before applying a separate dispensation. -/
def article368PublicationConditionMet (intendedSpousesAlreadyInCivilUnionTogether
    postedOnRegistrarsWebsiteBeforeSolemnization : Bool) (daysNoticeRemainedPostedBeforeSolemnization : Nat) :
    Bool :=
  intendedSpousesAlreadyInCivilUnionTogether ||
    (postedOnRegistrarsWebsiteBeforeSolemnization && decide (20 ≤ daysNoticeRemainedPostedBeforeSolemnization))

structure Article369PublicationDetails where
  statesNamesAndDomicilesOfIntendedSpouses : Bool
  statesYearAndPlaceOfTheirBirth : Bool
  statesScheduledDateAndOfficiantName : Bool
  adultWitnessConfirmedAccuracy : Bool
  deriving Repr

def Article369PublicationDetails.complies (details : Article369PublicationDetails) : Bool :=
  details.statesNamesAndDomicilesOfIntendedSpouses && details.statesYearAndPlaceOfTheirBirth &&
    details.statesScheduledDateAndOfficiantName && details.adultWitnessConfirmedAccuracy

def article369RegistrarMustVerifyCompetence (publicationNoticeReceived : Bool) : Bool :=
  publicationNoticeReceived

def article370RegistrarMayDispenseWithPublication (appliedByIntendedSpousesAndOfficiant seriousReason :
    Bool) : Bool :=
  appliedByIntendedSpousesAndOfficiant && seriousReason

def article370OfficiantMayDispenseWithPublication (lifeOfIntendedSpouseEndangered
    urgentSolemnizationRequired registrarDispensationUnavailable : Bool) : Bool :=
  lifeOfIntendedSpouseEndangered && urgentSolemnizationRequired && registrarDispensationUnavailable

def article370OfficiantDispensationFilingComplies (dispensationStatesGrounds
    sentWithDeclarationOfMarriage : Bool) : Bool :=
  dispensationStatesGrounds && sentWithDeclarationOfMarriage

/-- The three-month period runs from the twentieth day of publication. -/
def article371RenewalOfPublicationRequired (threeMonthsFromTwentiethDayElapsed
    marriageSolemnizedInPeriod : Bool) : Bool :=
  threeMonthsFromTwentiethDayElapsed && !marriageSolemnizedInPeriod

def article372MayOpposeMarriage (interestedPerson incapacityOrLikelyNotFreeOrEnlightenedConsent :
    Bool) : Bool :=
  interestedPerson && incapacityOrLikelyNotFreeOrEnlightenedConsent

inductive Article372MinorRole where
  | opponent
  | defendant
  deriving Repr, DecidableEq

def Article372MinorRole.mayActAlone (_role : Article372MinorRole) : Bool :=
  true

inductive Article373PriorBond where
  | none
  | marriage
  | civilUnionWithOtherSpouse
  | civilUnionWithSameIntendedSpouse
  deriving Repr, DecidableEq

def Article373PriorBond.clearsPriorBondCheck (bond : Article373PriorBond) : Bool :=
  match bond with
  | .none | .civilUnionWithSameIntendedSpouse => true
  | .marriage | .civilUnionWithOtherSpouse => false

structure Article373OfficiantChecks where
  identitiesVerified : Bool
  formationConditionsVerified : Bool
  legalFormalitiesVerified : Bool
  firstSpousePriorBond : Article373PriorBond
  secondSpousePriorBond : Article373PriorBond
  courtAuthorizedIfEitherMinor : Bool
  deriving Repr

def Article373OfficiantChecks.complies (facts : Article373OfficiantChecks) : Bool :=
  facts.identitiesVerified && facts.formationConditionsVerified && facts.legalFormalitiesVerified &&
    facts.firstSpousePriorBond.clearsPriorBondCheck &&
    facts.secondSpousePriorBond.clearsPriorBondCheck && facts.courtAuthorizedIfEitherMinor

def article373MinorMayApplyAlone : Bool :=
  true

def article373MinorApplicationAdviceRequirementMet (parentalAuthorityHolderOrTutorSummoned :
    Bool) : Bool :=
  parentalAuthorityHolderOrTutorSummoned

structure Article374CeremonyFacts where
  readArticles392Through396BeforeWitnesses : Bool
  requestedAndReceivedEachIntendedSpousesPersonalDeclaration : Bool
  thenDeclaredMarriage : Bool
  deriving Repr

def Article374CeremonyFacts.complies (facts : Article374CeremonyFacts) : Bool :=
  facts.readArticles392Through396BeforeWitnesses &&
    facts.requestedAndReceivedEachIntendedSpousesPersonalDeclaration &&
    facts.thenDeclaredMarriage

def article375DeclarationTransmittedInTime (officiantDrewUpAndSentDeclarationToRegistrar : Bool)
    (daysAfterSolemnization : Nat) : Bool :=
  officiantDrewUpAndSentDeclarationToRegistrar && decide (daysAfterSolemnization ≤ 30)

inductive Article376OfficiantFeeRoute where
  | clerkOrDeputyClerk
  | notaryOrNonMunicipalDesignate
  | designatedMunicipalOfficial
  deriving Repr, DecidableEq

inductive Article376FundingSource where
  | regulatedDutiesForMinisterOfFinance
  | agreedFees
  | municipalByLawDutiesWithinRegulatedLimitsForMunicipality
  deriving Repr, DecidableEq

def Article376OfficiantFeeRoute.fundingSource (route : Article376OfficiantFeeRoute) :
    Article376FundingSource :=
  match route with
  | .clerkOrDeputyClerk => .regulatedDutiesForMinisterOfFinance
  | .notaryOrNonMunicipalDesignate => .agreedFees
  | .designatedMunicipalOfficial => .municipalByLawDutiesWithinRegulatedLimitsForMunicipality

/-- Assumes an officiant from the listed groups of article 376. -/
def article376SolemnizationFollowsMinisterialRules (ministerialRulesFollowed : Bool) : Bool :=
  ministerialRulesFollowed

def article376_1RuleApplies (ministerAuthorizedOfficiant
    ministerDeterminedRuleAppliesToOfficiant : Bool) : Bool :=
  ministerAuthorizedOfficiant && ministerDeterminedRuleAppliesToOfficiant

/-- An available measure must be set by the Minister's regulation. -/
def article376_2MayTakeClassifiedMeasure (officiantFailedToComply
    measureProvidedByMinisterialRegulation : Bool) : Bool :=
  officiantFailedToComply && measureProvidedByMinisterialRegulation

def article377MinisterMustInformRegistrar (coveredAuthorizationDesignationOrRevocation
    powerAlreadyDelegatedToRegistrar : Bool) : Bool :=
  coveredAuthorizationDesignationOrRevocation && !powerAlreadyDelegatedToRegistrar

def article377NotarialListCommunicationComplies (updatedListMaintainedAndCommunicated
    competenceStartAndKnownEndDatesIncluded : Bool) : Bool :=
  updatedListMaintainedAndCommunicated && competenceStartAndKnownEndDatesIncluded

inductive Article377DisqualificationOrDeathNotifier where
  | religiousSociety
  | superiorCourtClerk
  | secretaryOfOrdreDesNotaires
  deriving Repr, DecidableEq

/-- This duty applies to the notifier responsible for the particular officiant. -/
def article377NoticeDue (_responsibleNotifier : Article377DisqualificationOrDeathNotifier)
    (officiantDisqualifiedOrDied : Bool) : Bool :=
  officiantDisqualifiedOrDied

def article378ProofModeSufficient (actOfMarriage otherModeAuthorizedByLaw : Bool) : Bool :=
  actOfMarriage || otherModeAuthorizedByLaw

/-- The defect concerns the form of the act, not the marriage's substantive conditions. -/
def article379FormDefectOfActSuppliedByStatus (possessesStatusOfSpouses
    defectOfFormInMarriageAct : Bool) : Bool :=
  possessesStatusOfSpouses && defectOfFormInMarriageAct

end QuebecLaw.Family
