namespace QuebecLaw.Police.NaskapiAndCreePolice

inductive PoliceForceOffice where
  | director | otherMember

inductive OathAdministrator where
  | mayor | naskapiPoliceDirector | creeNationGovernmentChair | creeRegionalPoliceDirector
  deriving DecidableEq

/-- Section 94: Naskapi force members are police officers for purposes of the Act. -/
def naskapiMemberIsPoliceOfficer (memberOfAuthorizedNaskapiPoliceForce : Prop) : Prop :=
  memberOfAuthorizedNaskapiPoliceForce

def naskapiOathAdministrator : PoliceForceOffice → OathAdministrator
  | .director => .mayor
  | .otherMember => .naskapiPoliceDirector

def compliantNaskapiOaths (office : PoliceForceOffice)
    (administrator : OathAdministrator) (tookScheduleAAndBOaths : Prop) : Prop :=
  administrator = naskapiOathAdministrator office ∧ tookScheduleAAndBOaths

inductive NaskapiEmploymentStandard where
  | physical | medical | education | otherHiring | investigative | management | functionOrRank

/-- Section 95: particular hiring requirements may supplement section 115(1)–(3). -/
def naskapiBylawMaySetStandard (standard : NaskapiEmploymentStandard)
    (hiringStandardAlreadyIn115FirstThree : Prop) : Prop :=
  match standard with
  | .physical | .medical | .education | .otherHiring => ¬hiringStandardAlreadyIn115FirstThree
  | .investigative | .management | .functionOrRank => True

def effectiveNaskapiStandardsBylaw (approvedByPublicSecurityMinister : Prop) : Prop :=
  approvedByPublicSecurityMinister

def naskapiAgreementMaySetPoliceTerms (policeMatter : Prop) : Prop := policeMatter

def naskapiAgreementMaySetBylawMatterInDefault
    (naskapiHasNotPassedBylaw authorizedBylawMatter : Prop) : Prop :=
  naskapiHasNotPassedBylaw ∧ authorizedBylawMatter

def naskapiInstrumentPrevailsOverCorrespondingPoliceLaw
    (effectiveBylawOrAgreement correspondingActOrRegulationTerm : Prop) : Prop :=
  effectiveBylawOrAgreement ∧ correspondingActOrRegulationTerm

/-- Section 96: simultaneous regional membership is permitted. -/
def naskapiMemberMayAlsoServeKativik (memberOfNaskapiForce : Prop) : Prop :=
  memberOfNaskapiForce

/-- Section 98: Kativik jurisdiction in Naskapi territory is exclusive subject to section 50. -/
def kativikExclusivePoliceJurisdiction (naskapiVillageTerritory section50AllowsExclusivity : Prop) :
    Prop := naskapiVillageTerritory ∧ section50AllowsExclusivity

inductive NaskapiLand where
  | categoryIAN | categoryIII (withinIANPerimeter : Bool) | other

/-- Section 99: the territorial construction applies to sections 48, 69 and 49 third paragraph. -/
def naskapiClassifiedTerritory : NaskapiLand → Bool
  | .categoryIAN => true
  | .categoryIII withinIANPerimeter => withinIANPerimeter
  | .other => false

def naskapiTerritoryWithinSections48And69 (land : NaskapiLand)
    (delimitedUnderR13_1 : Prop) : Prop :=
  naskapiClassifiedTerritory land = true ∧ delimitedUnderR13_1

def deemedNaskapiMunicipalTerritoryFor49ThirdParagraph (land : NaskapiLand)
    (delimitedUnderR13_1 : Prop) : Prop :=
  naskapiTerritoryWithinSections48And69 land delimitedUnderR13_1

/-- Section 100: may arrange Sûreté du Québec services within the Naskapi force's jurisdiction. -/
def naskapiMayArrangeSureteServices
    (servicesUnderNaskapiJurisdiction landAuthorizedForPerformance : Prop) : Prop :=
  servicesUnderNaskapiJurisdiction ∧ landAuthorizedForPerformance

inductive NaskapiAgreementCounterparty where
  | creeNationGovernment | kativikRegionalGovernment

def naskapiAgreementBylawApproved (_counterparty : NaskapiAgreementCounterparty)
    (publicSecurityApproval municipalAffairsApproval : Prop) : Prop :=
  publicSecurityApproval ∧ municipalAffairsApproval

/-- Section 102: budget approval and funding for establishment and maintenance. -/
def policeBudgetSubmissionRequired (municipalityCoveredByDivision : Prop) : Prop :=
  municipalityCoveredByDivision

def ministerMustPayApprovedPoliceFunding
    (municipalityCoveredByDivision sumRequiredForEstablishmentOrMaintenance
    sumAccordingToApprovedBudget : Prop) : Prop :=
  municipalityCoveredByDivision ∧ sumRequiredForEstablishmentOrMaintenance ∧ sumAccordingToApprovedBudget

/-- Section 102.1: establishment of a Cree regional force triggers treatment as a municipality. -/
def creeNationGovernmentMayEstablishAndMaintainRegionalPolice : Prop := True

def creeNationGovernmentDeemedMunicipality (hasEstablishedRegionalPolice : Prop) : Prop :=
  hasEstablishedRegionalPolice

inductive RegionalTransitionEffect where
  | amalgamateCreeVillageForces | integrateCreeVillagePersonnel | abolishOujeBougoumouForce
  | provideRegionalPoliceServicesInOujeBougoumou
  deriving DecidableEq

/-- Section 102.2: regional establishment triggers both amalgamation and Oujé-Bougoumou succession. -/
def regionalTransitionEffects (regionalForceEstablished : Bool) : List RegionalTransitionEffect :=
  if regionalForceEstablished then
    [.amalgamateCreeVillageForces, .integrateCreeVillagePersonnel, .abolishOujeBougoumouForce,
      .provideRegionalPoliceServicesInOujeBougoumou]
  else []

/-- Section 102.3: Cree Nation Government appoints, notifies the Minister, and uses the listed oaths. -/
def compliantCreeRegionalAppointment (_office : PoliceForceOffice)
    (appointedByCreeNationGovernment ministerNotified : Prop) : Prop :=
  appointedByCreeNationGovernment ∧ ministerNotified

def creeRegionalOathAdministrator : PoliceForceOffice → OathAdministrator
  | .director => .creeNationGovernmentChair
  | .otherMember => .creeRegionalPoliceDirector

def compliantCreeRegionalOaths (office : PoliceForceOffice)
    (administrator : OathAdministrator) (tookScheduleAAndBOaths : Prop) : Prop :=
  administrator = creeRegionalOathAdministrator office ∧ tookScheduleAAndBOaths

/-- Section 102.4: additional regional recruitment standards require the governments' agreement. -/
def additionalCreeHiringStandardApplicable
    (additionalToSection115FirstThree determinedByAgreementBetweenGovernments : Prop) : Prop :=
  additionalToSection115FirstThree ∧ determinedByAgreementBetweenGovernments

/-- Section 102.5: placing the force under another body requires Government agreement. -/
def mayPlaceCreeRegionalForceUnderAnotherBody (governmentAgrees : Prop) : Prop :=
  governmentAgrees

inductive CreeLand where
  | categoryIA | categoryIB | specialCategoryIB | otherCreeVillageLand
  | categoryIIOrIII (insideCategoryIPerimeter : Bool)

def creeRegionalLandCovered : CreeLand → Bool
  | .categoryIIOrIII inside => inside
  | _ => true

/-- Section 102.6(1)–(3): the statute requires delimitation under the land regime Act. -/
def creeRegionalJurisdictionOnLand (land : CreeLand) (delimitedUnderR13_1 : Prop) : Prop :=
  creeRegionalLandCovered land = true ∧ delimitedUnderR13_1

structure CreeWaters where
  frontsWaterBoundaryOfCategoryILands : Prop
  withinMiddleOfWatersIncludingIslandsAndOutcrops : Prop
  alreadyPartOfCategoryILands : Prop
  delimitedUnderR13_1 : Prop
  waterWidthMetres : Nat
  distanceFromShoreMetres : Nat
  bothGovernmentsAgreeToExtendedExercise : Prop

/-- Section 102.6(4): the beyond-1.5 km restriction applies when the water is over 3 km wide. -/
def mayExerciseCreeJurisdictionOnWaters (f : CreeWaters) : Prop :=
  f.frontsWaterBoundaryOfCategoryILands ∧ f.withinMiddleOfWatersIncludingIslandsAndOutcrops ∧
    ¬f.alreadyPartOfCategoryILands ∧ f.delimitedUnderR13_1 ∧
    (3000 < f.waterWidthMetres ∧ 1500 < f.distanceFromShoreMetres →
      f.bothGovernmentsAgreeToExtendedExercise)

def creeRegionalRoadOrAdjacentLandCovered (agreedRoadOrPath withinAgreedAdjacentArea : Prop) : Prop :=
  agreedRoadOrPath ∨ withinAgreedAdjacentArea

inductive ProtectedSureteTerritory where
  | chapais | chibougamau | lebelSurQuevillon | matagami
  | radissonAsOf20071114 | valcantonAsOf20071114 | villeboisAsOf20071114

/-- Section 102.7: shared provision of services outside Category I perimeters on specified lands. -/
def compliantSharedServicesArrangement (categoryIIOrIIIUnderAgreement22_1_6
    outsideCategoryIPerimeter collaboratesWithSurete termsAgreedAfterConsultation : Prop) : Prop :=
  categoryIIOrIIIUnderAgreement22_1_6 ∧ outsideCategoryIPerimeter ∧ collaboratesWithSurete ∧
    termsAgreedAfterConsultation

def sharedServicesAgreementMayAlterSureteJurisdiction (_territory : ProtectedSureteTerritory) :
    Prop := False

/-- Section 102.8: service provision spans the Police Act and the agreement. -/
def compliantCreeRegionalServices (providesPoliceActServices providesAgreedServices : Prop) : Prop :=
  providesPoliceActServices ∧ providesAgreedServices

/-- Section 102.9: agreement for Sûreté coverage in all or part of covered territory. -/
def creeGovernmentMayArrangeSureteServices
    (withinSection102_6Territory serviceUnderCreeRegionalJurisdiction : Prop) : Prop :=
  withinSection102_6Territory ∧ serviceUnderCreeRegionalJurisdiction

/-- Section 102.10: the Cree Nation Government may create the committee and assign administrative functions. -/
def creeGovernmentMayCreatePublicSecurityCommittee : Prop := True

def mayAssignPublicSecurityCommitteeFunction (committeeCreated concernsRegionalForceAdministration :
    Prop) : Prop := committeeCreated ∧ concernsRegionalForceAdministration

end QuebecLaw.Police.NaskapiAndCreePolice
