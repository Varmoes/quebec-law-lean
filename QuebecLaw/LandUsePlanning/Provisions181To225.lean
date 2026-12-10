namespace QuebecLaw.LandUsePlanning.Provisions181To225

-- Sections 60–63.3
def concordanceDefaultReportRequired (bodyAscertainedDefault requiredConcordanceForItsPlan : Prop) :
    Prop :=
  bodyAscertainedDefault ∧ requiredConcordanceForItsPlan

def interimControlProcessGate (draftAmendmentOrRevision imminentDraftIntentByResolution : Prop) :
    Prop :=
  draftAmendmentOrRevision ∨ imminentDraftIntentByResolution

def quebecMetropolitanCouncilVote (support total levisSupport levisTotal
    namedCountySupport namedCountyTotal : Nat) : Prop :=
  support ≤ total ∧ levisSupport ≤ levisTotal ∧ namedCountySupport ≤ namedCountyTotal ∧
    2 * total ≤ 3 * support ∧ levisTotal < 2 * levisSupport ∧
    namedCountyTotal < 2 * namedCountySupport

def resolutionPartnerBody (municipalityInResponsibleTerritory metropolitanPlanProcedure
    countyOverlapsMetropolitanTerritory countyPlanProcedure
    metropolitanCommunityAffectedByCountyPlan : Prop) : Prop :=
  municipalityInResponsibleTerritory ∨
    (metropolitanPlanProcedure ∧ countyOverlapsMetropolitanTerritory) ∨
    (countyPlanProcedure ∧ metropolitanCommunityAffectedByCountyPlan)

def interimResolutionProhibitionAvailable (classifiedActivity cultivatedLandAgriculture
    orderedMunicipalWaterOrSewerInExistingPublicStreet qualifyingDistributionNetwork
    stateLandForestOrWildlifeManagement qualifyingCadastre : Prop) : Prop :=
  classifiedActivity ∧ ¬ (cultivatedLandAgriculture ∨
    orderedMunicipalWaterOrSewerInExistingPublicStreet ∨ qualifyingDistributionNetwork ∨
    stateLandForestOrWildlifeManagement ∨ qualifyingCadastre)

def section63OfficerDesignationValid (designated municipalityConsents : Prop) : Prop :=
  designated ∧ municipalityConsents

/-- Common conflict rule for an RCM resolution under section 63.1 or
    an RCM by-law under section 71.0.5. -/
def countyInterimProvisionWithoutEffect (sameActivityAndMetropolitanArea countyProhibits
    countyAllowsByPermit metroProhibits metroAllowsByPermit differentTermsOrOfficers : Prop) :
    Prop :=
  sameActivityAndMetropolitanArea ∧
    ((countyProhibits ∧ metroAllowsByPermit) ∨
      (countyAllowsByPermit ∧
        (metroProhibits ∨ (metroAllowsByPermit ∧ differentTermsOrOfficers))))

def bylawPartnerBody (metropolitanPlanProcedure countyLocatedInMetro countyPlanProcedure
    metroAffectedByCountyPlan localMunicipalityInCounty : Prop) : Prop :=
  (metropolitanPlanProcedure ∧ countyLocatedInMetro) ∨
    (countyPlanProcedure ∧ (metroAffectedByCountyPlan ∨ localMunicipalityInCounty))

def additionalSection66PartnerBody (contiguousCounty metropolitanPlanProcedure
    localMunicipalityInMetro : Prop) : Prop :=
  contiguousCounty ∨ (metropolitanPlanProcedure ∧ localMunicipalityInMetro)

-- Sections 64–72
def interimBylawCopyDutyComplies (adopted certifiedBylawAndAdoptingResolutionSent
    addressedToMinisterAndAllPartners : Prop) : Prop :=
  adopted → certifiedBylawAndAdoptingResolutionSent ∧ addressedToMinisterAndAllPartners

def governmentPolicyOpinionComplies (daysAfterReceipt : Nat)
    (opinionNotified inconsistent reasonsIncluded partnersSentCopy : Prop) : Prop :=
  daysAfterReceipt ≤ 45 ∧ opinionNotified ∧ (inconsistent → reasonsIncluded ∧ partnersSentCopy)

def interimBylawCommencementGate (positiveOpinionNotified statutoryExpiryRouteSatisfied : Prop) :
    Prop :=
  positiveOpinionNotified ∨ statutoryExpiryRouteSatisfied

inductive InterimBylawChange
  | amendment | repeal
  deriving DecidableEq

def interimBylawChangeCrossReferences : InterimBylawChange → List String
  | .amendment => ["64", "65", "66"]
  | .repeal => ["64(5)", "66(2)", "66(3)"]

def municipalPermitBarredByInterimControl (prohibited conditionalAuthorizationRequired
    authorizedAsRequired : Prop) : Prop :=
  prohibited ∨ (conditionalAuthorizationRequired ∧ ¬ authorizedAsRequired)

/-- Days are elapsed from passage of the original resolution. A missing
    commencement date leaves the outer deadline in effect. -/
def interimResolutionExpiryDay (relatedBylawAdoptedWithin90 : Bool)
    (bylawCommencement ministerialDeadline : Option Nat) : Nat :=
  if relatedBylawAdoptedWithin90 then
    let outerDeadline := ministerialDeadline.getD 180
    min (bylawCommencement.getD outerDeadline) outerDeadline
  else 90

def amendedPlanInterimBylawCeases (lastRequiredConcordanceBylawInForce : Prop) : Prop :=
  lastRequiredConcordanceBylawInForce

def metropolitanAmendmentConcordanceIdentified (localBylawRequiredForConsequentCountyPlanAmendment :
    Prop) : Prop :=
  localBylawRequiredForConsequentCountyPlanAmendment

def revisedMetropolitanPlanInterimBylawCeases (determinedCountyPlanNeedsNoAmendment
    lastConsequentConcordanceBylawInForce : Prop) : Prop :=
  determinedCountyPlanNeedsNoAmendment ∨ lastConsequentConcordanceBylawInForce

def countyMayReviewWorks (section46Works withinMunicipalityWithInterimMeasures : Prop) : Prop :=
  section46Works ∧ withinMunicipalityWithInterimMeasures

def agriculturalInterimBylawOpinionComplies (coveredCountyPlanBylaw
    considersSection5Guidelines agriculturalOdourStandards specifiesSeparationParameters : Prop) :
    Prop :=
  coveredCountyPlanBylaw → considersSection5Guidelines ∧
    (agriculturalOdourStandards → specifiesSeparationParameters)

def revisedCountyPlanInterimBylawExpiry (lastRequiredConcordanceDate
    nonAmendmentDeterminationDate : Option Nat) : Option Nat :=
  match lastRequiredConcordanceDate, nonAmendmentDeterminationDate with
  | some concordance, some determination => some (max concordance determination)
  | some concordance, none => some concordance
  | none, some determination => some determination
  | none, none => none

-- Sections 73–75.0.2
def nationalPlanningAssessmentComplies (stateAssessed progressMeasured adoptedTargetsAndIndicators :
    Prop) : Prop :=
  stateAssessed ∧ progressMeasured ∧ adoptedTargetsAndIndicators

def nationalPlanningReportIntervalYears : Nat := 4

def nationalPlanningReportContents (statusReport targetAchievementReport : Prop) : Prop :=
  statusReport ∧ targetAchievementReport

def ministerMayRequestPlanningReportMaterial (responsibleBodyOrMunicipality necessaryForReport :
    Prop) : Prop :=
  responsibleBodyOrMunicipality ∧ necessaryForReport

def nationalPlanningReportTablingTimely (assemblyNotSitting : Bool)
    (monthsFromPeriodEnd daysFromResumption : Nat) : Prop :=
  if assemblyNotSitting then daysFromResumption ≤ 15 else monthsFromPeriodEnd ≤ 6

def nationalPlanningPolicyConsultationComplies (municipalSectorConsulted relevantCivilSocietyConsulted
    indigenousConsultationRequired concernedIndigenousCommunitiesConsulted : Prop) : Prop :=
  municipalSectorConsulted ∧ relevantCivilSocietyConsulted ∧
    (indigenousConsultationRequired → concernedIndigenousCommunitiesConsulted)

-- Sections 75.1–76
def jointCommissionOrderComplies (members : Nat)
    (combinesTwoCountyTerritories fixesOrientationAndReportDeadlines : Prop) : Prop :=
  4 ≤ members ∧ members ≤ 8 ∧ combinesTwoCountyTerritories ∧ fixesOrientationAndReportDeadlines

def jointCommissionCompositionComplies (firstCountyMembers secondCountyMembers : Nat)
    (wardensIncluded otherCouncilMembersDulyAppointed : Prop) : Prop :=
  firstCountyMembers = secondCountyMembers ∧ wardensIncluded ∧ otherCouncilMembersDulyAppointed

def jointCommissionChairTermYears : Nat := 2

def commissionViceChairMayPreside (chairUnable chairVacant chairRequests : Prop) : Prop :=
  chairUnable ∨ chairVacant ∨ chairRequests

def jointCommissionInternalBylawPower (regulatesSittingsOrConductOfAffairs : Prop) : Prop :=
  regulatesSittingsOrConductOfAffairs

def jointCommissionVote (members present votesCast votesFor : Nat) : Prop :=
  votesFor ≤ votesCast ∧ votesCast ≤ present ∧ present ≤ members ∧
    members < 2 * present ∧ votesCast < 2 * votesFor

def countyMayAssignCommissionStaff (countyWithinCommissionTerritory servicesRequired : Prop) :
    Prop :=
  countyWithinCommissionTerritory ∧ servicesRequired

def jointOrientationsDocumentComplies (adoptedBeforeOrderDeadline addressesOrientationsAndActions
    promptlySentToMinisterAndCounties : Prop) : Prop :=
  adoptedBeforeOrderDeadline ∧ addressesOrientationsAndActions ∧ promptlySentToMinisterAndCounties

def jointCommissionMayExamine (planningMatterInCombinedTerritory ownInitiative
    competentCountyCouncilRequested : Prop) : Prop :=
  planningMatterInCombinedTerritory ∧ (ownInitiative ∨ competentCountyCouncilRequested)

def parallelCopyToJointCommissionRequired (coveredCountyPlanProcess statuteRequiresSecretaryCopy :
    Prop) : Prop :=
  coveredCountyPlanProcess ∧ statuteRequiresSecretaryCopy

inductive MinisterialOpinionSection
  | s51 | s537 | s564 | s5614 | s65
  deriving DecidableEq

def jointCommissionResponseDays : MinisterialOpinionSection → Nat
  | .s564 | .s5614 => 60
  | .s51 | .s537 | .s65 => 30

def jointCommissionReferralRequired (countyHasCommission statutoryException : Prop) : Prop :=
  countyHasCommission ∧ ¬ statutoryException

def jointCommissionFinalReportComplies (daysFromSubmissionOrResumption : Nat)
    (reportsToGovernmentBeforeOrderDeadline tabledByMinister : Prop) : Prop :=
  reportsToGovernmentBeforeOrderDeadline ∧ tabledByMinister ∧ daysFromSubmissionOrResumption ≤ 15

def unorganizedTerritoryBylawsComply (countyActsAsLocalMunicipality zoning subdivision building
    complementaryBylaws occupancyAndMaintenance demolitionComplies : Prop) : Prop :=
  countyActsAsLocalMunicipality → zoning ∧ subdivision ∧ building ∧ complementaryBylaws ∧
    occupancyAndMaintenance ∧ demolitionComplies

end QuebecLaw.LandUsePlanning.Provisions181To225
