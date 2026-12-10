namespace QuebecLaw.HistoricalElectoralDistricts.Provisions001To035

/-- Applicability of the archived rule to the facts is supplied separately. -/
def underVerifiedHistoricalEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- R-24.1, s. 1. Constitutes Commission de la représentation. -/
def statutoryCommissionExists (isCommissionDeLaRepresentation : Prop) : Prop :=
  isCommissionDeLaRepresentation

/-- R-24.1, s. 2. Commission must perform additional Assembly mandates on Prime Minister's motion. -/
def assemblyAdditionalMandate (primeMinisterMotion assemblyEntrustsCommission : Prop) : Prop :=
  primeMinisterMotion ∧ assemblyEntrustsCommission

/-- R-24.1, s. 3. Electoral division count between 122 and 125 inclusive. -/
def electoralDivisionCountWithinBounds (divisions : Nat) : Prop :=
  122 ≤ divisions ∧ divisions ≤ 125

/-- R-24.1, s. 3.1. Natural community and three classes of considerations. -/
def naturalCommunityCriterion (representsNaturalCommunity consideredDemographicGeographicAndSociologicalFactors : Prop) : Prop :=
  representsNaturalCommunity ∧ consideredDemographicGeographicAndSociologicalFactors

/-- R-24.1, s. 3.2. Exact ±25 percent deviation from province-wide quotient without rounding. -/
def withinOrdinaryElectorDeviation (divisionElectors totalElectors divisions : Nat) : Prop :=
  0 < divisions ∧ 75 * totalElectors ≤ 100 * divisionElectors * divisions ∧ 100 * divisionElectors * divisions ≤ 125 * totalElectors

/-- R-24.1, s. 4. Written justification for exceptional departure from §3.2. -/
def exceptionalElectorDeviationPermitted (exceptionalReasons specialCircumstancesWouldFrustratePurpose writtenReasons : Prop) : Prop :=
  exceptionalReasons ∧ specialCircumstancesWouldFrustratePurpose ∧ writtenReasons

/-- R-24.1, s. 5. Consult Commission de toponymie before naming each division. -/
def divisionNamingConsultation (consultedCommissionDeToponymie : Prop) : Prop :=
  consultedCommissionDeToponymie

/-- R-24.1, s. 12. Advice and information on request. -/
def publicInformationOnRequest (requestedActAdministrationAdviceOrInformation : Prop) : Prop :=
  requestedActAdministrationAdviceOrInformation

/-- R-24.1, s. 13. Chief Electoral Officer chairs with two qualified members under E-3.2 §54. -/
def commissionComposition (chiefElectoralOfficerIsChair otherMembersQualifyUnderE32Section54 : Prop) (otherMembers : Nat) : Prop :=
  chiefElectoralOfficerIsChair ∧ otherMembersQualifyUnderE32Section54 ∧ otherMembers = 2

/-- R-24.1, s. 14. Two-thirds Assembly resolution on Prime Minister’s motion for appointments. -/
def commissionerAppointmentResolution (primeMinisterMotion : Prop) (votesFor assemblyMembers : Nat) : Prop :=
  primeMinisterMotion ∧ 0 < assemblyMembers ∧ votesFor ≤ assemblyMembers ∧ 2 * assemblyMembers ≤ 3 * votesFor

/-- R-24.1, s. 15. One-percent daily compensation rate for member sitting days. -/
def commissionMemberDailyRemuneration (dailyAmount minimumAnnualClassVSalary : Nat) : Prop :=
  100 * dailyAmount = minimumAnnualClassVSalary

/-- R-24.1, s. 16. Member remains until reappointment or replacement after five-year term. -/
def commissionerHoldover (fiveYearTermExpired reappointedOrReplaced : Prop) : Prop :=
  fiveYearTermExpired ∧ ¬ reappointedOrReplaced

/-- R-24.1, s. 17. Members take prescribed oath or affirmation before Assembly President. -/
def commissionerOathRequirement (scheduleAOathOrAffirmation beforeAssemblyPresident beforeTakingOffice : Prop) : Prop :=
  scheduleAOathOrAffirmation ∧ beforeAssemblyPresident ∧ beforeTakingOffice

/-- R-24.1, s. 18. No dismissal without resolution approved by two-thirds of members. -/
def commissionerDismissalThreshold (votesFor assemblyMembers : Nat) : Prop :=
  0 < assemblyMembers ∧ votesFor ≤ assemblyMembers ∧ 2 * assemblyMembers ≤ 3 * votesFor

/-- R-24.1, s. 18.1. Replacement within 60 days. -/
def replacementAppointmentDeadline (vacancyOrUnableToAct : Prop) (daysElapsed : Nat) : Prop :=
  vacancyOrUnableToAct ∧ daysElapsed ≤ 60

/-- R-24.1, s. 19. Commission may appoint secretary and set salary. -/
def commissionSecretaryAppointment (madeByCommission : Prop) : Prop :=
  madeByCommission

/-- R-24.1, s. 20. Secretary takes prescribed oath or affirmation before chair. -/
def commissionSecretaryOath (scheduleAOathOrAffirmation beforeCommissionChair beforeTakingOffice : Prop) : Prop :=
  scheduleAOathOrAffirmation ∧ beforeCommissionChair ∧ beforeTakingOffice

/-- R-24.1, s. 21. Chair directs and administers Commission. -/
def chairDirectsCommission (isCommissionChair : Prop) : Prop :=
  isCommissionChair

/-- R-24.1, s. 22. Chief Electoral Officer provides needed assistance including staff. -/
def chiefAssistanceDuty (assistanceNeededForCommissionFunctions : Prop) : Prop :=
  assistanceNeededForCommissionFunctions

/-- R-24.1, s. 23. Public Service Act applicable by operation of the appointment regime. -/
def assistantPublicServiceActApplies (assistantChosenByChair : Prop) : Prop :=
  assistantChosenByChair

/-- R-24.1, s. 24. Protection from prosecution for qualifying good-faith official acts. -/
def commissionGoodFaithProtection (isCoveredCommissionActor officialAct inExerciseOfFunctions goodFaith : Prop) : Prop :=
  isCoveredCommissionActor ∧ officialAct ∧ inExerciseOfFunctions ∧ goodFaith

/-- R-24.1, s. 24.1. Authenticity of minutes, documents or copies signed by prescribed actor. -/
def commissionRecordAuthentic (qualifyingCommissionRecord signedByChairAssistantOrSecretary : Prop) : Prop :=
  qualifyingCommissionRecord ∧ signedByChairAssistantOrSecretary

/-- R-24.1, s. 24.2. Signature prerequisite to bind or attribute document. -/
def commissionBindingSignatureGate (chairSigned assistantOrSecretarySigned permittedByGazetteRegulation : Prop) : Prop :=
  chairSigned ∨ (assistantOrSecretarySigned ∧ permittedByGazetteRegulation)

/-- R-24.1, s. 25. Summary report within three months following general election. -/
def summaryReportTiming (qualifyingReport deliveredToPresidentOrSecretaryGeneral : Prop) (monthsSinceGeneralElection : Nat) : Prop :=
  qualifyingReport ∧ deliveredToPresidentOrSecretaryGeneral ∧ monthsSinceGeneralElection ≤ 3

/-- R-24.1, s. 25.1. Referral within 30 days following remittance. -/
def summaryReportCommitteeReferral (forwardedToCommitteeOnNationalAssembly : Prop) (daysSinceRemittance : Nat) : Prop :=
  forwardedToCommitteeOnNationalAssembly ∧ daysSinceRemittance ≤ 30

/-- R-24.1, s. 25.2. Commission announces decision within ten days following committee proceedings. -/
def boundaryDecisionCommunication (heardMemberRepresentations sentToPresidentOrSecretaryGeneral : Prop) (daysSinceCommitteeProceedingsEnded : Nat) : Prop :=
  heardMemberRepresentations ∧ sentToPresidentOrSecretaryGeneral ∧ daysSinceCommitteeProceedingsEnded ≤ 10

/-- R-24.1, s. 25.3. Preliminary boundary report within 12 months following election if commission decides to redraw. -/
def preliminaryBoundaryReportTiming (decidedToRedelimit : Prop) (monthsSinceGeneralElection : Nat) : Prop :=
  decidedToRedelimit ∧ monthsSinceGeneralElection ≤ 12

/-- R-24.1, s. 26. Commission takes measures for best possible dissemination of proposed boundaries. -/
def proposedBoundaryPublicationDuty (preliminaryReportProposesBoundaries : Prop) : Prop :=
  preliminaryReportProposesBoundaries

/-- R-24.1, s. 27. Hearing period within six months after preliminary report tabled. -/
def boundaryRepresentationsHearingTiming (monthsSincePreliminaryReportTabled : Nat) : Prop :=
  monthsSincePreliminaryReportTabled ≤ 6

end QuebecLaw.HistoricalElectoralDistricts.Provisions001To035
