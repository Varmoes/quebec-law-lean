namespace QuebecLaw.FrenchLanguage

inductive OriginalCharterCommencementProvision where
  | section11
  | section13
  | section34
  | section58
  | section208

/-- Historical dates are encoded as YYYYMMDD. The applicable version and any
effect of later enactments are separate questions. -/
def section209CommencementDate : OriginalCharterCommencementProvision → Nat
  | .section11 => 19790103
  | .section13 => 19800103
  | .section34 | .section58 | .section208 => 19780703

def section209PendingProceedingUnaffected (provision : OriginalCharterCommencementProvision)
    (pendingOnThatProvisionsCommencement : Bool) : Bool :=
  match provision with
  | .section11 | .section13 => pendingOnThatProvisionsCommencement
  | .section34 | .section58 | .section208 => false

def section209SubjectToSection211 : OriginalCharterCommencementProvision → Bool
  | .section34 | .section58 | .section208 => true
  | .section11 | .section13 => false

inductive HistoricSignKind where
  | billboard
  | illuminatedSign

def section210SignSubjectToTransition (_kind : HistoricSignKind)
    (ownerOfSign : Bool) (erectedOn : Nat) : Bool :=
  ownerOfSign && decide (erectedOn < 19740731)

def section210ComplianceStartsOn : Nat := section209CommencementDate .section58

def section211AdjustmentDeadline
    (compliedWithOfficialLanguageAct1974Section35BilingualPublicSigns : Bool) : Option Nat :=
  if compliedWithOfficialLanguageAct1974Section35BilingualPublicSigns then some 19810901
  else none

inductive CharterAdministrator where
  | ministerOfFrenchLanguage
  | ministerOfImmigrationFrancizationAndIntegration
  deriving DecidableEq

/-- Use the decimal component only for a provision numbered 156.x. -/
def section212ResponsibleMinister (wholeSection : Nat) (decimalComponent : Option Nat) :
    CharterAdministrator :=
  match decimalComponent with
  | some suffix =>
    if wholeSection = 156 ∧ 23 ≤ suffix ∧ suffix ≤ 26 then
      .ministerOfImmigrationFrancizationAndIntegration
    else .ministerOfFrenchLanguage
  | none => .ministerOfFrenchLanguage

def section213AppliesToGovernment : Bool := true

def section213_1QuebecCharterProvisionInDeclaration (sectionNumber : Nat) : Bool :=
  decide (1 ≤ sectionNumber ∧ sectionNumber ≤ 38)

def section214ConstitutionAct1982ProvisionInDeclaration (sectionNumber : Nat) : Bool :=
  decide (sectionNumber = 2 ∨ (7 ≤ sectionNumber ∧ sectionNumber ≤ 15))

inductive ScheduleOneGovernmentBodyBasis where
  | staffAppointedUnderPublicServiceAct
  | majorityAppointedByGovernmentOrMinister
  | majorityAppointedByNationalAssembly
  | listedInNationalCoordinationActScheduleOne (isPublicProtector : Bool)
  | listedInFinancialAdministrationActSchedulesOneToThree
  | capitalFormsPartOfStateDomain
  | resultsConsolidatedWithCoveredBodyOrEnterprise
  | capitalStockFromConsolidatedRevenueFund (fundShareNumerator fundShareDenominator : Nat)
  | publicInquiryCommissionUnderAct

def scheduleOneGovernmentBodyBasisQualifies : ScheduleOneGovernmentBodyBasis → Bool
  | .listedInNationalCoordinationActScheduleOne publicProtector => !publicProtector
  | .capitalStockFromConsolidatedRevenueFund numerator denominator =>
    decide (0 < denominator ∧ numerator ≤ denominator ∧ denominator ≤ 2 * numerator)
  | _ => true

inductive ScheduleOneMunicipalBodyBasis where
  | municipality (underCreeNaskapiOrNorthernVillagesLegislation : Bool)
  | equivalentBoroughMetropolitanCommunityAgglomerationCouncilIntermunicipalBoardOrHousingBureau
  | municipalityControlledAndParticipatingInTerritorialAdministration
  | publicTransitAuthorityRegionalTransitAuthorityOtherOperatorOrPlanner

inductive ScheduleOneSchoolBodyBasis where
  | educationActSchoolServiceCentre
  | montrealIslandSchoolTaxManagementCommittee
  | littoralSchoolServiceCentre

inductive ScheduleOneHealthAndSocialServicesBasis where
  | healthGovernanceActInstitution
  | inuitAndNaskapiHealthAndSocialServicesInstitution
  | creeHealthAndSocialServicesInstitution
  | healthNetworkInsuranceManager
  | healthCommunicationCentre

inductive ScheduleOneCivilAdministrationBasis where
  | governmentOrDepartment
  | governmentBody (basis : ScheduleOneGovernmentBodyBasis)
  | municipalBody (basis : ScheduleOneMunicipalBodyBasis)
  | schoolBody (basis : ScheduleOneSchoolBodyBasis)
  | healthAndSocialServicesNetworkBody (basis : ScheduleOneHealthAndSocialServicesBasis)
  | santeQuebecConcernsHealthGovernanceActInstitution
  | nationalAssemblyActivity (necessaryForDeliberationLegislationOrOversight : Bool)
  | nationalAssemblyDesignatedOfficeHolderOrDirectedPersonnel

inductive ScheduleOneCivilAdministrationKind where
  | governmentOrDepartment
  | governmentBody
  | municipalBody
  | schoolBody
  | healthAndSocialServicesNetworkBody
  | parliamentaryInstitution
  deriving DecidableEq

/-- Santé Québec is classified on the institution-specific route where
applicable. The caller must supply the legally applicable factual basis. -/
def scheduleOneCivilAdministrationClassification (basis : ScheduleOneCivilAdministrationBasis)
    (governmentEducationalInstitutionGivingInstruction isUniversiteDuQuebec : Bool) :
    Option ScheduleOneCivilAdministrationKind :=
  if governmentEducationalInstitutionGivingInstruction || isUniversiteDuQuebec then none
  else
    match basis with
    | .governmentOrDepartment => some .governmentOrDepartment
    | .governmentBody qualifications =>
      if scheduleOneGovernmentBodyBasisQualifies qualifications then some .governmentBody else none
    | .municipalBody (.municipality excluded) => if excluded then none else some .municipalBody
    | .municipalBody _ => some .municipalBody
    | .schoolBody _ => some .schoolBody
    | .healthAndSocialServicesNetworkBody _ | .santeQuebecConcernsHealthGovernanceActInstitution =>
      some .healthAndSocialServicesNetworkBody
    | .nationalAssemblyActivity excluded => if excluded then none else some .parliamentaryInstitution
    | .nationalAssemblyDesignatedOfficeHolderOrDirectedPersonnel => some .parliamentaryInstitution

inductive ScheduleOnePublicUtilityBasis where
  | telephoneOrCableDelivery
  | airShipBusOrRailTransport
  | gasWaterOrElectricityProductionTransportDistributionOrSale
  | authorizationFromCommissionDesTransports

inductive ScheduleOneSemipublicBasis where
  | publicUtilityListedTypeOrTransportAuthorization
      (basis : ScheduleOnePublicUtilityBasis) (alreadyCivilAdministration : Bool)
  | professionalOrderListedOrEstablishedUnderProfessionalCode

def scheduleOneSemipublicClassification : ScheduleOneSemipublicBasis → Bool
  | .publicUtilityListedTypeOrTransportAuthorization _ included => !included
  | .professionalOrderListedOrEstablishedUnderProfessionalCode => true

structure FrenchLanguageOathCommitments where
  declaredUnderOath : Bool
  dutiesPerformedHonestlyImpartiallyAndJustly : Bool
  acceptsOnlyCompensationOrAdvantageAllowedByLaw : Bool
  doesNotRevealInformationLearnedInOfficeWithoutDueAuthorization : Bool

def scheduleTwoOathCommitmentsSatisfied (facts : FrenchLanguageOathCommitments) : Bool :=
  facts.declaredUnderOath && facts.dutiesPerformedHonestlyImpartiallyAndJustly &&
    facts.acceptsOnlyCompensationOrAdvantageAllowedByLaw &&
    facts.doesNotRevealInformationLearnedInOfficeWithoutDueAuthorization

inductive HistoricalFrenchLanguageConsolidation where
  | originalRevision (revisedChapterInForce : Bool)
  | june1979Update (updatedChapterInForce : Bool)

def repealScheduleAppliesToFormerSection
    (revision : HistoricalFrenchLanguageConsolidation)
    (inFormerChapterFiveAtRelevantSnapshot : Bool) (formerSection : Nat) : Bool :=
  inFormerChapterFiveAtRelevantSnapshot &&
    match revision with
    | .originalRevision inForce =>
      inForce && !decide ((224 ≤ formerSection ∧ formerSection ≤ 229) ∨ formerSection = 232)
    | .june1979Update inForce =>
      inForce && [11, 34, 58, 208].contains formerSection

end QuebecLaw.FrenchLanguage
