namespace QuebecLaw.WildlifeConservation.TrackingDogPilot

/-- Verified historical applicability is required. Dates use YYYYMMDD. -/
def HistoricalPilotApplies (verifiedApplicableVersion : Prop) (date : Nat) : Prop :=
  verifiedApplicableVersion ∧ 20220512 ≤ date

/-- The two attestation periods identified in section 3. -/
def PilotAttestationPeriod (period date : Nat) : Prop :=
  (period = 1 ∧ 20220512 ≤ date ∧ date ≤ 20221231) ∨
    (period = 2 ∧ 20230101 ≤ date ∧ date ≤ 20231231)

/-- Section 1. Authorizes the pilot project. -/
def PilotImplementationAuthorized
    (verifiedApplicableVersion : Prop) (date : Nat) (implementationOfTrackingDogHandlerPilot : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (implementationOfTrackingDogHandlerPilot)

/-- Section 2. All Québec and maximum four-year project period. -/
def PilotScopeSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat) (locationInQuebec durationWithinFourYears : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (locationInQuebec ∧ durationWithinFourYears)

/-- Section 3. A participant needs a Minister-issued attestation for the applicable period. -/
def PilotParticipationEligible
    (verifiedApplicableVersion : Prop) (date period : Nat) (ministerIssuedAttestation : Prop) :
    Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ ministerIssuedAttestation ∧
    PilotAttestationPeriod period date

/-- Section 3. The cap applies to issuance, independently of validity after issuance. -/
def PilotAttestationIssuanceWithinCap (attestationsPreviouslyIssuedInPeriod : Nat) : Prop :=
  attestationsPreviouslyIssuedInPeriod < 50

/-- Section 4. Core attestation qualifications and proof requirements. -/
def PilotAttestationApplicationEligible
    (verifiedApplicableVersion : Prop) (date : Nat) (prescribedForm certificateMeetsRequirement approvedTrainingCompleted experienceDemonstrated recentCoveredOffence earlierConditionsMetIfApplicable : Prop) (yearsSinceTraining priorSearches : Nat) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (prescribedForm ∧ certificateMeetsRequirement ∧ approvedTrainingCompleted ∧ 4 ≤ yearsSinceTraining ∧ experienceDemonstrated ∧ 50 ≤ priorSearches ∧ ¬ recentCoveredOffence ∧ earlierConditionsMetIfApplicable)

/-- Section 5. Permission gated on valid attestation, request and statutory classification. -/
def PilotSearchAuthorized
    (verifiedApplicableVersion : Prop) (date : Nat) (validAttestation hunterRequested coveredInjuryAndSpecies applicableSearchConditionsMet : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (validAttestation ∧ hunterRequested ∧ coveredInjuryAndSpecies ∧ applicableSearchConditionsMet)

/-- Section 6. Five-hour limit for covered post-event notification. -/
def PilotPostEventNoticeTimely
    (verifiedApplicableVersion : Prop) (date : Nat) (coveredEvent promptNoticeReceived : Prop) (hoursAfterEvent : Nat) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (coveredEvent → promptNoticeReceived ∧ hoursAfterEvent ≤ 5)

/-- Section 6.1. Notification content requirements. -/
def PilotNoticeFieldsSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat) (handlerIdentityAndContact attestationNumber area startOrEndDateAndTime hunterIdentityOrCertificate : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (handlerIdentityAndContact ∧ attestationNumber ∧ area ∧ startOrEndDateAndTime ∧ hunterIdentityOrCertificate)

/-- Section 7. Attestation possession and production duty. -/
def PilotHandlerCredentialDutySatisfied
    (verifiedApplicableVersion : Prop) (date : Nat) (attestationCarried authorizedOfficerRequestsProof identityAndAttestationProduced : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (attestationCarried ∧ (authorizedOfficerRequestsProof → identityAndAttestationProduced))

/-- Section 8. Accompaniment permitted subject to companion conditions. -/
def PilotAccompanimentEligible
    (verifiedApplicableVersion : Prop) (date : Nat) (accompaniesHandler allCompanionConditionsSatisfied : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (accompaniesHandler → allCompanionConditionsSatisfied)

/-- Section 9. Authorization for found injured animal is conditional on the section’s legal requirements. -/
def PilotDispositionLegalGateSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat) (coveredAnimalFound handlerAuthorized statutoryDispositionConditionsMet : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (coveredAnimalFound ∧ handlerAuthorized ∧ statutoryDispositionConditionsMet)

/-- Section 10. Conforming section 9 conduct does not constitute hunting. -/
def PilotDispositionExcludedFromHunting
    (verifiedApplicableVersion : Prop) (date : Nat) (conductAuthorizedUnder9 : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (conductAuthorizedUnder9)

/-- Section 11. Prompt notice to hunter when covered disposition occurs. -/
def PilotHunterNoticeSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat) (coveredDispositionOccurred retainedHunterNotifiedWithoutDelay : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (coveredDispositionOccurred → retainedHunterNotifiedWithoutDelay)

/-- Section 12. Required reporting for covered seasonal searches. -/
def PilotSeasonReportSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat) (coveredSearch prescribedInformationEntered formSent seasonDeadlineMet : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (coveredSearch → prescribedInformationEntered ∧ formSent ∧ seasonDeadlineMet)

/-- Section 13. Any person may send written comments on pilot to department. -/
def PilotWrittenCommentMayBeSubmitted
    (verifiedApplicableVersion : Prop) (date : Nat) (commentsOnProject writtenSubmittedToResponsibleDepartment : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (commentsOnProject ∧ writtenSubmittedToResponsibleDepartment)

/-- Section 14. Department’s collection mandate. -/
def PilotInformationCollectingAuthorityAssigned
    (verifiedApplicableVersion : Prop) (date : Nat) (collectionUnderPilot byResponsibleDepartment : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (collectionUnderPilot ∧ byResponsibleDepartment)

/-- Section 15. Three discretionary cancellation grounds. -/
def MinisterMayCancelPilotAttestation
    (verifiedApplicableVersion : Prop) (date : Nat) (eligibilityNoLongerMet offenceDuringAttestationValidity enumeratedConditionsBreached : Prop) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (eligibilityNoLongerMet ∨ offenceDuringAttestationValidity ∨ enumeratedConditionsBreached)

/-- Section 16. Specified offence with fixed five-hundred-dollar fine. -/
def PilotOffenceFineSatisfied
    (verifiedApplicableVersion : Prop) (date : Nat) (coveredBreach : Prop) (dollars : Nat) : Prop :=
  HistoricalPilotApplies verifiedApplicableVersion date ∧ (coveredBreach ∧ dollars = 500)

end QuebecLaw.WildlifeConservation.TrackingDogPilot
