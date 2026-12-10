namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions252To301

/-- Verify the archived version and any later enactments affecting the case. -/
structure Context where
  applicableEditionVerified : Prop

inductive MiningInstrument where
  | explorationLicence | productionLease | undergroundReservoirLease
  | brineAuthorization | geophysicalLicence | drillingLicence
  | completionLicence | conversionLicence
  deriving DecidableEq

inductive TransitionedInstrument where
  | explorationLicence | productionLicence | storageLicence | brineAuthorization
  | geophysicalOrGeochemicalAuthorization | drillingAuthorization
  | completionAuthorization | reconditioningAuthorization
  deriving DecidableEq

/-- Sections 269–274 and 276–277. The date and term inputs refer to 20 September 2018. -/
def deemedInstrument (c : Context) (kind : MiningInstrument)
    (issuedUnderMiningAct inForceOnTransition unexpiredTerm : Prop)
    (result : TransitionedInstrument) : Prop :=
  c.applicableEditionVerified ∧ issuedUnderMiningAct ∧
    match kind with
    | .explorationLicence => inForceOnTransition ∧ unexpiredTerm ∧ result = .explorationLicence
    | .productionLease => inForceOnTransition ∧ unexpiredTerm ∧ result = .productionLicence
    | .undergroundReservoirLease => inForceOnTransition ∧ unexpiredTerm ∧ result = .storageLicence
    | .brineAuthorization => inForceOnTransition ∧ result = .brineAuthorization
    | .geophysicalLicence => inForceOnTransition ∧ result = .geophysicalOrGeochemicalAuthorization
    | .drillingLicence => inForceOnTransition ∧ result = .drillingAuthorization
    | .completionLicence => result = .completionAuthorization
    | .conversionLicence => result = .reconditioningAuthorization

/-- Section 269. Days run from 20 September 2018. -/
def explorationNoticeTimely (c : Context) (coveredExplorationHolder written landownerNotified
    localMunicipalityNotified regionalCountyMunicipalityNotified : Prop) (daysAfterTransition : Nat) : Prop :=
  c.applicableEditionVerified ∧ coveredExplorationHolder ∧ written ∧ landownerNotified ∧
    localMunicipalityNotified ∧ regionalCountyMunicipalityNotified ∧ daysAfterTransition ≤ 60

/-- Section 272. Extra authorizations are required if the holder had yet to begin. -/
def subsequentBrineAuthorizationsRequired (c : Context)
    (transitionedHolder hadBegunOnTransition : Prop) : Prop :=
  c.applicableEditionVerified ∧ transitionedHolder ∧ ¬ hadBegunOnTransition

/-- Section 275. Days run from 20 September 2018. -/
def closureSubmissionTimely (c : Context) (miningRightHolder notPermanentlyClosedOnTransition
    planSubmittedToMinister guaranteeSubmittedToMinister : Prop) (daysAfterTransition : Nat) : Prop :=
  c.applicableEditionVerified ∧ miningRightHolder ∧ notPermanentlyClosedOnTransition ∧
    planSubmittedToMinister ∧ guaranteeSubmittedToMinister ∧ daysAfterTransition ≤ 90

/-- Section 278. Continuation of the named natural gas use lease. -/
def gasUseLeaseContinues (c : Context) (leaseNumber : String) (unexpired : Prop) : Prop :=
  c.applicableEditionVerified ∧ leaseNumber = "1997BU701" ∧ unexpired

/-- Section 279. Days run from 20 September 2018. -/
def monitoringCommitteeEstablishedTimely (c : Context)
    (holderUnderSections269To271 committeeMeetsSection28 : Prop) (daysAfterTransition : Nat) : Prop :=
  c.applicableEditionVerified ∧ holderUnderSections269To271 ∧ committeeMeetsSection28 ∧
    daysAfterTransition ≤ 90

/-- Section 280. Inputs classify the listed applications pending on 20 September 2018. -/
def pendingApplicationGovernedByAct (c : Context)
    (withinListedClasses pendingOnTransition : Prop) : Prop :=
  c.applicableEditionVerified ∧ withinListedClasses ∧ pendingOnTransition

/-- Section 281. Existing public register entries for applicable rights carry over. -/
def petroleumRightDeemedRegistered (c : Context)
    (miningActPetroleumRight enteredInMiningRightsRegister : Prop) : Prop :=
  c.applicableEditionVerified ∧ miningActPetroleumRight ∧ enteredInMiningRightsRegister

/-- Section 282. This models the shared continuation gate in the French and English texts. -/
def legacyDelegationContinues (c : Context) (section143OrderMade : Prop) : Prop :=
  c.applicableEditionVerified ∧ ¬ section143OrderMade

/-- Section 283. The same order is deemed to have also been made under section 142. -/
def orderDeemedAlsoMadeUnderSection142 (c : Context)
    (madeUnderMiningAct304 petroleumRelated contraryContext : Prop) : Prop :=
  c.applicableEditionVerified ∧ madeUnderMiningAct304 ∧ petroleumRelated ∧ ¬ contraryContext

/-- Section 284. Classified temporal input covers the statutory 18 months following adoption. -/
def priorPlanningProvisionContinues (c : Context)
    (within18MonthsOfRelevantDirections petroleumResources : Prop) : Prop :=
  c.applicableEditionVerified ∧ within18MonthsOfRelevantDirections ∧ petroleumResources

/-- Section 285. The section 31 work exemption and deemed suspension share this gate. -/
def section31WorkExemptionApplies (c : Context)
    (explorationLicenceHolder withinGovernmentExemptionPeriod : Prop) : Prop :=
  c.applicableEditionVerified ∧ explorationLicenceHolder ∧ withinGovernmentExemptionPeriod

/-- Section 286. This provision supplies a temporary reading of section 13. -/
def temporaryLicenceExclusion (c : Context) (section43Of2016Chapter1InForce
    classifiedExceptionalGeologicalSite catholicCemeteryLand nonCatholicCemeteryLand
    indigenousCemetery : Prop) : Prop :=
  c.applicableEditionVerified ∧ ¬ section43Of2016Chapter1InForce ∧
    (classifiedExceptionalGeologicalSite ∨ catholicCemeteryLand ∨ nonCatholicCemeteryLand ∨
      indigenousCemetery)

/-- Section 287. Date inputs preserve the statute's exclusive and inclusive cutoffs. -/
def transitionalRegulationAuthorized (c : Context)
    (necessaryForImplementation madeBefore20March2020 : Prop) : Prop :=
  c.applicableEditionVerified ∧ necessaryForImplementation ∧ madeBefore20March2020

def transitionalRetroactivityAuthorized (c : Context)
    (necessaryForImplementation madeBefore20March2020 providedByRegulation
      startsOnOrAfter20September2018 : Prop) : Prop :=
  transitionalRegulationAuthorized c necessaryForImplementation madeBefore20March2020 ∧
    providedByRegulation ∧ startsOnOrAfter20September2018

/-- Section 288. Verify the application of the three statutes that qualify this Act. -/
def subjectToNorthernStatutes (c : Context)
    (landRegimeRespected jamesBayAgreementActRespected northeasternAgreementActRespected : Prop) : Prop :=
  c.applicableEditionVerified ∧ landRegimeRespected ∧ jamesBayAgreementActRespected ∧
    northeasternAgreementActRespected

/-- Section 289. Ministerial portfolio in the archived version. -/
def chargedWithAdministration (c : Context) (ministerPortfolio : String) : Prop :=
  c.applicableEditionVerified ∧ ministerPortfolio = "Economy, Innovation and Energy"

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions252To301
