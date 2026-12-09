/-! Partial models for C-26, r. 275. -/

namespace QuebecLaw.ProfessionalCode.HistoricalTranslatorOrderElections

structure HistoricalContext where
  date : Nat
  versionApplies : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20120901 ≤ c.date ∧ c.date < 20150312 ∧ c.versionApplies

/-- Principal practice outside Québec deemed Outaouais for voting. -/
def deemedOutaouaisForVoting (c : HistoricalContext) (outsideQuebec : Prop) : Prop :=
  c.applies ∧ outsideQuebec

/-- Incorporates former Code of Civil Procedure articles 6–8. -/
def nonJuridicalDayRuleApplies (c : HistoricalContext) (article : Nat) : Prop :=
  c.applies ∧ 6 ≤ article ∧ article ≤ 8

/-- Secretary administers and supervises voting. -/
def secretarySupervisesVoting (c : HistoricalContext) : Prop :=
  c.applies

/-- Board designee substitutes from 60 days before close through count on specified grounds. -/
def secretarySubstituteActs (c : HistoricalContext) (qualifyingPeriod qualifyingGround boardDesignee : Prop) : Prop :=
  c.applies ∧ qualifyingPeriod ∧ qualifyingGround ∧ boardDesignee

/-- Three scrutineers and one alternate from members outside board and staff. -/
def scrutineerAppointments (c : HistoricalContext) (regular alternates : Nat) (boardAppointed eligibleMembers : Prop) : Prop :=
  c.applies ∧ regular = 3 ∧ alternates = 1 ∧ boardAppointed ∧ eligibleMembers

/-- Election by elected directors at first following meeting. -/
def boardPresidentElectionTiming (c : HistoricalContext) (electedDirectorsElect firstMeeting : Prop) : Prop :=
  c.applies ∧ electedDirectorsElect ∧ firstMeeting

/-- Member election ten days before annual meeting. -/
def memberElectionDate (c : HistoricalContext) (daysBeforeAnnualMeeting : Nat) : Prop :=
  c.applies ∧ daysBeforeAnnualMeeting = 10

/-- Close at 17:00 ten days before meeting. -/
def memberElectionClose (c : HistoricalContext) (daysBeforeAnnualMeeting hour minute : Nat) : Prop :=
  c.applies ∧ daysBeforeAnnualMeeting = 10 ∧ hour = 17 ∧ minute = 0

/-- Office begins at first following board meeting. -/
def termBegins (c : HistoricalContext) (firstBoardMeetingAfterElection : Prop) : Prop :=
  c.applies ∧ firstBoardMeetingAfterElection

/-- President’s one-year term. -/
def presidentialTerm (c : HistoricalContext) (years : Nat) : Prop :=
  c.applies ∧ years = 1

/-- Director’s two-year term with re-election allowed. -/
def electedDirectorTerm (c : HistoricalContext) (years : Nat) : Prop :=
  c.applies ∧ years = 2

/-- Regional-sector notice 60–45 days before close. -/
def directorElectionNotice (c : HistoricalContext) (daysBeforeClose : Nat) (allRelevantMembersNotified requiredDetails : Prop) : Prop :=
  c.applies ∧ 45 ≤ daysBeforeClose ∧ daysBeforeClose ≤ 60 ∧ allRelevantMembersNotified ∧ requiredDetails

/-- Universal presidential notice within same window. -/
def presidentElectionNotice (c : HistoricalContext) (daysBeforeClose : Nat) (universalElection allMembersNotified requiredDetails : Prop) : Prop :=
  c.applies ∧ universalElection ∧ 45 ≤ daysBeforeClose ∧ daysBeforeClose ≤ 60 ∧ allMembersNotified ∧ requiredDetails

/-- Five signers with regional director domicile and permit conditions. -/
def nominationFormCompliant (c : HistoricalContext) (signers : Nat) (properForm allSignersMembers regionalElection permitAndDomicileMatch : Prop) : Prop :=
  c.applies ∧ signers = 5 ∧ properForm ∧ allSignersMembers ∧ (regionalElection → permitAndDomicileMatch)

/-- Nomination thirty days before close with final 17:00 cutoff. -/
def nominationTimely (c : HistoricalContext) (daysBeforeClose minutesFromMidnight : Nat) : Prop :=
  c.applies ∧ (30 < daysBeforeClose ∨ (daysBeforeClose = 30 ∧ minutesFromMidnight ≤ 17 * 60))

/-- Limits on CV and photo dimensions. -/
def candidateMaterialsWithinLimits (c : HistoricalContext) (cvWidthCm cvHeightCm photoWidthMm photoHeightMm : Nat) : Prop :=
  c.applies ∧ cvWidthCm ≤ 22 ∧ cvHeightCm ≤ 28 ∧ photoWidthMm ≤ 50 ∧ photoHeightMm ≤ 70

/-- Presidential form, contents and certification. -/
def presidentialBallotCompliant (c : HistoricalContext) (properForm officialPaper showsYear alphabeticalCandidates certified : Prop) : Prop :=
  c.applies ∧ properForm ∧ officialPaper ∧ showsYear ∧ alphabeticalCandidates ∧ certified

/-- Director form, contents and certification. -/
def directorBallotCompliant (c : HistoricalContext) (properForm officialPaper showsYear showsRegionAndSector alphabeticalCandidates showsSeats certified : Prop) : Prop :=
  c.applies ∧ properForm ∧ officialPaper ∧ showsYear ∧ showsRegionAndSector ∧ alphabeticalCandidates ∧ showsSeats ∧ certified

/-- Replacement for qualifying defect, loss or nonreceipt under oath. -/
def replacementBallotRequired (c : HistoricalContext) (member qualifyingProblem swornStatement : Prop) : Prop :=
  c.applies ∧ member ∧ qualifyingProblem ∧ swornStatement

/-- Sealed inner and outer envelopes sent to secretary. -/
def sealedDoubleEnvelopeProcedure (c : HistoricalContext) (matchingSealedInner sealedOuter sentToSecretary : Prop) : Prop :=
  c.applies ∧ matchingSealedInner ∧ sealedOuter ∧ sentToSecretary

/-- Record, mark and deposit timely envelopes unopened. -/
def receiptProcessingCompliant (c : HistoricalContext) (timely voterRecorded outerMarkedUnopened depositedInSealedBox : Prop) : Prop :=
  c.applies ∧ timely ∧ voterRecorded ∧ outerMarkedUnopened ∧ depositedInSealedBox

/-- Secretary and scrutineers swear prescribed oath. -/
def electionOathsRequired (c : HistoricalContext) : Prop :=
  c.applies

/-- Final seals at close for deferred count. -/
def finalBoxSealsRequired (c : HistoricalContext) (countDeferred : Prop) : Prop :=
  c.applies ∧ countDeferred

/-- Ten-day count deadline and three-day notice with prescribed venue and attendance. -/
def countingArrangementsCompliant (c : HistoricalContext) (daysAfterClose noticeDays : Nat) (afterClose authorizedVenue scrutineersPresent eligibleObserversAllowed : Prop) : Prop :=
  c.applies ∧ afterClose ∧ daysAfterClose ≤ 10 ∧ 3 ≤ noticeDays ∧ authorizedVenue ∧ scrutineersPresent ∧ eligibleObserversAllowed

/-- Reject noncompliant outer envelopes unopened. -/
def outerEnvelopeRejectedUnopened (c : HistoricalContext) (noncompliant : Prop) : Prop :=
  c.applies ∧ noncompliant

/-- Accept only first duplicate for voter and position. -/
def duplicateEnvelopeRetained (c : HistoricalContext) (firstForVoterAndPosition : Prop) : Prop :=
  c.applies ∧ firstForVoterAndPosition

/-- Reject identifying inner envelopes unopened and loose ballots. -/
def innerEnvelopeOrLooseBallotRejected (c : HistoricalContext) (identifyingInner looseBallot : Prop) : Prop :=
  c.applies ∧ (identifyingInner ∨ looseBallot)

/-- Section 28 grounds, read with section 29. A mark extending past its reserved space
is distinct from a mark placed only outside that space. -/
def ballotRejected (c : HistoricalContext) (seats marks : Nat) (notCertified notProvided identifiesVoter nonCandidate blank markPlacedOutsideAllReservedSpaces fancifulOrInjurious : Prop) : Prop :=
  c.applies ∧ (seats < marks ∨ notCertified ∨ notProvided ∨ identifiesVoter ∨ nonCandidate ∨ blank ∨ markPlacedOutsideAllReservedSpaces ∨ fancifulOrInjurious)

/-- Overflow alone insufficient if mark is in reserved space. -/
def overflowAloneInsufficient (c : HistoricalContext) (overflowOnly : Prop) : Prop :=
  c.applies ∧ overflowOnly

/-- Secretary immediately and finally decides validity challenge. -/
def secretarySettlesBallotChallenge (c : HistoricalContext) (validityChallenge : Prop) : Prop :=
  c.applies ∧ validityChallenge

/-- Immediate draw for tie affecting outcome. -/
def tieRequiresImmediateDraw (c : HistoricalContext) (outcomeDeterminativeTie : Prop) : Prop :=
  c.applies ∧ outcomeDeterminativeTie

/-- Separate, seal, initial and retain materials for one year then destroy. -/
def retentionAndDestructionCompliant (c : HistoricalContext) (yearsKept : Nat) (separated sealedAndInitialled thenDestroyed : Prop) : Prop :=
  c.applies ∧ yearsKept = 1 ∧ separated ∧ sealedAndInitialled ∧ thenDestroyed

/-- Send statement to candidates and present at first board and general meetings. -/
def statementDistributionCompliant (c : HistoricalContext) (allCandidates firstBoardMeeting firstGeneralMeeting : Prop) : Prop :=
  c.applies ∧ allCandidates ∧ firstBoardMeeting ∧ firstGeneralMeeting

end QuebecLaw.ProfessionalCode.HistoricalTranslatorOrderElections
