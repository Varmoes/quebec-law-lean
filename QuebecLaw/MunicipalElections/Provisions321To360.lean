namespace QuebecLaw.MunicipalElections.Provisions321To360

/-- E-2.2, s. 269: Division V ballot-validity rules apply at recount. -/
def MunicipalRecountOrdinaryBallotValidityRulesApply (atRecount : Prop) : Prop :=
  atRecount

/-- E-2.2, s. 270: Judge takes appropriate measures when a box or required documents are missing. -/
def MunicipalRecountJudgeMustAscertainMissingVoteResults (ballotBoxMissing requiredDocumentsMissing : Prop) : Prop :=
  ballotBoxMissing ∨ requiredDocumentsMissing

/-- E-2.2, s. 271: Judicial custody during recount or re-addition. -/
def MunicipalRecountJudgeCustodyApplies (recountOrReadditionInProgress materialsRemittedToJudge : Prop) : Prop :=
  recountOrReadditionInProgress ∧ materialsRemittedToJudge

/-- E-2.2, s. 272: Immediate verification or rectification and re-addition. -/
def MunicipalRecountJudgeClosingDutiesSatisfied (verifiedOrRectifiedStatement readAddedVotes immediatelyAfterRecount : Prop) : Prop :=
  verifiedOrRectifiedStatement ∧ readAddedVotes ∧ immediatelyAfterRecount

/-- E-2.2, s. 273: Judge certifies results after completing re-addition. -/
def MunicipalReadditionResultCertificationDutyTriggered (readditionCompleted : Prop) : Prop :=
  readditionCompleted

/-- E-2.2, s. 274: Judge fixes costs according to regulatory tariff. -/
def MunicipalRecountCostsTariffConditionSatisfied (costsAwardedAndFixed underGovernmentTariff : Prop) : Prop :=
  costsAwardedAndFixed ∧ underGovernmentTariff

/-- E-2.2, s. 275: Ordinary Court of Québec cost-recovery method applies. -/
def MunicipalRecountCostsOrdinaryRecoveryAvailable (ordinaryCourtOfQuebecCostsRecoveryMethod : Prop) : Prop :=
  ordinaryCourtOfQuebecCostsRecoveryMethod

/-- E-2.2, s. 276: Absence of nominees at close triggers recommencement subject to section 277. -/
def MunicipalElectionRestartNoNomineeGround (noCandidateNominatedBeforeClose : Prop) : Prop :=
  noCandidateNominatedBeforeClose

/-- E-2.2, s. 277: Date fixed within 30 days for Sunday in following four months. -/
def MunicipalElectionRestartPollSchedulingSatisfied (pollOnSundayInFourFollowingMonths : Prop) (daysSinceGroundAscertained : Nat) : Prop :=
  pollOnSundayInFourFollowingMonths ∧ daysSinceGroundAscertained ≤ 30

/-- E-2.2, s. 278: Recommencement limited to once. -/
def MunicipalElectionSecondRestartProhibited (alreadyRecommenced anotherRestartGroundArises : Prop) : Prop :=
  alreadyRecommenced ∧ anotherRestartGroundArises

/-- E-2.2, s. 278.1: Dedicated election expense fund requirement. -/
def MunicipalElectionDedicatedFundDutySatisfied (fundEstablished dedicatedToElectionExpenses : Prop) : Prop :=
  fundEstablished ∧ dedicatedToElectionExpenses

/-- E-2.2, s. 278.2: Annual allocation after consultation. -/
def MunicipalElectionFundAnnualConsultationSatisfied (councilConsultedReturningOfficer annualAllocationMade : Prop) : Prop :=
  councilConsultedReturningOfficer ∧ annualAllocationMade

/-- E-2.2, s. 279: Voting is secret. -/
def MunicipalBallotSecrecyRequired (municipalVoting : Prop) : Prop :=
  municipalVoting

/-- E-2.2, s. 280: Elector must not publicly indicate choice at polling station. -/
def MunicipalElectorPublicVoteIndicationBar (elector onPollingStationPremises publiclyIndicatesIntendedOrActualChoice : Prop) : Prop :=
  elector ∧ onPollingStationPremises ∧ publiclyIndicatesIntendedOrActualChoice

/-- E-2.2, s. 281: Covered persons may not disclose assisted elector's choice. -/
def MunicipalAssistedElectorChoiceDisclosureBar (coveredDiscloser revealsWhichCandidateAssistedElectorVotedFor : Prop) : Prop :=
  coveredDiscloser ∧ revealsWhichCandidateAssistedElectorVotedFor

/-- E-2.2, s. 282: No compelled disclosure of candidate choice. -/
def MunicipalCompelledVoteDisclosureBar (compelledToDiscloseCandidateVotedFor : Prop) : Prop :=
  compelledToDiscloseCandidateVotedFor

/-- E-2.2, s. 283: Bars signs indicating covered political affiliation or support at polling location. -/
def MunicipalPollingStationPoliticalSignBar (onPollingStationPremises signIndicatesCoveredPoliticalMessage : Prop) : Prop :=
  onPollingStationPremises ∧ signIndicatesCoveredPoliticalMessage

/-- E-2.2, s. 284: Employment scope for neutrality rule. -/
def MunicipalEmployeePartisanNeutralityScopePartial (officerOrEmployeeOfMunicipalOrCoveredMandatary : Prop) : Prop :=
  officerOrEmployeeOfMunicipalOrCoveredMandatary

/-- E-2.2, s. 285: Listed acts excluded from partisan activity classification. -/
def MunicipalSpecifiedPoliticalParticipationExclusion (listedCivicParticipationAct : Prop) : Prop :=
  listedCivicParticipationAct

/-- E-2.2, s. 285.1: Chapter's advertising restrictions prevail for covered materials during election period. -/
def MunicipalElectionPosterRestrictionsLimitedToChapter (electionPeriod electionPosterOrBillboard : Prop) : Prop :=
  electionPeriod ∧ electionPosterOrBillboard

/-- E-2.2, s. 285.2: Positive rule for enumerated public property other than buildings. -/
def MunicipalElectionPosterPublicPropertyPositiveGate (coveredPublicProperty isBuilding : Prop) : Prop :=
  coveredPublicProperty ∧ ¬ isBuilding

/-- E-2.2, s. 285.3: Traffic, visibility and security constraints. -/
def MunicipalElectionPosterTrafficAndSecurityConditionsSatisfied (hindersTraffic obscuresRoadSigns compromisesRoadSafetyOrPublicSecurity : Prop) : Prop :=
  ¬ (hindersTraffic ∨ obscuresRoadSigns ∨ compromisesRoadSafetyOrPublicSecurity)

/-- E-2.2, s. 285.4: Placement prohibited at covered heritage sites and areas. -/
def MunicipalElectionPosterHeritagePlacementBar (classifiedHeritageImmovableOrSite otherCoveredHeritageArea : Prop) : Prop :=
  classifiedHeritageImmovableOrSite ∨ otherCoveredHeritageArea

/-- E-2.2, s. 285.5: Absolute ban on listed object placements. -/
def MunicipalElectionPosterProhibitedObjectPlacement (listedProhibitedInstallationObject : Prop) : Prop :=
  listedProhibitedInstallationObject

/-- E-2.2, s. 285.6: Quality, safety and repair criteria for posters and supports. -/
def MunicipalElectionPosterMaterialRequirementsSatisfied (goodQuality safe inGoodRepair : Prop) : Prop :=
  goodQuality ∧ safe ∧ inGoodRepair

/-- E-2.2, s. 285.7: Five-metre height cap for posters on public utility poles. -/
def MunicipalUtilityPolePosterHeightLimitSatisfied (heightCentimetres : Nat) : Prop :=
  heightCentimetres ≤ 500

/-- E-2.2, s. 285.8: Fifteen-day removal deadline. -/
def MunicipalElectionPosterRemovalTimely (removed : Prop) (daysAfterPollingDate : Nat) : Prop :=
  removed ∧ daysAfterPollingDate ≤ 15

/-- E-2.2, s. 285.9: Applicable advertiser must ensure compliance. -/
def MunicipalElectionPosterComplianceDutyApplies (responsiblePartyCandidateOrPrivateIntervenor : Prop) : Prop :=
  responsiblePartyCandidateOrPrivateIntervenor

/-- E-2.2, s. 286: Voter standing and listed contest grounds. -/
def MunicipalElectionContestStandingAndGroundSatisfied (entitledToVote atLeastOneStatutoryGround : Prop) : Prop :=
  entitledToVote ∧ atLeastOneStatutoryGround

/-- E-2.2, s. 287: Superior Court territorial forum and respondent. -/
def MunicipalElectionContestForumAndRespondentSatisfied (superiorCourtDistrictIncludesMunicipalTerritory respondentDeclaredElected : Prop) : Prop :=
  superiorCourtDistrictIncludesMunicipalTerritory ∧ respondentDeclaredElected

/-- E-2.2, s. 288: Thirty-day ordinary and ninety-day excess-expense deadlines. -/
def MunicipalElectionContestDeadlineSatisfied (excessElectionExpensesAlleged : Prop) (elapsedDaysFromApplicableTrigger : Nat) : Prop :=
  elapsedDaysFromApplicableTrigger ≤ 90 ∧ (¬ excessElectionExpensesAlleged → elapsedDaysFromApplicableTrigger ≤ 30)

/-- E-2.2, s. 289: Nullity alone or nullity with identified alternative candidate. -/
def MunicipalElectionContestReliefFormAvailable (requestsNullity alsoRequestsReplacement identifiedReplacement : Prop) : Prop :=
  requestsNullity ∧ (alsoRequestsReplacement → identifiedReplacement)

/-- E-2.2, s. 290: Priority hearing and decision. -/
def MunicipalElectionContestHeardByPreference (municipalElectionContestApplication : Prop) : Prop :=
  municipalElectionContestApplication

/-- E-2.2, s. 291: Civil rules of proof govern contest. -/
def MunicipalElectionContestCivilProofRulesApply (municipalElectionContestApplication : Prop) : Prop :=
  municipalElectionContestApplication

/-- E-2.2, s. 292: Confirms election, annuls or declares another person elected on annulment. -/
def MunicipalElectionContestCourtOutcomeWithinStatutoryTypes (confirmsElection annulsElection annulsAndDeclaresAlternative : Prop) : Prop :=
  confirmsElection ∨ annulsElection ∨ annulsAndDeclaresAlternative

/-- E-2.2, s. 292.1: Threshold for possible councillor declaration following annulment. -/
def MunicipalAnnulledMayoralCandidateCouncillorDeclarationPartialGate (mayoralCandidateOfAuthorizedParty electionAsMayorAnnulled : Prop) : Prop :=
  mayoralCandidateOfAuthorizedParty ∧ electionAsMayorAnnulled

/-- E-2.2, s. 293: Mandatory nullity with respondent involvement, knowledge or consent. -/
def MunicipalElectionNullityForKnownOrConsentedCorruptPractice (qualifyingPracticeEstablished respondentUsedPractice respondentKnewOrConsentedToOtherUse : Prop) : Prop :=
  qualifyingPracticeEstablished ∧ (respondentUsedPractice ∨ respondentKnewOrConsentedToOtherUse)

/-- E-2.2, s. 294: Mandatory nullity for potentially determining formal defect. -/
def MunicipalElectionNullityForMaterialFormalDefect (respondentFailedProperFormalities potentiallyDeterminingEffect : Prop) : Prop :=
  respondentFailedProperFormalities ∧ potentiallyDeterminingEffect

/-- E-2.2, s. 295: Appeal against merits judgment within 30 days. -/
def MunicipalElectionContestMeritsAppealTimely (appealFromJudgmentOnApplication : Prop) (daysAfterJudgment : Nat) : Prop :=
  appealFromJudgmentOnApplication ∧ daysAfterJudgment ≤ 30

/-- E-2.2, s. 296: Priority hearing on appeal. -/
def MunicipalElectionContestAppealHeardByPreference (municipalElectionContestAppeal : Prop) : Prop :=
  municipalElectionContestAppeal

end QuebecLaw.MunicipalElections.Provisions321To360
