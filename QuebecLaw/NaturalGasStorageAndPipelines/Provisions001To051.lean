namespace QuebecLaw.NaturalGasStorageAndPipelines.Provisions001To051

/-- The archive records the text; verify the provision version that governs the facts. -/
def archivedEditionApplies (verifiedApplicableVersion : Prop) : Prop := verifiedApplicableVersion

/-- Section 1. The stated safety, environmental and emissions objectives apply cumulatively. -/
def regulatoryObjectivesSatisfied (applicableEdition governedStorageOrPipelineActivity
    protectsPersonsAndProperty protectsEnvironment compliesWithGovernmentEmissionTargets :
    Prop) : Prop :=
  applicableEdition ∧ governedStorageOrPipelineActivity ∧
    protectsPersonsAndProperty ∧ protectsEnvironment ∧ compliesWithGovernmentEmissionTargets

/-- Section 3. The legal duty uses a verified best-practices finding. -/
def workBestPracticesComplies (applicableEdition workUnderAct
    generallyRecognizedSafetyAndEnvironmentalPracticesObserved : Prop) : Prop :=
  (applicableEdition ∧ workUnderAct) → generallyRecognizedSafetyAndEnvironmentalPracticesObserved

/-- Section 4. Binding effect extends to government and State mandatary bodies. -/
def stateEntityBound (applicableEdition government department stateMandataryBody : Prop) : Prop :=
  applicableEdition ∧ (government ∨ department ∨ stateMandataryBody)

/-- Section 5. Construction and separate consultation obligations use their distinct triggers. -/
def interpretationComplies (applicableEdition consistentWithIndigenousConsultationDuty : Prop) :
    Prop :=
  applicableEdition ∧ consistentWithIndigenousConsultationDuty

def separateConsultationRequired (applicableEdition circumstancesWarrant : Prop) : Prop :=
  applicableEdition ∧ circumstancesWarrant

/-- Section 6. Covered watercourses can be artificial or modified, subject to the ditch exception. -/
def bodyOfWaterDefinition (applicableEdition lake watercourse statutoryDitch marineEnvironment :
    Prop) : Prop :=
  applicableEdition ∧ (lake ∨ (watercourse ∧ ¬ statutoryDitch) ∨ marineEnvironment)

def pipelineDefinition (applicableEdition coveredLinearInfrastructureNetworkOrRelatedFacility
    buildingActException industrialRefiningPremisesException : Prop) : Prop :=
  applicableEdition ∧ coveredLinearInfrastructureNetworkOrRelatedFacility ∧
    ¬ buildingActException ∧ ¬ industrialRefiningPremisesException

/-- Section 7. Both Minister and local municipality receive written notice with dispatch. -/
def gasFlowNoticeComplies (applicableEdition uninterruptedFlowDiscoveredOnOwnLand
    writtenToMinister writtenToLocalMunicipality sentWithDispatch : Prop) : Prop :=
  (applicableEdition ∧ uninterruptedFlowDiscoveredOnOwnLand) →
    writtenToMinister ∧ writtenToLocalMunicipality ∧ sentWithDispatch

/-- Section 8. Well discovery notice and the Minister's registration route are distinct duties. -/
def wellDiscoveryNoticeComplies (applicableEdition wellDiscoveredOnOwnLand writtenToMinister
    sentWithDispatch : Prop) : Prop :=
  (applicableEdition ∧ wellDiscoveredOnOwnLand) → writtenToMinister ∧ sentWithDispatch

def wellDeclarationRegistrationComplies (applicableEdition recordsWellLocation
    enteredInResourceRightsRegister immovableFileApplicable enteredInApplicableImmovableFile :
    Prop) : Prop :=
  applicableEdition ∧ recordsWellLocation ∧ enteredInResourceRightsRegister ∧
    (immovableFileApplicable → enteredInApplicableImmovableFile)

/-- Sections 9–10. Storage licensing and eligibility to transfer a licence. -/
def unlicensedGasStorageProhibited (applicableEdition storesGas holdsStorageLicence : Prop) :
    Prop :=
  applicableEdition ∧ storesGas ∧ ¬ holdsStorageLicence

def licenceTransferAllowed (applicableEdition aStorageLicence prescribedCase
    prescribedConditionsMet : Prop) : Prop :=
  applicableEdition ∧ aStorageLicence ∧ prescribedCase ∧ prescribedConditionsMet

/-- Section 11. Apply legally established boundaries and the prescribed protective perimeter. -/
def withinStorageLicenceTerritory (applicableEdition withinVerifiedGroundAndDepthProjection :
    Prop) : Prop :=
  applicableEdition ∧ withinVerifiedGroundAndDepthProjection

/-- Section 12. Boundary exclusion uses the statutory power threshold and verified geometry. -/
def watercourseExclusionApplies (applicableEdition ordinaryFlowDuringSixMonths
    withinWatercourseOrSideStrip : Prop) (naturalForceKilowatts : Nat) : Prop :=
  applicableEdition ∧ ordinaryFlowDuringSixMonths ∧ withinWatercourseOrSideStrip ∧
    225 ≤ naturalForceKilowatts

def statutorySideStripWidthMetres : Nat := 20

def additionalExclusionCompensationRequired (applicableEdition addedByMinister
    existingLicenceAwardedOnLand : Prop) : Prop :=
  applicableEdition ∧ addedByMinister ∧ existingLicenceAwardedOnLand

/-- Section 15. A qualifying licence confers a separate immovable real right. -/
def storageRightIsSeparateImmovableRealRight (applicableEdition conferredByStorageLicence :
    Prop) : Prop :=
  applicableEdition ∧ conferredByStorageLicence

def noCompensationOnLandUseOrGrantGroundAlone (applicableEdition thirdPartyLandUse
    transferOrAwardOfStateLandRight : Prop) : Prop :=
  applicableEdition ∧ (thirdPartyLandUse ∨ transferOrAwardOfStateLandRight)

/-- Section 49. Ministerial assessment and prior licence status qualify the auction route. -/
def storageLicenceAuctionAvailable (applicableEdition territoryNoLongerLicensed
    ministerFindsEconomicallyUsableReservoir regulatedAuctionProcess : Prop) : Prop :=
  applicableEdition ∧ territoryNoLongerLicensed ∧ ministerFindsEconomicallyUsableReservoir ∧
    regulatedAuctionProcess

/-- Section 49.1. All affected local municipalities and the regional county municipality. -/
def preAuctionNoticeComplies (applicableEdition writtenToAllRequiredMunicipalities : Prop)
    (daysBeforeAuctionProcess : Nat) : Prop :=
  applicableEdition ∧ writtenToAllRequiredMunicipalities ∧ 45 ≤ daysBeforeAuctionProcess

/-- Section 49.2. A successful bidder must meet the conditions and pay the prescribed fee. -/
def awardToSuccessfulBidderComplies (applicableEdition successfulBidder
    ministerTimeAndConditionsMet prescribedFeePaid : Prop) : Prop :=
  applicableEdition ∧ successfulBidder ∧ ministerTimeAndConditionsMet ∧ prescribedFeePaid

end QuebecLaw.NaturalGasStorageAndPipelines.Provisions001To051
