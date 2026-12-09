/-! Partial historical models of C-26, r. 248. -/

namespace QuebecLaw.ProfessionalCode.HistoricalMedicalTechnologistElections

structure HistoricalContext where
  date : Nat
  archivedVersionApplies : Prop

def HistoricalContext.applies (c : HistoricalContext) : Prop :=
  20120901 ≤ c.date ∧ c.date < 20190221 ∧ c.archivedVersionApplies

inductive ElectionRegion where
  | basSaintLaurentAndGaspesieIlesDeLaMadeleine
  | quebecAndChaudiereAppalaches
  | estrie | outaouais | coteNord
  | saguenayLacSaintJean | mauricieBoisFrancs
  | montrealAndLaval | monteregie | lanaudiereAndLaurentides
  | abitibiTemiscamingueAndNordDuQuebec
  deriving DecidableEq

def ElectionRegion.cycleStart (r : ElectionRegion) : Nat :=
  match r with
  | .basSaintLaurentAndGaspesieIlesDeLaMadeleine
  | .quebecAndChaudiereAppalaches | .estrie | .outaouais | .coteNord => 2007
  | _ => 2008

/-- Section 30. Ballot categories are stored separately. Both secretary and scrutineers
initial the seals. All envelopes, including rejected envelopes, are retained. -/
def preservationCompliant (c : HistoricalContext)
    (separateBallotCategories allEnvelopesPreserved sealedAndInitialled : Prop) : Prop :=
  c.applies ∧ separateBallotCategories ∧ allEnvelopesPreserved ∧ sealedAndInitialled

/-- Section 1. Applies to president and directors of the Order. -/
def electionWithinScope (c : HistoricalContext)
    (presidentOrDirectorElectionOfOrder : Prop) : Prop :=
  c.applies ∧ (presidentOrDirectorElectionOfOrder)

/-- Section 2. Region by D-11, r. 1. -/
def regionRecognized (c : HistoricalContext)
    (includedInAdministrativeRegionsOrder : Prop) : Prop :=
  c.applies ∧ (includedInAdministrativeRegionsOrder)

/-- Section 3. Incorporates Code of Civil Procedure ss. 82 and 83 on holidays. -/
def holidayRuleApplies (c : HistoricalContext)
    (article : Nat) : Prop :=
  c.applies ∧ (20160101 ≤ c.date ∧ (article = 82 ∨ article = 83))

/-- Section 4. Board election timing and five-day written notice. -/
def boardElectionCompliant (c : HistoricalContext)
    (noticeDays : Nat) (electedDirectorsElect outgoingTermExpires firstBoardAfterAnnualMeetingFollowingElection writtenNoticeComplete : Prop) : Prop :=
  c.applies ∧ (5 ≤ noticeDays ∧ electedDirectorsElect ∧ outgoingTermExpires ∧ firstBoardAfterAnnualMeetingFollowingElection ∧ writtenNoticeComplete)

/-- Section 5. Secretary administers regulation and oversees voting. -/
def secretarySupervisesVoting (c : HistoricalContext) : Prop :=
  c.applies

/-- Section 6. Board designee substitutes from 60 days before through 10 days after close for listed triggers. -/
def secretarySubstituteActs (c : HistoricalContext)
    (daysFromClose : Int) (absentIllRefusedOrCandidate boardDesignee : Prop) : Prop :=
  c.applies ∧ ((-60 : Int) ≤ daysFromClose ∧ daysFromClose ≤ 10 ∧ absentIllRefusedOrCandidate ∧ boardDesignee)

/-- Section 7. Ballot closes second Monday in May at 17:00, subject to incorporated calendar rules. -/
def votingCloses (c : HistoricalContext)
    (month mondayOrdinal hour minute : Nat) (isMonday : Prop) : Prop :=
  c.applies ∧ (month = 5 ∧ mondayOrdinal = 2 ∧ hour = 17 ∧ minute = 0 ∧ isMonday)

/-- Section 8. Term starts at first board meeting after annual general meeting. -/
def officeBegins (c : HistoricalContext)
    (electedOrUnopposed firstBoardMeetingAfterAnnualMeeting : Prop) : Prop :=
  c.applies ∧ (electedOrUnopposed ∧ firstBoardMeetingAfterAnnualMeeting)

/-- Section 9. Three-year term or shorter remaining director term. -/
def presidentialTermMonths (c : HistoricalContext)
    (remainingDirectorTermMonths : Option Nat) (months : Nat) : Prop :=
  c.applies ∧ (months = (remainingDirectorTermMonths.map (min 36)).getD 36)

/-- Section 10. Directors serve three years. -/
def directorTermYears (c : HistoricalContext)
    (years : Nat) : Prop :=
  c.applies ∧ (years = 3)

/-- Section 10.1. Enumerates eleven region groups in two triennial cycles beginning 2007 or 2008. -/
def regionalDirectorsElectionDue (c : HistoricalContext)
    (region : ElectionRegion) (year : Nat) : Prop :=
  c.applies ∧ (region.cycleStart ≤ year ∧ (year - region.cycleStart) % 3 = 0)

/-- Section 11. 60-to-45-day notice and nomination form to regional voters or all members for universal presidential ballot. -/
def electionNoticeCompliant (c : HistoricalContext)
    (daysBeforeClose : Nat) (requiredRecipients completeNotice correctNominationForm : Prop) : Prop :=
  c.applies ∧ (45 ≤ daysBeforeClose ∧ daysBeforeClose ≤ 60 ∧ requiredRecipients ∧ completeNotice ∧ correctNominationForm)

/-- Section 12. Candidate and three members sign applicable form. -/
def nominationFormCompliant (c : HistoricalContext)
    (memberSigners : Nat) (candidateSigned correctForm : Prop) : Prop :=
  c.applies ∧ (memberSigners = 3 ∧ candidateSigned ∧ correctForm)

/-- Section 13. Receipt by 18:00 on final filing date thirty days before close. -/
def nominationTimely (c : HistoricalContext)
    (daysBeforeClose minutesFromMidnight : Nat) (complete : Prop) : Prop :=
  c.applies ∧ (complete ∧ (30 < daysBeforeClose ∨ (daysBeforeClose = 30 ∧ minutesFromMidnight ≤ 18 * 60)))

/-- Section 14. CV and photo dimension limits for submitted materials. -/
def candidateMaterialsWithinLimits (c : HistoricalContext)
    (cvWidthCm cvHeightCm photoWidthMm photoHeightMm : Nat) : Prop :=
  c.applies ∧ (cvWidthCm ≤ 22 ∧ cvHeightCm ≤ 28 ∧ photoWidthMm ≤ 50 ∧ photoHeightMm ≤ 70)

/-- Section 15. Presidential ballot form, official paper, year, name order and certification. -/
def presidentialBallotCompliant (c : HistoricalContext)
    (correctForm officialPaper yearShown namesAlphabetical certified : Prop) : Prop :=
  c.applies ∧ (correctForm ∧ officialPaper ∧ yearShown ∧ namesAlphabetical ∧ certified)

/-- Section 16. Director ballot also identifies region and seats. -/
def directorBallotCompliant (c : HistoricalContext)
    (correctForm officialPaper yearShown regionShown namesAlphabetical seatsShown certified : Prop) : Prop :=
  c.applies ∧ (correctForm ∧ officialPaper ∧ yearShown ∧ regionShown ∧ namesAlphabetical ∧ seatsShown ∧ certified)

/-- Section 17. Sworn proof of qualifying problem triggers replacement ballot. -/
def replacementBallotRequired (c : HistoricalContext)
    (member qualifyingDefectLossOrNonReceipt swornStatement : Prop) : Prop :=
  c.applies ∧ (member ∧ qualifyingDefectLossOrNonReceipt ∧ swornStatement)

/-- Section 18. Matching sealed inner and outer envelopes to secretary. -/
def ballotEnvelopeCompliant (c : HistoricalContext)
    (matchingSealedInner sealedOuter sentToSecretary : Prop) : Prop :=
  c.applies ∧ (matchingSealedInner ∧ sealedOuter ∧ sentToSecretary)

/-- Section 19. Secretary records timely arrivals, time and initials, deposits in sealed box. -/
def timelyEnvelopeProcessingCompliant (c : HistoricalContext)
    (receivedBeforeClose electorRecorded dateHourInitialsMarked depositedInSealedBox : Prop) : Prop :=
  c.applies ∧ (receivedBeforeClose ∧ electorRecorded ∧ dateHourInitialsMarked ∧ depositedInSealedBox)

/-- Section 20. Final seals at close if count deferred, with attendance entitlement. -/
def finalSealsRequired (c : HistoricalContext)
    (countDeferred : Prop) : Prop :=
  c.applies ∧ (countDeferred)

/-- Section 21. Secretary and scrutineers take prescribed oath. -/
def electionOathsRequired (c : HistoricalContext) : Prop :=
  c.applies

/-- Section 22. Count within ten days, prescribed attendance and three-day written notice. -/
def countArrangementsCompliant (c : HistoricalContext)
    (daysAfterClose daysNotice : Nat) (afterPollClose eligibleVenue scrutineersPresent candidatesOrRepresentativesMayAttend writtenNotice : Prop) : Prop :=
  c.applies ∧ (afterPollClose ∧ daysAfterClose ≤ 10 ∧ 3 ≤ daysNotice ∧ eligibleVenue ∧ scrutineersPresent ∧ candidatesOrRepresentativesMayAttend ∧ writtenNotice)

/-- Section 23. Reject noncompliant envelope or one from person outside roll at 45-day cutoff. -/
def rejectOuterEnvelopeUnopened (c : HistoricalContext)
    (illegalOrNoncompliant memberOnFortyFifthDayBeforeClose : Prop) : Prop :=
  c.applies ∧ (illegalOrNoncompliant ∨ ¬ memberOnFortyFifthDayBeforeClose)

/-- Section 24. Keep only first envelope among duplicates for same elector and position. -/
def keepFirstDuplicateEnvelope (c : HistoricalContext)
    (firstReceivedForSameElectorAndPosition : Prop) : Prop :=
  c.applies ∧ (firstReceivedForSameElectorAndPosition)

/-- Section 25. Reject identifying inner envelope unopened or ballot without inner envelope. -/
def rejectIdentifyingInnerOrLooseBallot (c : HistoricalContext)
    (identifyingMark ballotOutsideInner : Prop) : Prop :=
  c.applies ∧ (identifyingMark ∨ ballotOutsideInner)

/-- Section 26. Seven rejection grounds, read with section 27 overflow exception. -/
def rejectBallot (c : HistoricalContext)
    (marks seats : Nat) (uncertified notProvided identifiesElector placedOutsideReservedSquares blank contraryToCodeArt71 damagedStainedOrCrossedOut : Prop) : Prop :=
  c.applies ∧ (seats < marks ∨ uncertified ∨ notProvided ∨ identifiesElector ∨ placedOutsideReservedSquares ∨ blank ∨ contraryToCodeArt71 ∨ damagedStainedOrCrossedOut)

/-- Section 27. Mark inside reserved square that extends beyond it is insufficient on its own to reject. -/
def overflowAloneInsufficient (c : HistoricalContext)
    (markInReservedSquareAndOnlyOverflow : Prop) : Prop :=
  c.applies ∧ (markInReservedSquareAndOnlyOverflow)

/-- Section 28. Secretary decides eligible validity challenge immediately. -/
def secretaryDecidesValidityChallenge (c : HistoricalContext)
    (byScrutineerCandidateOrRepresentative concernsBallotValidity : Prop) : Prop :=
  c.applies ∧ (byScrutineerCandidateOrRepresentative ∧ concernsBallotValidity)

/-- Section 29. Immediate drawing of lots to resolve tie affecting selection. -/
def drawRequiredForTie (c : HistoricalContext)
    (outcomeDeterminingTie : Prop) : Prop :=
  c.applies ∧ (outcomeDeterminingTie)

/-- Section 30. Disposal is permitted after one-year retention. -/
def materialsMayBeDisposed (c : HistoricalContext)
    (retainedForAtLeastOneYear : Prop) : Prop :=
  c.applies ∧ (retainedForAtLeastOneYear)

/-- Section 31. Result shared with each candidate and presented at first board and annual general meetings. -/
def resultDistributionCompliant (c : HistoricalContext)
    (eachCandidate firstBoardMeeting followingAnnualGeneralMeeting : Prop) : Prop :=
  c.applies ∧ (eachCandidate ∧ firstBoardMeeting ∧ followingAnnualGeneralMeeting)

/-- Section 31.1. Protects pre-25 January 2007 incumbents until specified ending event. -/
def incumbentTransitionContinues (c : HistoricalContext)
    (electedDate : Nat) (termExpired resigned died struckOff : Prop) : Prop :=
  c.applies ∧ (electedDate < 20070125 ∧ ¬ (termExpired ∨ resigned ∨ died ∨ struckOff))

end QuebecLaw.ProfessionalCode.HistoricalMedicalTechnologistElections
