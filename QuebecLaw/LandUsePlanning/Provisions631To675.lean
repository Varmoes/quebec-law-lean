namespace QuebecLaw.LandUsePlanning.Provisions631To675

/-- A-19.1, s. 188.1. Withdrawal takes effect for affected deliberations when the certified resolution is sent. -/
def withdrawalEndsParticipation (certifiedResolutionSentByRegisteredMail deliberationWithinWithdrawnFunction : Prop) : Prop :=
  certifiedResolutionSentByRegisteredMail ∧ deliberationWithinWithdrawnFunction

/-- A-19.1, s. 188.2. Reversal restores participation upon sending. -/
def withdrawalReversalRestoresParticipation (certifiedReversalSentByRegisteredMail deliberationWithinRestoredFunction : Prop) : Prop :=
  certifiedReversalSentByRegisteredMail ∧ deliberationWithinRestoredFunction

/-- A-19.1, s. 188.3. By-law authority over withdrawal and reversal, including financial terms. -/
def withdrawalTermsByLawWithinScope (rcmByLaw addressesAdministrationOrFinances concernsWithdrawalOrReversal : Prop) : Prop :=
  rcmByLaw ∧ addressesAdministrationOrFinances ∧ concernsWithdrawalOrReversal

/-- A-19.1, s. 194. Warden heads and presides over council. -/
def wardenPresidingRole (actorIsWarden : Prop) : Prop :=
  actorIsWarden

/-- A-19.1, s. 197. Two different casting-vote routes. -/
def wardenCastingVoteAvailable (electedUnder210_26Or210_26_1 tie wardenRepresentsIneligibleMunicipality electedUnder210_29_2 unableToReachEitherDecision : Prop) : Prop :=
  (electedUnder210_26Or210_26_1 ∧ tie ∧ ¬ wardenRepresentsIneligibleMunicipality) ∨ (electedUnder210_29_2 ∧ unableToReachEitherDecision)

/-- A-19.1, s. 198. Ordinary council appointment and special warden appointment routes. -/
def deputyWardenAppointmentComplies (specialWardenElection councilAppointsFromMayors wardenAppointsCouncilMemberAndSendsSignedWriting : Prop) : Prop :=
  (specialWardenElection ∧ wardenAppointsCouncilMemberAndSendsSignedWriting) ∨ (¬ specialWardenElection ∧ councilAppointsFromMayors)

/-- A-19.1, s. 199. Minimum regular meeting frequency after initial election. -/
def regularMeetingFrequencyMet (afterFirstWardenElection atLeastOneRegularMeetingEveryTwoMonths : Prop) : Prop :=
  afterFirstWardenElection → atLeastOneRegularMeetingEveryTwoMonths

/-- A-19.1, s. 200. At least one-third of eligible members and one-half of eligible votes represented. -/
def rcmQuorumMet (eligibleMembers presentEligibleMembers eligibleVotes representedVotes : Nat) : Prop :=
  presentEligibleMembers ≤ eligibleMembers ∧ representedVotes ≤ eligibleVotes ∧ 0 < eligibleMembers ∧ eligibleMembers ≤ 3 * presentEligibleMembers ∧ eligibleVotes ≤ 2 * representedVotes

/-- A-19.1, s. 201. Strict majorities of votes and represented population for the applicable decision direction. -/
def rcmDoubleMajorityMet (favourableVotes votesCast supportingPopulation participatingPopulation : Nat) : Prop :=
  favourableVotes ≤ votesCast ∧ supportingPopulation ≤ participatingPopulation ∧ votesCast < 2 * favourableVotes ∧ participatingPopulation < 2 * supportingPopulation

/-- A-19.1, s. 202. Round adjusted votes upward only if the first discarded digit is greater than five. -/
def roundAdjustedVotes (wholeVotes firstDecimalDigit : Nat) : Nat :=
  wholeVotes + (if 5 < firstDecimalDigit then 1 else 0)

/-- A-19.1, s. 203. One-use veto suspension and earlier council lifting. -/
def vetoSuspendsDeliberation (orderConfersVeto firstVetoOnQuestion stillWithinNinetyDays councilLifted : Prop) : Prop :=
  orderConfersVeto ∧ firstVetoOnQuestion ∧ stillWithinNinetyDays ∧ ¬ councilLifted

/-- A-19.1, s. 205. Contribution subject to other legislation and exception for withdrawn function. -/
def rcmExpenseContributionRequired (municipalityWithinRcm contraryLegislation functionFromWhichMunicipalityWithdrew : Prop) : Prop :=
  municipalityWithinRcm ∧ ¬ contraryLegislation ∧ ¬ functionFromWhichMunicipalityWithdrew

/-- A-19.1, s. 205.1. Authority to prescribe aliquot shares and payment conditions. -/
def rcmExpenseShareByLawWithinScope (rcmCouncilByLaw setsExpenseShareOrPaymentTerms : Prop) : Prop :=
  rcmCouncilByLaw ∧ setsExpenseShareOrPaymentTerms

/-- A-19.1, s. 218. Authentication routes for Commission assessments and records. -/
def commissionDocumentAuthentic (assessmentSignedByChairOrSecretary coveredRecordCertifiedByAuthorizedPerson : Prop) : Prop :=
  assessmentSignedByChairOrSecretary ∨ coveredRecordCertifiedByAuthorizedPerson

end QuebecLaw.LandUsePlanning.Provisions631To675
