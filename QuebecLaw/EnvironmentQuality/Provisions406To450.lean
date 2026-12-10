namespace QuebecLaw.EnvironmentQuality.Provisions406To450

-- Sections 64.7–64.13
def tariffHearingComplies (publicNoticeWithTimeDateAndPlace affectedPersonsHeardOrOfferedOpportunity :
    Prop) : Prop :=
  publicNoticeWithTimeDateAndPlace ∧ affectedPersonsHeardOrOfferedOpportunity

def tariffInvestmentsConsidered (section645Application investmentsConsidered : Prop) : Prop :=
  section645Application → investmentsConsidered

def section644DecisionWithoutAppeal (section644Decision : Prop) : Prop := section644Decision

def newTariffChangeBarred (monthsSinceRequiredPublication : Nat) : Prop :=
  monthsSinceRequiredPublication < 12

def tariffPostingComplies (pricesVisible atFacilityEntrance : Prop) : Prop :=
  pricesVisible ∧ atFacilityEntrance

inductive TariffCostParty
  | municipality | producer
  deriving DecidableEq

def tariffCostRecipient (municipalBylawCoversCollectionOrRemoval : Bool) : TariffCostParty :=
  if municipalBylawCoversCollectionOrRemoval then .municipality else .producer

def eliminationPricesStatedSeparately (coveredContract separatelyStatesEliminationPrices : Prop) :
    Prop :=
  coveredContract → separatelyStatesEliminationPrices

-- Sections 65–65.5
def formerDisposalSiteApplicationComplies (coveredApplication accompanyingQualifiedStudy
    addressesStatutoryPurposes : Prop) : Prop :=
  coveredApplication → accompanyingQualifiedStudy ∧ addressesStatutoryPurposes

def formerDisposalSiteNoticeRequired (commissionedStudy informedOfConfirmedMaterials : Prop) :
    Prop :=
  commissionedStudy ∧ informedOfConfirmedMaterials

def formerDisposalSiteMeasuresMayBeRequested (analyzingCoveredApplication : Prop) : Prop :=
  analyzingCoveredApplication

def landUseRestrictionNoticeRequired (authorizationIssued prescribesLandUseRestrictions : Prop) :
    Prop :=
  authorizationIssued ∧ prescribesLandUseRestrictions

def landUseRestrictionsOpposable (noticeRegistered : Prop) : Prop := noticeRegistered

def residualMaterialsNeighbourNoticeRequired (section65Study materialsAtPropertyLine
    gasMigrationOutside seriousRiskOfGasMigration : Prop) : Prop :=
  section65Study ∧ (materialsAtPropertyLine ∨ gasMigrationOutside ∨ seriousRiskOfGasMigration)

def residualMaterialsRemovalNoticeEligible (section65PersonOrOwner removalWorkComplete
    subsequentStudySentToMinister confirmsNoMaterials : Prop) : Prop :=
  section65PersonOrOwner ∧ removalWorkComplete ∧ subsequentStudySentToMinister ∧ confirmsNoMaterials

def substituteRegistrationAndCostsAvailable (noticeRequired requiredPersonFailedToApply : Prop) :
    Prop :=
  noticeRequired ∧ requiredPersonFailedToApply

-- Sections 66, 68.1 and 70
def residualMaterialsDepositProhibited (depositDischargeOrAllowance siteAuthorized : Prop) : Prop :=
  depositDischargeOrAllowance ∧ ¬ siteAuthorized

def unauthorizedResidualMaterialsDuty (ownerLesseeOrPersonInCharge unauthorizedDepositOrDischarge :
    Prop) : Prop :=
  ownerLesseeOrPersonInCharge ∧ unauthorizedDepositOrDischarge

def residualMaterialsInformationDue (generatesDeliversOrTakesCharge ministerRequestedCoveredInfo :
    Prop) : Prop :=
  generatesDeliversOrTakesCharge ∧ ministerRequestedCoveredInfo

def disposalFacilityClassificationPower (residualMaterialsElimination subjectIsFacilityOrMaterials :
    Prop) : Prop :=
  residualMaterialsElimination ∧ subjectIsFacilityOrMaterials

-- Sections 70.1–70.17, operative administrative gates.
def hazardousSituationOrderGate (ministerConsidersRiskOfHarm possessionOrCustody : Prop) : Prop :=
  ministerConsidersRiskOfHarm ∧ possessionOrCustody

def hazardousOrderNotificationComplies (consideredReportsAttached priorNoticeAndOrderToPublicHealth
    priorNoticeAndOrderToLocalClerk : Prop) : Prop :=
  consideredReportsAttached ∧ priorNoticeAndOrderToPublicHealth ∧
    priorNoticeAndOrderToLocalClerk

def hazardousPossessionInformationDue (personPossessesMaterial ministerRequestedInfoOrDocument :
    Prop) : Prop :=
  personPossessesMaterial ∧ ministerRequestedInfoOrDocument

def accidentalReleaseRecoveryDutyApplies (responsibleForAccidentalRelease regulatoryException :
    Prop) : Prop :=
  responsibleForAccidentalRelease ∧ ¬ regulatoryException

def accidentalReleaseStudyRequired (responsibleForAccidentalRelease prescribedCase : Prop) : Prop :=
  responsibleForAccidentalRelease ∧ prescribedCase

def accidentalReleaseNeighbourNoticeRequired (responsibleForAccidentalRelease
    informedOfMaterialsAtBoundary informedOfSeriousExternalMigrationRiskCompromisingWater : Prop) :
    Prop :=
  responsibleForAccidentalRelease ∧
    (informedOfMaterialsAtBoundary ∨ informedOfSeriousExternalMigrationRiskCompromisingWater)

def accidentalReleaseRegistrationRequired (responsibleForAccidentalRelease prescribedCase : Prop) :
    Prop :=
  responsibleForAccidentalRelease ∧ prescribedCase

def decontaminationNoticeEligible (section7054PersonOrOwner decontaminated
    subsequentStudyFindsNoHazardousMaterials : Prop) : Prop :=
  section7054PersonOrOwner ∧ decontaminated ∧ subsequentStudyFindsNoHazardousMaterials

def hazardousResidualMaterialClassified (hazardous discarded repurposedBeyondSimilarUse
    outdatedFromFutureUse prescribedListedMaterial : Prop) : Prop :=
  hazardous ∧ (discarded ∨ repurposedBeyondSimilarUse ∨ outdatedFromFutureUse ∨
    prescribedListedMaterial)

def hazardousResidualRegisterRequired (possessesHazardousResidualMaterial
    naturalPersonUsedExclusivelyPersonalDomesticOrFamily : Prop) : Prop :=
  possessesHazardousResidualMaterial ∧ ¬ naturalPersonUsedExclusivelyPersonalDomesticOrFamily

def hazardousAnnualReportComplies (section706Applies prescribedActivity
    timelyReportToMinister withPrescribedInfo signedAccuracyAttestation : Prop) : Prop :=
  section706Applies → prescribedActivity →
    timelyReportToMinister ∧ withPrescribedInfo ∧ signedAccuracyAttestation

def hazardousAuthorizationSubdivisionApplies (hazardousManagementAuthorization : Prop) : Prop :=
  hazardousManagementAuthorization

def hazardousRetentionAuthorizationRequired (months : Nat)
    (possessesHazardousResidualMaterial : Prop) : Prop :=
  possessesHazardousResidualMaterial ∧ 24 < months

def hazardousRetentionPlanComplies (regulationCompliantPlan signedAccuracyAttestation : Prop) :
    Prop :=
  regulationCompliantPlan ∧ signedAccuracyAttestation

def hazardousActivityAuthorizationRequired (classifiedFirstParagraphActivity
    otherHazardousActivityLikelyToReleaseContaminantsOrAlterEnvironment : Prop) : Prop :=
  classifiedFirstParagraphActivity ∨ otherHazardousActivityLikelyToReleaseContaminantsOrAlterEnvironment

def hazardousAuthorizationMaterialsSpecified (materialsListed classesSpecified : Prop) : Prop :=
  materialsListed ∨ classesSpecified

def firstParagraphHazardousAuthorizationTermComplies (years : Nat) : Prop := years ≤ 5

end QuebecLaw.EnvironmentQuality.Provisions406To450
