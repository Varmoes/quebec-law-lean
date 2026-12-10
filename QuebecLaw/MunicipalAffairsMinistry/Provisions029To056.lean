namespace QuebecLaw.MunicipalAffairsMinistry.Provisions029To056

-- Sections 17.5.1–17.8
def regionalDevelopmentMission (supportsRegionalDevelopment fostersCoordination localStatePartnership :
    Prop) : Prop :=
  supportsRegionalDevelopment ∧ fostersCoordination ∧ localStatePartnership

def localAndRegionalPolicyProcessComplies (developedAndProposedToGovernment
    implementationAndFollowUpCoordinatedWithRelevantBodies : Prop) : Prop :=
  developedAndProposedToGovernment ∧ implementationAndFollowUpCoordinatedWithRelevantBodies

inductive RegionalDevelopmentFunction
  | effectiveInitiatives | coherentGovernmentAction | strategiesAndPrograms | fundAdministration
  | financialAndTechnicalSupport | facilitatesAgreements
  deriving DecidableEq

def regionalDevelopmentFunctionParagraph : RegionalDevelopmentFunction → Nat
  | .effectiveInitiatives => 1
  | .coherentGovernmentAction => 2
  | .strategiesAndPrograms => 3
  | .fundAdministration => 4
  | .financialAndTechnicalSupport => 5
  | .facilitatesAgreements => 6

def departmentalPolicyProcessComplies (developedProposedToGovernment
    ministerDirectsAndCoordinatesImplementation : Prop) : Prop :=
  developedProposedToGovernment ∧ ministerDirectsAndCoordinatesImplementation

def managementIndicatorSettingGate (representativeBodiesConsulted umqConsulted fqmConsulted :
    Prop) : Prop :=
  representativeBodiesConsulted ∧ umqConsulted ∧ fqmConsulted

def municipalBodyIndicatorExemptionApplies (ministerGrantedExemption withinSpecifiedPeriod : Prop) :
    Prop :=
  ministerGrantedExemption ∧ withinSpecifiedPeriod

def ministerialInformationRequestGate (governmentDepartmentOrGovernmentOrMunicipalBody
    available necessaryForFunctions : Prop) : Prop :=
  governmentDepartmentOrGovernmentOrMunicipalBody ∧ available ∧ necessaryForFunctions

def ministerialAgreementPower (coveredExternalPublicParty agreementAccordingToLaw
    coveredPrivateOrOtherParty matterWithinMinisterJurisdiction : Prop) : Prop :=
  (coveredExternalPublicParty ∧ agreementAccordingToLaw) ∨
    (coveredPrivateOrOtherParty ∧ matterWithinMinisterJurisdiction)

def annualReportTablingTimely (assemblyNotSitting : Bool)
    (monthsFromFiscalYearEnd daysFromResumption : Nat) : Prop :=
  if assemblyNotSitting then daysFromResumption ≤ 30 else monthsFromFiscalYearEnd ≤ 6

def annualReportContentsComply (section2113ReportsConsidered listedContractingPowerExercised
    bodyObjectAndGroundsIncluded : Prop) : Prop :=
  section2113ReportsConsidered ∧ (listedContractingPowerExercised → bodyObjectAndGroundsIncluded)

-- Sections 18–20
def ministerBoundBySeniorSignature (ministerOrDeputySigned : Prop) : Prop :=
  ministerOrDeputySigned

def publicServantSignatureAttributionGate (publicServantSigned qualifyingGazetteRegulationCase :
    Prop) : Prop :=
  publicServantSigned ∧ qualifyingGazetteRegulationCase

def governmentAuthorizedSignatureMethodComplies (gazetteRegulationCoversDocument conditionsMet
    isFacsimile authorizedCountersignature : Prop) : Prop :=
  gazetteRegulationCoversDocument ∧ conditionsMet ∧
    (isFacsimile → authorizedCountersignature)

def departmentalRecordCopyAuthentic (departmentRecordCopy certifiedByAuthorizedPerson : Prop) :
    Prop :=
  departmentRecordCopy ∧ certifiedByAuthorizedPerson

-- Sections 21.1–21.4.11
def quebecMunicipalitiesTableAdviceDuty (questionSubmittedByMinister : Prop) : Prop :=
  questionSubmittedByMinister

def quebecMunicipalitiesTableCompositionComplies (minister fqmPresident umqPresident
    montrealMayor quebecMayor chairedByMinisterOrPrimeMinister : Prop) : Prop :=
  minister ∧ fqmPresident ∧ umqPresident ∧ montrealMayor ∧ quebecMayor ∧
    chairedByMinisterOrPrimeMinister

def quebecRegionsTableAdviceDuty (matterSubmittedByMinister : Prop) : Prop :=
  matterSubmittedByMinister

def quebecRegionsCompositionComplies (ministerDetermined : Prop) : Prop := ministerDetermined

inductive MetropolitanTable
  | montreal | quebec
  deriving DecidableEq

def metropolitanTableMandate (table : MetropolitanTable) : String :=
  match table with
  | .montreal => "coordinated government action for sustainable development of metropolitan Montréal"
  | .quebec => "coordinated government action for sustainable development of metropolitan Québec"

def montrealMetropolitanTableCompositionComplies (ministerChairs regionalMinisters
    montrealLavalLongueuilMayors twoDesignatedMayors : Prop) : Prop :=
  ministerChairs ∧ regionalMinisters ∧ montrealLavalLongueuilMayors ∧ twoDesignatedMayors

def quebecMetropolitanTableCompositionComplies (ministerChairs ministersOfBothNamedRegions
    metropolitanChair levisMayor wardensOfThreeNamedCounties : Prop) : Prop :=
  ministerChairs ∧ ministersOfBothNamedRegions ∧ metropolitanChair ∧ levisMayor ∧
    wardensOfThreeNamedCounties

def metropolitanTableDirectlyConcernedInviteDuty (anotherMinisterOrOfficerOfCoveredAgency
    matterDirectlyConcernsThem : Prop) : Prop :=
  anotherMinisterOrOfficerOfCoveredAgency ∧ matterDirectlyConcernsThem

def territorialAffairsMandate (coordinatesAuditorGeneralActBodies
    fostersCoherenceOnTerritorialOccupancyAndVitality : Prop) : Prop :=
  coordinatesAuditorGeneralActBodies ∧ fostersCoherenceOnTerritorialOccupancyAndVitality

def territorialAffairsTableCompositionComplies (territorialOccupancyDeputyChairs
    greaterMontrealDeputyIncluded deputiesFromAllCoveredDepartments
    officersFromAllCoveredAgencies : Prop) : Prop :=
  territorialOccupancyDeputyChairs ∧ greaterMontrealDeputyIncluded ∧
    deputiesFromAllCoveredDepartments ∧ officersFromAllCoveredAgencies

def regionalConferencesComply (establishedInEveryAdministrativeRegion : Prop) : Prop :=
  establishedInEveryAdministrativeRegion

def regionalConferenceMandate (regionallyCoordinatesCoveredDepartmentsAndAgencies
    fostersCoherenceOnTerritorialOccupancyAndVitality : Prop) : Prop :=
  regionallyCoordinatesCoveredDepartmentsAndAgencies ∧ fostersCoherenceOnTerritorialOccupancyAndVitality

inductive ConferenceRegion
  | montreal | laval | capitaleNationale | other
  deriving DecidableEq

inductive ConferenceChairOffice
  | greaterMontrealDeputyOrDelegate | capitaleNationaleDeputyOrDelegate | responsibleRegionalDirector
  deriving DecidableEq

def conferenceChairOffice : ConferenceRegion → ConferenceChairOffice
  | .montreal | .laval => .greaterMontrealDeputyOrDelegate
  | .capitaleNationale => .capitaleNationaleDeputyOrDelegate
  | .other => .responsibleRegionalDirector

def regionalConferenceCompositionComplies (regionalLeadOrDelegateFromEveryCoveredDepartmentAndAgency :
    Prop) : Prop :=
  regionalLeadOrDelegateFromEveryCoveredDepartmentAndAgency

def regionalConferenceResponsibleBodyInvitationDue (applicableSection215Body matterDirectlyConcerns :
    Prop) : Prop :=
  applicableSection215Body ∧ matterDirectlyConcerns

def governmentConferenceFrameworkComplies (governmentSpecifiesResponsibilitiesAndOperation :
    Prop) : Prop :=
  governmentSpecifiesResponsibilitiesAndOperation

-- Section 21.5
inductive NorthernDevelopmentBody
  | jamesBayRegionalAdministration | eeyouIstcheeJamesBayRegionalGovernment
  | creeNationGovernment | kativikRegionalGovernment
  deriving DecidableEq

def northernDevelopmentBodyParagraph : NorthernDevelopmentBody → Nat
  | .jamesBayRegionalAdministration => 1
  | .eeyouIstcheeJamesBayRegionalGovernment => 2
  | .creeNationGovernment => 3
  | .kativikRegionalGovernment => 4

def eeyouIstcheeDevelopmentScope (ownTerritory oneOfNamedCities
    listedIntegratedLandPlanningFunction : Prop) : Prop :=
  ownTerritory ∨ (oneOfNamedCities ∧ listedIntegratedLandPlanningFunction)

end QuebecLaw.MunicipalAffairsMinistry.Provisions029To056
