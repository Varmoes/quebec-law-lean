import Std.Internal.Rat

namespace QuebecLaw.WildlifeConservation.ExclusiveRightsLeaseTermination

open Std.Internal (Rat)

def transferRequiresRenewalApplication (leaseExpiredBeforeCoveredTransferApplication : Prop) :
    Prop := leaseExpiredBeforeCoveredTransferApplication

def extensionDaysFollowingSaleOrTakingInPayment : Nat := 90

def transferFilingCompliant (ministerialFormFiled hypothecaryRightExercised proofAccompanies
    prescribedExaminationFeePaid : Prop) : Prop :=
  ministerialFormFiled ∧ (hypothecaryRightExercised → proofAccompanies) ∧
    prescribedExaminationFeePaid

def transferAcceptanceNoticeRequired (acceptedTransfer licenceTransferredOrIssued : Prop) :
    Prop := acceptedTransfer ∧ licenceTransferredOrIssued

def leaseRightsAndObligationsTransfer (acceptedAndLicensed ownershipActCopyReceivedIncludingBuildings :
    Prop) : Prop :=
  acceptedAndLicensed ∧ ownershipActCopyReceivedIncludingBuildings

def recreationalRegistrationRequired (accessesCoveredOutfittingTerritory differentRecreation
    activeHarvestingPeriod assignedBeaverReserveException : Prop) : Prop :=
  accessesCoveredOutfittingTerritory ∧ differentRecreation ∧ activeHarvestingPeriod ∧
    ¬ assignedBeaverReserveException

def onsiteRegistrationCompliant (accessibleOnsiteRegistrationLocationExists : Prop) :
    Prop := accessibleOnsiteRegistrationLocationExists

def postingDutyCommenced (date : Nat) : Prop := 20270401 ≤ date

def territoryPostingCompliant (date : Nat) (visibleFromAllAccessRoutes showsRegistrationPeriod
    showsMethodsAndProcedures showsOnsiteLocation : Prop) : Prop :=
  postingDutyCommenced date →
    visibleFromAllAccessRoutes ∧ showsRegistrationPeriod ∧ showsMethodsAndProcedures ∧
    showsOnsiteLocation

def registrationRegisterCompliant (nameAndAddress stayPeriod activityAndLocation registrationDate :
    Prop) (yearsRetained : Nat) : Prop :=
  nameAndAddress ∧ stayPeriod ∧ activityAndLocation ∧ registrationDate ∧ 3 ≤ yearsRetained

def leaseTermYears : Nat := 6

def leaseCommencementCompliant (aprilFirstFollowingAllSignatures : Prop) : Prop :=
  aprilFirstFollowingAllSignatures

inductive Edition where
  | french | english

/-- Tariff amounts are in cents at the 2026 archive version. Area is square kilometres.
Section 33(2) specifies a flat annual amount in French and an area rate in English. -/
def annualHuntingRent (squareKilometres : Rat) : Rat :=
  if 2443 * squareKilometres < 22201 then 22201 else 2443 * squareKilometres

def annualFishingRent (edition : Edition) (squareKilometres : Rat) : Rat :=
  match edition with
  | .french => 7923
  | .english => 7923 * squareKilometres

inductive ExclusiveRight where
  | hunting | fishing

def annualPaymentDeadlineMonthDay : ExclusiveRight → Nat
  | .hunting => 731
  | .fishing => 531

def annualPaymentCompliant (right : ExclusiveRight) (paymentMonthDay : Nat)
    (paidInSinglePayment : Prop) : Prop :=
  paidInSinglePayment ∧ paymentMonthDay ≤ annualPaymentDeadlineMonthDay right

/-- The French exception specifies municipalities without the English numeral two. -/
def regionalCompositionException (edition : Edition)
    (territoryOnMunicipalities : Prop) (municipalityCount combinedPopulation : Nat) : Prop :=
  territoryOnMunicipalities ∧ combinedPopulation < 500 ∧
    match edition with
    | .french => True
    | .english => municipalityCount = 2

def organizationLeaseEligible (nonprofitSolelyAdministersTerritoryAndMeetsWildlifeObjects
    compositionException : Prop) (total naturalPersons fromSameRegion : Nat) : Prop :=
  nonprofitSolelyAdministersTerritoryAndMeetsWildlifeObjects ∧ 0 < total ∧
    naturalPersons ≤ total ∧ fromSameRegion ≤ total ∧
    total ≤ 3 * naturalPersons ∧ (3 * fromSameRegion ≤ 2 * total ∨ compositionException)

def huntingLeaseApplicationCompliant (organizationEligible takesPartInPublicTender : Prop) :
    Prop := organizationEligible ∧ takesPartInPublicTender

def fishingLeaseApplicationCompliant (organizationEligible ministerialForm actionPlanForTerm
    patentCopy internalBylawsCopy : Prop) : Prop :=
  organizationEligible ∧ ministerialForm ∧ actionPlanForTerm ∧ patentCopy ∧ internalBylawsCopy

def renewalPeriodsCompliant (consecutiveRenewals : Nat) : Prop := consecutiveRenewals ≤ 15

def renewalApplicationCompliant (formWithActionPlan filedByDecember1BeforeExpiry
    activePolicyCoversTerritory requiredReportsAndProposedTariffing : Prop)
    (insuranceDollars : Nat) : Prop :=
  formWithActionPlan ∧ filedByDecember1BeforeExpiry ∧ activePolicyCoversTerritory ∧
    requiredReportsAndProposedTariffing ∧ 2000000 ≤ insuranceDollars

def stateLandLodgingProhibited (onStateLand regulatedLeaseCoversOutfitting : Prop)
    (right : ExclusiveRight) (waterBodyUnderTwentyHectares : Prop) : Prop :=
  onStateLand ∧ (¬ regulatedLeaseCoversOutfitting ∨
    match right with
    | .hunting => False
    | .fishing => waterBodyUnderTwentyHectares)

def constructionLocationCompliant (compatibleWithActionPlanAndWildlifeProfile
    outsideMinisterIdentifiedSensitiveArea statutoryLowImpactAccessoryException : Prop)
    (distanceFromLittoralBoundaryMetres : Rat) : Prop :=
  compatibleWithActionPlanAndWildlifeProfile ∧ outsideMinisterIdentifiedSensitiveArea ∧
    (30 < distanceFromLittoralBoundaryMetres ∨ statutoryLowImpactAccessoryException)

def completedConstructionNotificationCompliant (promptMinisterialForm finalWorkPlan
    photosOfAllBuildingsAndStructures : Prop) : Prop :=
  promptMinisterialForm ∧ finalWorkPlan ∧ photosOfAllBuildingsAndStructures

def ordinaryCompensationBar (failsConstructionOrLocationStandards section88Authorization :
    Prop) : Prop :=
  failsConstructionOrLocationStandards ∧ ¬ section88Authorization

def compensationYears (remainingYears : Nat) : Nat := min remainingYears 9

def legacyOutfitterConstructionException (noncompliantOutfitterBuildingOrStructure
    qualifyingWorkAuthorizedByMinister : Prop) (authorizationDate : Nat) : Prop :=
  noncompliantOutfitterBuildingOrStructure ∧ qualifyingWorkAuthorizedByMinister ∧
    authorizationDate < 20250401

/-- The input is the published annual June change as a fraction, such as 0.02
for two percent. Rounding and the publication step are external. -/
def indexedValue (previousValue juneAnnualVariation : Rat) : Rat :=
  previousValue * (1 + juneAnnualVariation)

def inventorySubmissionCompliant (formUsed inventoryOfCoveredBuildingsSent : Prop)
    (submissionDate : Nat) : Prop :=
  formUsed ∧ inventoryOfCoveredBuildingsSent ∧ submissionDate ≤ 20251201

end QuebecLaw.WildlifeConservation.ExclusiveRightsLeaseTermination
