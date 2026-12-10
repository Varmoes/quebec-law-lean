namespace QuebecLaw.MunicipalElections.Provisions681To720

/-- E-2.2, s. 524. -/
def referendumCorruptPracticeDisqualification
    (finalQualifyingConviction : Prop) (yearsAfterFinalJudgment : Nat) : Prop :=
  finalQualifyingConviction ∧ yearsAfterFinalJudgment < 5

/-- E-2.2, s. 525. -/
def coOwnerOrCoOccupantListGate (qualifiedVoter designatedUnder526 : Prop) : Prop :=
  qualifiedVoter ∧ designatedUnder526

/-- E-2.2, s. 526. -/
def coOwnershipDesignationSatisfied
    (eligibleCoOwnerOrCoOccupant entitledInHigherCapacity : Prop) (qualifiedGroupSize signatures : Nat) : Prop :=
  eligibleCoOwnerOrCoOccupant ∧
    ¬ entitledInHigherCapacity ∧ qualifiedGroupSize < 2 * signatures ∧ signatures ≤ qualifiedGroupSize

/-- E-2.2, s. 526.1. -/
def receivedListDocumentStillEffective (municipalityReceived withdrawn replaced : Prop) : Prop :=
  municipalityReceived ∧ ¬ withdrawn ∧ ¬ replaced

/-- E-2.2, s. 527. -/
def propertyVoterPublicNoticeTimely (daysBeforeReferendum : Nat) : Prop :=
  40 ≤ daysBeforeReferendum

/-- E-2.2, s. 528. -/
def legalPersonRepresentativeGate
    (memberDirectorOrEmployee designatedByResolution eligibleAtReference eligibleAtExercise : Prop) : Prop :=
  memberDirectorOrEmployee ∧ designatedByResolution ∧ eligibleAtReference ∧ eligibleAtExercise

/-- E-2.2, s. 529. -/
def legalPersonPublicNoticeTimely (daysBeforeReferendum : Nat) : Prop :=
  40 ≤ daysBeforeReferendum

/-- E-2.2, s. 530. -/
def referendumMultipleListingException (representsLegalPerson : Prop) : Prop :=
  representsLegalPerson

/-- E-2.2, s. 531. -/
def referendumPersonalCapacityRank
    (domiciled soleOwner soleOccupant coOwner coOccupant : Bool) : Option Nat :=
  if domiciled then some 1 else if soleOwner then some 2 else if soleOccupant then some 3 else if coOwner then some 4 else if coOccupant then some 5 else none

/-- E-2.2, s. 532. -/
def referendumRegistrationExcepted
    (consultativeCouncilDecision actRequiresPoll timelySignedMajorityWaiver : Prop) : Prop :=
  consultativeCouncilDecision ∨ actRequiresPoll ∨ timelySignedMajorityWaiver

/-- E-2.2, s. 533. -/
def referendumPollRequestSatisfied
    (entitledToList nameAddressCapacityEntered signatureAffixed : Prop) : Prop :=
  entitledToList ∧ nameAddressCapacityEntered ∧ signatureAffixed

/-- E-2.2, s. 533.1. -/
def otherPersonRegistrationAssistanceAllowed
    (voterAttestedInability personInChargePresent statutoryOathTaken : Prop) : Prop :=
  voterAttestedInability ∧ personInChargePresent ∧ statutoryOathTaken

/-- E-2.2, s. 534. -/
def referendumRequestLimitSatisfied (requestsByVoter : Nat) : Prop :=
  requestsByVoter ≤ 1

/-- E-2.2, s. 535. -/
def referendumRegistrationDays (requiredRequests : Nat) : Nat :=
  max 1 (min 5 (requiredRequests / 500))

/-- E-2.2, s. 536. -/
def ordinaryRegistrationHoursSatisfied (openMinute closeMinute : Nat) (uninterrupted : Prop) : Prop :=
  openMinute = 540 ∧ closeMinute = 1140 ∧ uninterrupted

/-- E-2.2, s. 537. -/
def registrationExtensionAuthorized
    (qualifyingDelayOrInterruption : Prop) (extensionMinutes disruptionMinutes : Nat) : Prop :=
  qualifyingDelayOrInterruption ∧ extensionMinutes ≤ disruptionMinutes

/-- E-2.2, s. 538. -/
def pendingVoterMayRegisterAfterClose
    (qualified presentAtScheduledClose unableToMakeEntries : Prop) : Prop :=
  qualified ∧ presentAtScheduledClose ∧ unableToMakeEntries

/-- E-2.2, s. 539. -/
def registerOpeningNoticeTimely (daysBeforeRegisterOpens : Nat) : Prop :=
  5 ≤ daysBeforeRegisterOpens

/-- E-2.2, s. 540. -/
def combinedRegisterNoticePermitted (simultaneousProcedures sameQualifiedVoters : Prop) : Prop :=
  simultaneousProcedures ∧ sameQualifiedVoters

/-- E-2.2, s. 541. -/
def registerOfficerOathSatisfied (personTakesOffice sworeBeforeTakingOffice : Prop) : Prop :=
  personTakesOffice → sworeBeforeTakingOffice

/-- E-2.2, s. 542. -/
def registerAssistantReplacementSatisfied
    (speciallyDesignated sworeBeforeOffice personInChargeAbsent : Prop) : Prop :=
  speciallyDesignated ∧ sworeBeforeOffice ∧ personInChargeAbsent

/-- E-2.2, s. 543. -/
def registerTextsDisplaySatisfied
    (instrumentAndNoticeAccompanyRegister instrumentAndNoticePostedAtPlace : Prop) : Prop :=
  instrumentAndNoticeAccompanyRegister ∧ instrumentAndNoticePostedAtPlace

/-- E-2.2, s. 544. -/
def registerEntrySequenceSatisfied (entriesMadeAndSigned byOrderOfArrival : Prop) : Prop :=
  entriesMadeAndSigned ∧ byOrderOfArrival

/-- E-2.2, s. 545. -/
def registerApplicantIdentityGate
    (statedNameAddressCapacity identificationUnder215 identityEstablishedUnderAdapted213point2 : Prop) : Prop :=
  statedNameAddressCapacity ∧ (identificationUnder215 ∨ identityEstablishedUnderAdapted213point2)

/-- E-2.2, s. 545.1. -/
def registerIdentityPanelCompositionSatisfied
    (members : Nat) (includesChair appointedUnder569 : Prop) : Prop :=
  members = 3 ∧ includesChair ∧ appointedUnder569

/-- E-2.2, s. 546. -/
def permanentElectorListRequestSatisfied (clerkRequested inWriting : Prop) : Prop :=
  clerkRequested ∧ inWriting

/-- E-2.2, s. 546.1. -/
def supplementalElectorInformationSatisfied
    (datedParagraphApplicable unupdatedElectorInformationSent addressesWithoutElectorsSent : Prop) : Prop :=
  unupdatedElectorInformationSent ∧ (datedParagraphApplicable → addressesWithoutElectorsSent)

/-- E-2.2, s. 547. -/
def requestedRegistrationOathSatisfied (oathRequested validOathMade : Prop) : Prop :=
  oathRequested → validOathMade

/-- E-2.2, s. 548. -/
def registerOfficerMayCompelDeparture (admittedRegistrant undueDelay : Prop) : Prop :=
  admittedRegistrant ∧ undueDelay

/-- E-2.2, s. 549. -/
def clerkOrderPowersApply (registrationDay : Prop) : Prop :=
  registrationDay

/-- E-2.2, s. 550. -/
def registrationAdvocacyProhibited (onRegistrationPremises coveredAdvocacy : Prop) : Prop :=
  onRegistrationPremises ∧ coveredAdvocacy

/-- E-2.2, s. 550.1. -/
def registrationOfficerAdaptedSection86
    (chapterFunctionExercised adaptedSection86Applies : Prop) : Prop :=
  chapterFunctionExercised ∧ adaptedSection86Applies

/-- E-2.2, s. 551. -/
def referendumTariffApprovalRequired (municipalTariffBelowMinisterialTariff : Prop) : Prop :=
  municipalTariffBelowMinisterialTariff

/-- E-2.2, s. 552. -/
def referendumApplicationCountable (entriesLawfullyMade entitledToList : Prop) : Prop :=
  entriesLawfullyMade ∧ entitledToList

/-- E-2.2, s. 553. -/
def referendumPollRequestThreshold (qualifiedVoters : Nat) : Nat :=
  if qualifiedVoters ≤ 25 then (qualifiedVoters + 1) / 2 else min 30000 (13 + (qualifiedVoters - 25 + 9) / 10)

/-- E-2.2, s. 554. -/
def referendumMeasureDeemedApproved (registrationEnded : Prop) (requests threshold : Nat) : Prop :=
  registrationEnded ∧ requests < threshold

/-- E-2.2, s. 555. -/
def registrationCertificateContentsSatisfied
    (qualifiedVoterCount threshold requestCount outcome : Prop) : Prop :=
  qualifiedVoterCount ∧ threshold ∧ requestCount ∧ outcome

/-- E-2.2, s. 556. -/
def registrationCertificateReadingSatisfied
    (afterPreparation promptlyReadPublicly approvedPlace : Prop) : Prop :=
  afterPreparation ∧ promptlyReadPublicly ∧ approvedPlace

/-- E-2.2, s. 557. -/
def registrationCertificateTablingSatisfied
    (tabledNextSitting ceoSuppliedList copyWithTablingDateSent : Prop) : Prop :=
  tabledNextSitting ∧ (ceoSuppliedList → copyWithTablingDateSent)

/-- E-2.2, s. 558. -/
def referendumPollDateFixingSatisfied
    (pollRequired dateFixedByFollowingSitting writtenNoticeToCeo : Prop) : Prop :=
  pollRequired → dateFixedByFollowingSitting ∧ writtenNoticeToCeo

end QuebecLaw.MunicipalElections.Provisions681To720
