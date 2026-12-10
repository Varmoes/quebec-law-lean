namespace QuebecLaw.FinancialCooperatives.DesjardinsFormationAndCarryover

inductive FormerCreditUnionAct where
  | chapterC4_1 | chapterC4 | revisedStatutes1964Chapter293 | statutes1963Chapter57

inductive RecruitmentBasis where
  | territory | group | territoryAndGroup

/-- Section 684 is declaratory and bars this particular invalidity ground. -/
def territorialOrGroupRecruitmentInvalidityBar (_ : FormerCreditUnionAct) (_ : RecruitmentBasis)
    (constitutionOrAmalgamationUnderFormerAct : Prop) : Prop :=
  constitutionOrAmalgamationUnderFormerAct

def protectedDesjardinsNameAllowed (financialCooperativeUsesDesjardins
    legalPersonUsesCaisseDesjardinsOrCombination federationBoardResolutionConsents : Prop) :
    Prop :=
  (financialCooperativeUsesDesjardins ∨ legalPersonUsesCaisseDesjardinsOrCombination) →
    federationBoardResolutionConsents

def formerlyAuthorizedActivityDeemed (section214Paragraph : Nat) : Prop :=
  1 ≤ section214Paragraph ∧ section214Paragraph ≤ 3

def legacyCreditRenewalExempt (originalCreditDate : Nat)
    (creditSecuredByCoveredShares entailsAdditionalDisbursement : Prop) : Prop :=
  originalCreditDate < 19890315 ∧ creditSecuredByCoveredShares ∧ ¬ entailsAdditionalDisbursement

def holdingCompanyShareAcquisitionPermitted (byDesjardinsFederation
    acquisitionGivesFederationControl constitutedUnderQuebecLaw
    solePurposeHoldingOrAcquiringQualifyingShares underlyingExclusivelyCommercialOrIndustrial :
    Prop) : Prop :=
  byDesjardinsFederation ∧ acquisitionGivesFederationControl ∧ constitutedUnderQuebecLaw ∧
    solePurposeHoldingOrAcquiringQualifyingShares ∧ underlyingExclusivelyCommercialOrIndustrial

inductive Predecessor where
  | abitibi | basSaintLaurent | centreDuQuebec | estrie | gaspesieEtIlesDeLaMadeleine
  | lanaudiere | montrealEtOuestDuQuebec | quebec | richelieuYamaska | saguenayLacSaintJean
  | confederation | caissesEconomie
  deriving DecidableEq

def transitionDate : Nat := 20010701

def predecessorIncluded (predecessor : Predecessor) (caissesEconomieConsentDate : Option Nat) :
    Prop :=
  match predecessor with
  | .caissesEconomie => ∃ consentDate,
      caissesEconomieConsentDate = some consentDate ∧ consentDate < transitionDate
  | _ => True

def resultingFederationName : String := "Fédération des caisses Desjardins du Québec"

def alternativeFrenchName : String := "Mouvement des caisses Desjardins"

def alternativeEnglishName : String := "Desjardins Financial Group"

def nonFrenchNameUsePermitted (outsideQuebecOrSpecifiedDocumentForExternalUse
    authorityNotifiedOfName : Prop) : Prop :=
  outsideQuebecOrSpecifiedDocumentForExternalUse ∧ authorityNotifiedOfName

def federationHeadOfficeMunicipality : String := "Ville de Lévis"

def federationHeadOfficeJudicialDistrict : String := "Québec"

def economyFederationDeemed (date : Nat) (includedInAmalgamation : Prop) : Prop :=
  transitionDate ≤ date ∧ ¬ includedInAmalgamation

def economyFederationAndMemberRenamingRequired (includedInAmalgamation : Prop) : Prop :=
  ¬ includedInAmalgamation

def inauguralBoardBylawAvailable (confederationBylawSetsNumberAndElectionOrAppointmentMode :
    Prop) : Prop :=
  confederationBylawSetsNumberAndElectionOrAppointmentMode

def inauguralElectionOrAppointmentTimely (beforeSection689Amalgamation : Prop) : Prop :=
  beforeSection689Amalgamation

def initialPresidentContinuity (inOfficeImmediatelyBeforeAmalgamation relevantTermsExpired
    replacedOrReappointed : Prop) : Prop :=
  inOfficeImmediatelyBeforeAmalgamation ∧ ¬ relevantTermsExpired ∧ ¬ replacedOrReappointed

def creditUnionOfficerContinuity (electedOrAppointedUnderC4_1 inOfficeOnJune30_2001
    termExpired replacedOrReappointed : Prop) : Prop :=
  electedOrAppointedUnderC4_1 ∧ inOfficeOnJune30_2001 ∧ ¬ termExpired ∧ ¬ replacedOrReappointed

def historicalEmployeeException (employmentDate : Nat)
    (beforeSection697Expiry permanentUnionizedEmployee specialLetterAgreementConditions :
      Prop) : Prop :=
  employmentDate < 19970616 ∧ beforeSection697Expiry ∧ permanentUnionizedEmployee ∧
    specialLetterAgreementConditions

def economyFederationOfficerContinuity (includedInAmalgamation electedOrAppointedUnderC4_1
    inOfficeOnJune30_2001 termExpired replacedOrReappointed : Prop) : Prop :=
  ¬ includedInAmalgamation ∧
    creditUnionOfficerContinuity electedOrAppointedUnderC4_1 inOfficeOnJune30_2001
      termExpired replacedOrReappointed

def inauguralBylawsAndStandardsApply (adoptedForFederationByConfederationBoard
    adoptedBeforeSection689Amalgamation : Prop) : Prop :=
  adoptedForFederationByConfederationBoard ∧ adoptedBeforeSection689Amalgamation

def predecessorSuccessionEffective (date : Nat) (includedPredecessor : Prop) : Prop :=
  transitionDate ≤ date ∧ includedPredecessor

def continuedUnderAct (formerActCreditUnion economyFederationNotIncludedInAmalgamation :
    Prop) : Prop := formerActCreditUnion ∨ economyFederationNotIncludedInAmalgamation

def existingArticlesAndBylawsDeemedUnderAct (coveredContinuance existingArticlesOrBylaws :
    Prop) : Prop := coveredContinuance ∧ existingArticlesOrBylaws

def transitionCapitalBylawCompliant (adoptionDate : Nat)
    (confederationBylaw setsNewFederationCapital providesCancellationWithoutRepaymentOrConversionForConfederationShares
     providesCancellationWithoutRepaymentOrConversionForAmalgamatingFederationShares : Prop) :
    Prop :=
  adoptionDate < transitionDate ∧ confederationBylaw ∧ setsNewFederationCapital ∧
    providesCancellationWithoutRepaymentOrConversionForConfederationShares ∧
    providesCancellationWithoutRepaymentOrConversionForAmalgamatingFederationShares

inductive OptionalDepositBylawTreatment where
  | reimburse | subdivide | exchangeForInvestmentFundCapitalShares

end QuebecLaw.FinancialCooperatives.DesjardinsFormationAndCarryover
