namespace QuebecLaw.LandUsePlanning.Provisions721To765

inductive SpecialMunicipality where
  | laval | mirabel | gatineau | montreal | quebec | longueuil | levis
  | ilesDeLaMadeleine | laTuque
  deriving DecidableEq

inductive RcmProvisionExclusion where
  | chapterTwoOneBylawsExcept79One
  | divisionTwoOfChapterTwoOne
  deriving DecidableEq

def excludedRcmProvisions : SpecialMunicipality → RcmProvisionExclusion
  | .laval | .mirabel | .gatineau | .levis => .chapterTwoOneBylawsExcept79One
  | _ => .divisionTwoOfChapterTwoOne

inductive CouncilCapacity where
  | localCouncil | agglomerationCouncil
  deriving DecidableEq

def rcmCouncilCapacity : SpecialMunicipality → CouncilCapacity
  | .laval | .mirabel | .gatineau | .levis => .localCouncil
  | _ => .agglomerationCouncil

private def dualStatusScope (municipality : SpecialMunicipality) (actualCity : SpecialMunicipality)
    (applicableLocalProvision applicableRcmProvision fallsWithinStatutoryExclusion : Prop) : Prop :=
  actualCity = municipality ∧
    (applicableLocalProvision ∨ (applicableRcmProvision ∧ ¬ fallsWithinStatutoryExclusion))

/-- Section 252. This Act applies despite inconsistent municipal charter or special Act. -/
def planningActPrevailsOverMunicipalInstrument
    (municipalCharterOrSpecialAct inconsistentWithThisAct : Prop) : Prop :=
  municipalCharterOrSpecialAct ∧ inconsistentWithThisAct

/-- Section 253. Legacy references redirect to equivalent provision of this Act. -/
def legacyStatutoryReferenceUpdated
    (referenceInCoveredInstrument refersToProvisionRepealedByAct equivalentProvisionIdentified : Prop) : Prop :=
  referenceInCoveredInstrument ∧ refersToProvisionRepealedByAct ∧ equivalentProvisionIdentified

/-- Section 254. Repeal or amendment of approval-dependent legacy by-law follows this Act. -/
def legacyBylawChangeCompliant
    (repealsOrAmendsBylaw requiredApprovalUnderSupersededLaw actionConformsToThisAct : Prop) : Prop :=
   (repealsOrAmendsBylaw ∧ requiredApprovalUnderSupersededLaw) → actionConformsToThisAct

/-- Section 255. Preserves pre-Act plans/by-laws until duly modified or displaced. -/
def legacyPlanContinues
    (dealsWithMatterWithinAct effectiveBeforeActCommenced replacedAmendedRepealedOrInoperativeInConformityWithAct : Prop) : Prop :=
  dealsWithMatterWithinAct ∧ effectiveBeforeActCommenced ∧ ¬ replacedAmendedRepealedOrInoperativeInConformityWithAct

/-- Section 256. Maintains qualifying pre-existing commissions until referenced resolution. -/
def legacyJointCommissionContinues
    (constitutedUnderFormerMunicipalCodeOrCitiesAndTownsAct sectionFourResolutionAdopted : Prop) : Prop :=
  constitutedUnderFormerMunicipalCodeOrCitiesAndTownsAct ∧ ¬ sectionFourResolutionAdopted

/-- Section 256.1. Size-based refusal bar for documented historically uncadastrated land with qualifying lot outcome. -/
def uncadastratedParcelSizeRefusalBar
    (notSeparateLotsAtReferenceDate publishedBoundaryDescriptionByReferenceDate compliedWithApplicableThenCadastralDimensions singleLotPerOriginalLot refusalSolelyForCurrentAreaOrDimensions : Prop) : Prop :=
  notSeparateLotsAtReferenceDate ∧ publishedBoundaryDescriptionByReferenceDate ∧ compliedWithApplicableThenCadastralDimensions ∧ singleLotPerOriginalLot ∧ refusalSolelyForCurrentAreaOrDimensions

/-- Section 256.2. Size-based refusal bar for land with qualifying historic structure, unaffected by later disaster destruction. -/
def existingStructureParcelSizeRefusalBar
    (notSeparateLotsAtReferenceDate lawfulOrAcquiredRightStructureAtReferenceDate singleLotPerOriginalLot refusalSolelyForCurrentAreaOrDimensions : Prop) : Prop :=
  notSeparateLotsAtReferenceDate ∧ lawfulOrAcquiredRightStructureAtReferenceDate ∧ singleLotPerOriginalLot ∧ refusalSolelyForCurrentAreaOrDimensions

/-- Section 256.3. Size-based refusal bar for qualifying public-acquisition remainder. -/
def publicAcquisitionRemainderRefusalBar
    (publicUtilityPartialAcquisitionByAuthorizedPerson previouslyConformingOrEligibleUnder256OneOrTwo singleLotPerOriginalLot refusalSolelyForCurrentAreaOrDimensions : Prop) : Prop :=
  publicUtilityPartialAcquisitionByAuthorizedPerson ∧ previouslyConformingOrEligibleUnder256OneOrTwo ∧ singleLotPerOriginalLot ∧ refusalSolelyForCurrentAreaOrDimensions

/-- Section 256.4. Protects structure, work, use or lot rendered nonconforming by qualifying acquisition. -/
def publicAcquisitionAcquiredRights
    (previouslyConformingOrProtected partialAcquisitionForPublicServiceByExpropriationPowerHolder resultingNonconformity : Prop) : Prop :=
  previouslyConformingOrProtected ∧ partialAcquisitionForPublicServiceByExpropriationPowerHolder ∧ resultingNonconformity

/-- Section 256.5. Municipal by-law may allow reinstatement subject to siting and protective conditions. -/
def publicAcquisitionReinstatementPermissible
    (qualifyingPublicServiceAcquisition preAcquisitionLawfulOrProtected remainderOrNecessarilyAdjacent harmsNeighbourOwnership increasesPublicSafetyOrHealthRisk harmsEnvironmentOrGeneralWellBeing : Prop) : Prop :=
  qualifyingPublicServiceAcquisition ∧ preAcquisitionLawfulOrProtected ∧ remainderOrNecessarilyAdjacent ∧ ¬ (harmsNeighbourOwnership ∨ increasesPublicSafetyOrHealthRisk ∨ harmsEnvironmentOrGeneralWellBeing)

/-- Section 264. Laval subject to adapted local and RCM rules, with excepted Chapter II.1 by-laws and role substitution. -/
def lavalDualPlanningStatus
    (city : SpecialMunicipality) (localProvision rcmProvision excludedByChapterRule : Prop) : Prop :=
  dualStatusScope .laval city localProvision rcmProvision excludedByChapterRule

/-- Section 264.0.1. Mirabel local/RCM dual status, exceptions, deemed conformity and special-program modifications. -/
def mirabelDualPlanningStatus
    (city : SpecialMunicipality) (localProvision rcmProvision excludedByChapterRule : Prop) : Prop :=
  dualStatusScope .mirabel city localProvision rcmProvision excludedByChapterRule

/-- Section 264.0.2. Gatineau local and adapted RCM functions, with by-law exclusion and deemed conformity. -/
def gatineauDualPlanningStatus
    (city : SpecialMunicipality) (localProvision rcmProvision excludedByChapterRule : Prop) : Prop :=
  dualStatusScope .gatineau city localProvision rcmProvision excludedByChapterRule

/-- Section 264.0.3. Montréal dual status, charter-specific borough review and agglomeration function. -/
def montrealDualPlanningStatus
    (city : SpecialMunicipality) (localProvision rcmProvision excludedByDivisionRule : Prop) : Prop :=
  dualStatusScope .montreal city localProvision rcmProvision excludedByDivisionRule

/-- Section 264.0.4. Québec dual status, charter-specific borough review and agglomeration function. -/
def quebecDualPlanningStatus
    (city : SpecialMunicipality) (localProvision rcmProvision excludedByDivisionRule : Prop) : Prop :=
  dualStatusScope .quebec city localProvision rcmProvision excludedByDivisionRule

/-- Section 264.0.5. Longueuil dual status and adapted agglomeration and borough rules. -/
def longueuilDualPlanningStatus
    (city : SpecialMunicipality) (localProvision rcmProvision excludedByDivisionRule : Prop) : Prop :=
  dualStatusScope .longueuil city localProvision rcmProvision excludedByDivisionRule

/-- Section 264.0.6. Lévis dual status with charter borough caveat and deemed conformity. -/
def levisDualPlanningStatus
    (city : SpecialMunicipality) (localProvision rcmProvision excludedByChapterRule : Prop) : Prop :=
  dualStatusScope .levis city localProvision rcmProvision excludedByChapterRule

/-- Section 264.0.7. Îles-de-la-Madeleine dual status and statutory agglomeration functions. -/
def ilesDeLaMadeleineDualPlanningStatus
    (city : SpecialMunicipality) (localProvision rcmProvision excludedByDivisionRule : Prop) : Prop :=
  dualStatusScope .ilesDeLaMadeleine city localProvision rcmProvision excludedByDivisionRule

/-- Section 264.0.8. La Tuque dual status and statutory agglomeration functions. -/
def laTuqueDualPlanningStatus
    (city : SpecialMunicipality) (localProvision rcmProvision excludedByDivisionRule : Prop) : Prop :=
  dualStatusScope .laTuque city localProvision rcmProvision excludedByDivisionRule

/-- Section 264.0.9. Listed cities may combine RCM plan and planning program. -/
def integratedDocumentPermitted
    (listedCity documentContainsRcmPlanAndPlanningProgramProvisions : Prop) : Prop :=
  listedCity ∧ documentContainsRcmPlanAndPlanningProgramProvisions

/-- Section 265. Covered municipalities’ letters patent may vary planning preparation, adoption or commencement. -/
def lettersPatentSpecialPlanningTermsAvailable
    (coveredAirportVicinityOrHautSaguenayMunicipality qualifyingLettersPatent plansProgramOrListedBylaw : Prop) : Prop :=
  coveredAirportVicinityOrHautSaguenayMunicipality ∧ qualifyingLettersPatent ∧ plansProgramOrListedBylaw

/-- Section 266. Exclusion north of 55th parallel and specified Category I lands south of it. -/
def territorialApplicationExcluded
    (northOf55thParallel qualifyingCategoryILandSouthOf55th : Prop) : Prop :=
  northOf55thParallel ∨ qualifyingCategoryILandSouthOf55th

/-- Section 267. Designated minister responsible for listed instruments and must consult concerned ministers. -/
def ministerialPreparationCompliant
    (coveredInterventionOrInstrument designatedMinisterResponsible consultedOtherConcernedMinisters : Prop) : Prop :=
  coveredInterventionOrInstrument → designatedMinisterResponsible ∧ consultedOtherConcernedMinisters

/-- Section 267.1. Minister considers agricultural planning objectives and distance parameters, subject to metropolitan exception. -/
def agriculturalOpinionCompliant
    (opinionUnderGovernmentPolicy onAgriculturalZoneDocument metropolitanPlanOrRelated consideredSectionFiveAgriculturalObjectives consideredSeparationParameterConsistency : Prop) : Prop :=
   (opinionUnderGovernmentPolicy ∧ onAgriculturalZoneDocument ∧ ¬ metropolitanPlanOrRelated) → consideredSectionFiveAgriculturalObjectives ∧ consideredSeparationParameterConsistency

/-- Section 268. General responsibility for application assigned to Minister. -/
def ministerResponsibleForAct
    (applicationOfThisAct : Prop) : Prop :=
  applicationOfThisAct

/-- Sections 256.1 and 256.2. Date inputs are ordered chronological encodings;
the day before the first interim by-law takes effect is supplied as an actual calendar day. -/
def cadastralReferenceDate (dayBeforeFirstInterimBylawIfAny : Option Nat) : Nat :=
  max 19821130 (dayBeforeFirstInterimBylawIfAny.getD 19821130)

/-- Section 256.5. A qualifying expropriator request generally requires a reinstatement by-law. -/
def reinstatementResponseCompliant (qualifyingRequest adoptedBylaw
    councilConcludesNoAuthorizationCanMeetCriteria refusalNoticeWithGroundsSent : Prop) : Prop :=
  qualifyingRequest → adoptedBylaw ∨
    (councilConcludesNoAuthorizationCanMeetCriteria ∧ refusalNoticeWithGroundsSent)

/-- Sections 264 to 264.0.8. Specified adopted city/municipal by-laws are deemed conforming. -/
def specialMunicipalityBylawDeemedConforming (qualifiedPlanningProgramOrBylawAction
    adoptedByApplicableLocalCouncil : Prop) : Prop :=
  qualifiedPlanningProgramOrBylawAction ∧ adoptedByApplicableLocalCouncil

/-- Sections 264 and 264.0.1. Standalone special program variation ends once a planning program is in force. -/
def independentSpecialProgramAllowed (lavalOrMirabel planningProgramInForce
    specialProgramStatesGeneralDevelopmentPolicyAims : Prop) : Prop :=
  lavalOrMirabel ∧ ¬ planningProgramInForce ∧ specialProgramStatesGeneralDevelopmentPolicyAims

def specialDevelopmentAreaElectorateAllowed (lavalOrMirabel rcmPlanDefinesGrouping
    specialProgramEffectiveForZones : Prop) : Prop :=
  lavalOrMirabel ∧ rcmPlanDefinesGrouping ∧ specialProgramEffectiveForZones

/-- Sections 264.0.3 to 264.0.5. Borough by-laws have adapted RCM conformity review. -/
def adaptedBoroughConformityReviewApplies (montrealQuebecOrLongueuil bylawAdoptedByBorough :
    Prop) : Prop :=
  montrealQuebecOrLongueuil ∧ bylawAdoptedByBorough

def montrealCityCouncilExercises148ZeroTwentyOne (immovableWithinCity : Prop) : Prop :=
  immovableWithinCity

/-- Agglomeration territory for special municipalities whose RCM functions are allocated there. -/
def agglomerationTerritoryDeemedForRcmFunctions (city : SpecialMunicipality) : Prop :=
  rcmCouncilCapacity city = .agglomerationCouncil

/-- Section 264.0.9. The revised combined document starts the two-year replacement window.
The exact calendar deadline is supplied. -/
def combinedDocumentReplacementCompliant (listedCity coveredReplacementBylaw
    followsAdaptedSection110TenOne withinTwoYearsAfterRevisedDocumentEnteredForce : Prop) : Prop :=
  (listedCity ∧ coveredReplacementBylaw) →
    followsAdaptedSection110TenOne ∧ withinTwoYearsAfterRevisedDocumentEnteredForce

/-- Section 267. Designated minister may delegate powers, duties or functions under §§149–165. -/
def ministerialDelegationAuthorized (designatedMinister anotherMinisterOrStateAgency
    delegatedFunctionWithin149Through165 : Prop) : Prop :=
  designatedMinister ∧ anotherMinisterOrStateAgency ∧ delegatedFunctionWithin149Through165

end QuebecLaw.LandUsePlanning.Provisions721To765
