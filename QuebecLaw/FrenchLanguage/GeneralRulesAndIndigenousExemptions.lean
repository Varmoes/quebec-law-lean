namespace QuebecLaw.FrenchLanguage

inductive CharterAdministrationRegulationTopic where
  | facilitateAdministration
  | defineTermsOrExpressions
  | clarifyScopeOfTermsOrExpressions

def section93GovernmentRegulationAuthority (_topic : CharterAdministrationRegulationTopic)
    (regulationFacilitatesAdministrationOfCharter : Bool) : Bool :=
  regulationFacilitatesAdministrationOfCharter

inductive JamesBayAgreementBeneficiary where
  | individualQualifiedForBenefits
  | bodyProvidedForUnderAgreement
  | bodyOfMembers (qualifiedMembers totalMembers : Nat)

def section95AgreementEligibility (category : JamesBayAgreementBeneficiary)
    (withinAgreementTerritory : Bool) : Bool :=
  withinAgreementTerritory &&
    match category with
    | .individualQualifiedForBenefits | .bodyProvidedForUnderAgreement => true
    | .bodyOfMembers qualified total => decide (qualified ≤ total ∧ total < 2 * qualified)

def section95NaskapiEligibility
    (scheffervilleNaskapi necessaryAdaptationsEstablishEligibility : Bool) : Bool :=
  scheffervilleNaskapi && necessaryAdaptationsEstablishEligibility

inductive JamesBayLanguageRight where
  | cree
  | inuktitut

def section95LanguageUseProtected (_language : JamesBayLanguageRight)
    (qualifiesUnderAgreementRule : Bool) : Bool :=
  qualifiesUnderAgreementRule

/-- For an adapted Naskapi case, the caller establishes that the language in
question is protected by the necessary adaptations. -/
def section95AdaptedNaskapiLanguageUseProtected
    (qualifiedNaskapiCase languageProtectedUnderNecessaryAdaptations : Bool) : Bool :=
  qualifiedNaskapiCase && languageProtectedUnderNecessaryAdaptations

def section95CharterExemptionApplies (eligibleUnderAgreementOrAdaptedNaskapiRule : Bool)
    (charterSection : Nat) : Bool :=
  eligibleUnderAgreementOrAdaptedNaskapiRule &&
    decide (charterSection ≠ 87 ∧ charterSection ≠ 88 ∧ charterSection ≠ 96)

inductive Section96CommunicationRecipient where
  | restOfQuebec
  | personUnderBodiesAdministration (section95ParagraphABeneficiary : Bool)

def section96FrenchCommunicationRequired (bodyCoveredBySection95OrAdaptedNaskapiRule : Bool)
    (recipient : Section96CommunicationRecipient) : Bool :=
  bodyCoveredBySection95OrAdaptedNaskapiRule &&
    match recipient with
    | .restOfQuebec => true
    | .personUnderBodiesAdministration beneficiary => !beneficiary

def section96FrenchServiceRequired
    (bodyCoveredBySection95OrAdaptedNaskapiRule personUnderBodiesAdministration
      personIsSection95ParagraphABeneficiary : Bool) : Bool :=
  bodyCoveredBySection95OrAdaptedNaskapiRule && personUnderBodiesAdministration &&
    !personIsSection95ParagraphABeneficiary

def section96TransitionExemptionApplies
    (communicationFromCivilAdministrationToCoveredBody
      withinGovernmentPeriodFixedAfterConsultation : Bool) (charterSection : Nat) : Bool :=
  communicationFromCivilAdministrationToCoveredBody &&
    withinGovernmentPeriodFixedAfterConsultation && decide (charterSection = 16 ∨ charterSection = 17)

inductive Section97Location where
  | reserve
  | settlementWithIndigenousCommunity
  | categoryILand
  | categoryINLand

def section97TerritoryExemptFromCharter : Section97Location → Bool
  | .reserve => true
  | .settlementWithIndigenousCommunity | .categoryILand | .categoryINLand => false

def section97ScheduleOneBodyMayMakeException (_location : Section97Location)
    (bodyListedInScheduleOne personResidesOrPreviouslyResidedThere
      governmentRegulationAuthorizesExceptionInCircumstances : Bool) : Bool :=
  bodyListedInScheduleOne && personResidesOrPreviouslyResidedThere &&
    governmentRegulationAuthorizesExceptionInCircumstances

def section97ProfessionalOrderMayDepartFromSection35FirstParagraph
    (_location : Section97Location) (personResidesOutsideQuebec
      practisesInQuebecOnlyInQualifyingPlaces governmentRegulationAuthorizesDeparture : Bool) :
    Bool :=
  personResidesOutsideQuebec && practisesInQuebecOnlyInQualifyingPlaces &&
    governmentRegulationAuthorizesDeparture

inductive ScheduleOneInstitutionalCategory where
  | civilAdministrationAgency
  | healthServices
  | socialServices
  | publicUtilityEnterprise
  | professionalOrder

def section98ScheduleOneIdentifiesCoveredInstitutions (_category : ScheduleOneInstitutionalCategory) :
    Bool := true

end QuebecLaw.FrenchLanguage
