namespace QuebecLaw.MunicipalElections.Provisions841To880

/-- E-2.2, s. 648. -/
def PenalPrescriptionYears648 (offenceSection : Nat) : Nat :=
  if (586 ≤ offenceSection ∧
    offenceSection ≤ 588) ∨ (589 ≤ offenceSection ∧ offenceSection ≤ 594) then 10 else 7

/-- E-2.2, s. 648.1. -/
def TransmitToMarketsAuthority648_1
    (coveredTitleOffenceListedInPublicContractingSchedule routeIsPenalProceedingOrCoveredGuiltyFinding followsAgreedTransmissionManner : Prop) : Prop :=
  coveredTitleOffenceListedInPublicContractingSchedule ∧
    routeIsPenalProceedingOrCoveredGuiltyFinding ∧ followsAgreedTransmissionManner

/-- E-2.2, s. 649. -/
def CouncilRosterNotice649
    (sentRosterToMinisterAndChiefElectoralOfficer : Prop) (daysAfterElection : Nat) : Prop :=
  sentRosterToMinisterAndChiefElectoralOfficer ∧ daysAfterElection ≤ 30

/-- E-2.2, s. 650. -/
def ArrestWarrantExecutionBar650 (againstElectionOrReferendumOfficer onPollingDay : Prop) : Prop :=
  againstElectionOrReferendumOfficer ∧ onPollingDay

/-- E-2.2, s. 651. -/
def DisqualificationLifted651 (disqualificationResultedFromJudgment qualifyingPardon : Prop) : Prop :=
  disqualificationResultedFromJudgment ∧ qualifyingPardon

/-- E-2.2, s. 652. -/
def ActNotInvalidatedByAttendanceAlone652
    (listedBodyActAtSitting disqualifiedOrUnauthorizedMemberAttended soleGroundIsAttendance : Prop) : Prop :=
  listedBodyActAtSitting ∧ disqualifiedOrUnauthorizedMemberAttended ∧ soleGroundIsAttendance

/-- E-2.2, s. 653. -/
def OathOnRequest653 (actRequiresOath requestMade personAuthorizedToAdminister : Prop) : Prop :=
  actRequiresOath ∧ requestMade ∧ personAuthorizedToAdminister

/-- E-2.2, s. 655. -/
def SigningByMark655
    (signatureRequired personCannotSign markAffixedInWitnessPresence witnessSigns : Prop) : Prop :=
  signatureRequired ∧ personCannotSign ∧ markAffixedInWitnessPresence ∧ witnessSigns

/-- E-2.2, s. 656. -/
def FormalityNoncomplianceAloneDoesNotInvalidate656
    (statutoryFormalityMissed seriousPrejudice specificLegalConsequence : Prop) : Prop :=
  statutoryFormalityMissed ∧ ¬ seriousPrejudice ∧ ¬ specificLegalConsequence

/-- E-2.2, s. 657. -/
def ReviewOrInjunctionBar657
    (protectedPersonActingInDuties judicialReviewOrInjunction jurisdictionQuestion : Prop) : Prop :=
  protectedPersonActingInDuties ∧ judicialReviewOrInjunction ∧ ¬ jurisdictionQuestion

/-- E-2.2, s. 658. -/
def LiabilityProtection658
    (authorizedOrRequiredAct damageFromActOrOmissionInAccordanceWithAct damageFromReasonableGoodFaithError : Prop) : Prop :=
  authorizedOrRequiredAct ∧
    (damageFromActOrOmissionInAccordanceWithAct ∨ damageFromReasonableGoodFaithError)

/-- E-2.2, s. 658.1. -/
def RecordsRetention658_1
    (coveredProceedingsDocument retainedForYearAfterProceedingsEnd : Prop) : Prop :=
  coveredProceedingsDocument ∧ retainedForYearAfterProceedingsEnd

/-- E-2.2, s. 659. -/
def GeneralPublicInformation659
    (requiredPersonalInformationOnPrescribedDocument statutoryNonpublicCategory : Prop) : Prop :=
  requiredPersonalInformationOnPrescribedDocument ∧ ¬ statutoryNonpublicCategory

/-- E-2.2, s. 659.0.1. -/
def CouncilMemberInformationProtected659_0_1
    (coveredMunicipalCouncilMember validRefusal coveredInformationAndDisclosureContext withinProtectedTermAndThreeMonths : Prop) : Prop :=
  coveredMunicipalCouncilMember ∧
    validRefusal ∧ coveredInformationAndDisclosureContext ∧ withinProtectedTermAndThreeMonths

/-- E-2.2, s. 659.0.2. -/
def AssemblyMemberInformationProtected659_0_2
    (memberOfNationalAssembly coveredInformationAndDisclosureContext : Prop) : Prop :=
  memberOfNationalAssembly ∧ coveredInformationAndDisclosureContext

/-- E-2.2, s. 659.0.3. -/
def OfficePostalCodeSubstitution659_0_3
    (chiefElectoralOfficerCoveredPublication assemblyMember municipalCouncilMemberWithValidRefusal : Prop) : Prop :=
  chiefElectoralOfficerCoveredPublication ∧
    (assemblyMember ∨ municipalCouncilMemberWithValidRefusal)

/-- E-2.2, s. 659.1. -/
def ElectoralListInformationUse659_1
    (purposeAuthorizedByAct municipalityExercisesPowers withAdequateConfidentiality : Prop) : Prop :=
  purposeAuthorizedByAct ∨ (municipalityExercisesPowers ∧ withAdequateConfidentiality)

/-- E-2.2, s. 659.2. -/
def ElectoralPilotAgreement659_2
    (agreedWithMinisterAndChiefElectoralOfficer coversAuthorizedPilotOrTest specifiesChangesAndApplicableTerms : Prop) : Prop :=
  agreedWithMinisterAndChiefElectoralOfficer ∧
    coversAuthorizedPilotOrTest ∧ specifiesChangesAndApplicableTerms

/-- E-2.2, s. 659.3. -/
def ElectoralPilotReport659_3
    (pilotOrTestComplete sentReportToMinisterAndChiefElectoralOfficer withinAgreementTime includesApplicableParticipationRate : Prop) : Prop :=
  pilotOrTestComplete ∧
    sentReportToMinisterAndChiefElectoralOfficer ∧ withinAgreementTime ∧ includesApplicableParticipationRate

/-- E-2.2, s. 659.4. -/
def NonDomiciliaryMailVote659_4
    (section582_1RegulationInForce listedInNonDomiciliaryCapacity requestsMailVote validMunicipalResolution conformsToRegulation : Prop) : Prop :=
  section582_1RegulationInForce ∧
    listedInNonDomiciliaryCapacity ∧ requestsMailVote ∧ validMunicipalResolution ∧ conformsToRegulation

/-- E-2.2, s. 659.5. -/
def SeptemberElectorListTransmission659_5
    (authorizedPartyActiveInMunicipality electionYear electionPeriod september : Prop) : Prop :=
  authorizedPartyActiveInMunicipality ∧ ¬ electionYear ∧ ¬ electionPeriod ∧ september

end QuebecLaw.MunicipalElections.Provisions841To880
