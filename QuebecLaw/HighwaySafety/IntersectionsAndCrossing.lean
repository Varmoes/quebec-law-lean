namespace QuebecLaw.HighwaySafety.IntersectionsAndCrossing

/-- Section 359. Models the cyclist route through a red light facing a pedestrian signal. -/
def cyclistMayProceedWithPedestrianSignal
    (facingPedestrianSignal contraryDirection stoppedAtRequiredPoint safeToProceed safeSpeed
    yieldsToPedestrians : Prop) : Prop :=
  facingPedestrianSignal ∧ ¬ contraryDirection ∧ stoppedAtRequiredPoint ∧ safeToProceed ∧
    safeSpeed ∧ yieldsToPedestrians

/-- Section 359.0.1. Models the stop and passage conditions for an automated flagger. -/
def automatedFlaggerPassageComplies
    (stopDistanceMet flashingAmber armRaised safeSpeed : Prop) : Prop :=
  stopDistanceMet ∧ flashingAmber ∧ armRaised ∧ safeSpeed

/-- Section 359.1. Models the right-turn exception subject to signage, local prohibitions, stop and yielding requirements. -/
def rightTurnOnRedPermitted
    (contraryDirection designatedProhibited stoppedAtRequiredPoint yieldedToAllRequiredUsers :
    Prop) : Prop :=
  ¬ contraryDirection ∧ ¬ designatedProhibited ∧ stoppedAtRequiredPoint ∧
    yieldedToAllRequiredUsers

/-- Section 359.2. Models legal competence, signage and municipal enactment requirements. -/
def localTurnRestrictionComplies
    (maintenanceAuthority adequateSigns municipality validBylawOrOrdinance : Prop) : Prop :=
  maintenanceAuthority ∧ adequateSigns ∧ (municipality → validBylawOrOrdinance)

/-- Section 360. Models stopping and yielding to qualifying approaching vehicles. -/
def flashingRedRequiresStopAndYield
    (contraryDirection approachEnteringOrHazard stopped yielded : Prop) : Prop :=
  ¬ contraryDirection → (stopped ∧ (approachEnteringOrHazard → yielded))

/-- Section 361. Models when the amber signal requires a stop. -/
def amberRequiresStopping
    (contraryDirection entered cannotSafelyStop : Prop) : Prop :=
  ¬ contraryDirection ∧ ¬ entered ∧ ¬ cannotSafelyStop

/-- Section 362. Models slow passage after yielding under flashing amber absent contrary direction. -/
def flashingAmberPassageComplies
    (reducedSpeed yieldedToCrossingUsers : Prop) : Prop :=
  reducedSpeed ∧ yieldedToCrossingUsers

/-- Section 363. Models direction and right of way at a green light absent contrary direction. -/
def greenPassageComplies
    (aheadLeftOrRight yieldedToCrossingUsers : Prop) : Prop :=
  aheadLeftOrRight ∧ yieldedToCrossingUsers

/-- Section 364. Models indicated direction and right of way under a green arrow absent contrary direction. -/
def greenArrowPassageComplies
    (movesAsIndicated yieldedToCrossingUsers : Prop) : Prop :=
  movesAsIndicated ∧ yieldedToCrossingUsers

/-- Section 364.1. Models authorized direction and safety where a bus driver faces a bus signal. -/
def busSignalPassagePermitted
    (authorizedDirection safe : Prop) : Prop :=
  authorizedDirection ∧ safe

/-- Section 365. Models response to a flashing horizontal amber lane arrow. -/
def amberLaneChangeComplies
    (movesAsIndicated signalsIntention ensuredSafety : Prop) : Prop :=
  movesAsIndicated ∧ signalsIntention ∧ ensuredSafety

/-- Section 366. Models the space needed to enter without blocking an intersection. -/
def mayEnterWithoutBlocking
    (sufficientSpaceAhead : Prop) : Prop :=
  sufficientSpaceAhead

/-- Section 367. Models how to treat a failed signal without an adequate substitute. -/
def allWayStopRuleApplies
    (signalsDefectiveOrInactive adequateReplacement : Prop) : Prop :=
  signalsDefectiveOrInactive ∧ ¬ adequateReplacement

/-- Section 368. Models stop and section 360 duties plus the level crossing safeguard. -/
def stopSignPassageComplies
    (stopped compliesWith360 levelCrossing ascertainedSafe : Prop) : Prop :=
  stopped ∧ compliesWith360 ∧ (levelCrossing → ascertainedSafe)

/-- Section 369. Models stop and yielding duties where only one roadway has stop signs. -/
def oneRoadStopComplies
    (stopped yieldsToCoveredPedestriansAndCyclists : Prop) : Prop :=
  stopped ∧ yieldsToCoveredPedestriansAndCyclists

/-- Section 370. Models the stop obligation and earlier-vehicle and pedestrian priority. -/
def allWayStopComplies
    (stopped yieldsToEarlierVehicles yieldsToCoveredPedestrians : Prop) : Prop :=
  stopped ∧ yieldsToEarlierVehicles ∧ yieldsToCoveredPedestrians

/-- Section 371. Models the priority trigger at a yield sign. -/
def mustYieldAtYieldSign
    (vehicleInTargetLane enteringWouldBeHazardous : Prop) : Prop :=
  vehicleInTargetLane ∧ enteringWouldBeHazardous

/-- Section 372. Models safety and signalling for the specified manoeuvres. -/
def manoeuvreSignallingComplies
    (coveredManoeuvre ensuredSafety usedTurnSignalLights : Prop) : Prop :=
  coveredManoeuvre ∧ ensuredSafety ∧ usedTurnSignalLights

/-- Section 373. Models when manual signalling replaces turn lamps. -/
def manualTurnSignalRequired
    (exemptFromTurnLights defectiveTurnLights : Prop) : Prop :=
  exemptFromTurnLights ∨ defectiveTurnLights

/-- Section 374. Models when hand signalling replaces stop lamps. -/
def manualStopOrSlowSignalRequired
    (intendsStopOrReduction exemptFromStopLights defectiveStopLights : Prop) : Prop :=
  intendsStopOrReduction ∧ (exemptFromStopLights ∨ defectiveStopLights)

/-- Section 375. Models continuity and sufficient distance for section 372–374 signals. -/
def signalDurationComplies
    (continuous sufficientDistanceForSafety : Prop) : Prop :=
  continuous ∧ sufficientDistanceForSafety

/-- Section 376. Models compulsory signalling while treating headlight flashing as optional. -/
def passingSignalComplies
    (usedTurnSignalLights : Prop) : Prop :=
  usedTurnSignalLights

/-- Section 377. Models the safety-only justification for use of emergency flashers. -/
def hazardLightsPermitted
    (safetyReason : Prop) : Prop :=
  safetyReason

/-- Section 378. Models the authorization conditions for emergency vehicle equipment use. -/
def emergencyEquipmentUsePermitted
    (performsDuties circumstancesRequire : Prop) : Prop :=
  performsDuties ∧ circumstancesRequire

/-- Section 379. Models the exception and ordinary amber warning light authorization. -/
def amberWarningLightsPermitted
    (section226_2Applies performsDuties circumstancesRequire : Prop) : Prop :=
  section226_2Applies ∨ (performsDuties ∧ circumstancesRequire)

/-- Section 379.1. Models the conditions for using the specified procession lights. -/
def funeralProcessionLightsPermitted
    (funeralServicesVehicle inProcession : Prop) : Prop :=
  funeralServicesVehicle ∧ inProcession

end QuebecLaw.HighwaySafety.IntersectionsAndCrossing
