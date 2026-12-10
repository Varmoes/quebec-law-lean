namespace QuebecLaw.EnvironmentQuality.JamesBayEnvironmentalBodies

/-- Section 1 identifies the statutory bodies and Act used in this regulation. -/
inductive DefinedTerm where
  | huntingFishingAndTrappingCoordinatingCommittee
  | jamesBayAdvisoryCommittee
  | environmentQualityAct

def definitionSource : DefinedTerm → String
  | .huntingFishingAndTrappingCoordinatingCommittee => "D-13.1"
  | .jamesBayAdvisoryCommittee => "Q-2, s. 134"
  | .environmentQualityAct => "Q-2"

inductive Jurisdiction where
  | quebec
  | canada
  | joint

inductive AppointingAuthority where
  | quebec
  | canada
  | localIndigenousGovernment
  deriving DecidableEq

/-- Shared jurisdictional vote weights for sections 2, 15 and 17. The local appointing
authority is the Cree Nation Government or the Kativik Regional Government as applicable. -/
def ordinaryCommitteeVotes : Jurisdiction → AppointingAuthority → Nat
  | .quebec, .canada | .canada, .quebec => 0
  | .joint, .localIndigenousGovernment => 2
  | _, _ => 1

/-- Section 2. The Coordinating Committee chair has one vote on jointly governed matters. -/
def advisoryCommitteeVotes (coordinatesHuntingFishingAndTrapping : Bool)
    (jurisdiction : Jurisdiction) (appointedBy : AppointingAuthority) : Nat :=
  match jurisdiction with
  | .joint => if coordinatesHuntingFishingAndTrapping then 1 else ordinaryCommitteeVotes jurisdiction appointedBy
  | _ => ordinaryCommitteeVotes jurisdiction appointedBy

/-- Section 3. Advisory Committee chair's additional vote is available on a tie. -/
def advisoryCastingVoteAvailable (tied : Prop) : Prop :=
  tied

/-- Section 4. A majority of votes cast decides. -/
def majorityOfVotesCast (votesFor votesCast : Nat) : Prop :=
  votesFor ≤ votesCast ∧ votesCast < 2 * votesFor

/-- Section 5. Chair and vice-chair appointing authorities in each year of a four-year
cycle, where year index zero denotes the first year. -/
def appointmentRotation (yearIndex : Nat) : AppointingAuthority × AppointingAuthority :=
  match yearIndex % 4 with
  | 0 => (.quebec, .canada)
  | 2 => (.canada, .quebec)
  | _ => (.localIndigenousGovernment, .localIndigenousGovernment)

/-- Section 6. Absent chair is replaced from among appointees of the same authority. -/
def alternateChairSelectionComplies (chairAbsent selectedBySameAuthorityAppointees
    selectedFromThoseAppointees : Prop) : Prop :=
  chairAbsent ∧ selectedBySameAuthorityAppointees ∧ selectedFromThoseAppointees

/-- Section 7. Only the exclusive jurisdiction voting restriction triggers chairing by the vice-chair. -/
def advisoryViceChairMayPreside (chairDisqualifiedUnderSection2ExclusiveRules : Prop) : Prop :=
  chairDisqualifiedUnderSection2ExclusiveRules

/-- Section 8. Term of each office in years. -/
def presidingOfficerTermYears : Nat := 1

/-- Sections 9 and 18. Determine the quorum from the committee's applicable threshold
and the presence of the appointing groups. -/
def committeeQuorum (jurisdiction : Jurisdiction) (exclusiveSize jointSize attending : Nat)
    (localPresent quebecPresent canadaPresent : Prop) : Prop :=
  match jurisdiction with
  | .quebec => exclusiveSize ≤ attending ∧ localPresent ∧ quebecPresent
  | .canada => exclusiveSize ≤ attending ∧ localPresent ∧ canadaPresent
  | .joint => jointSize ≤ attending ∧ localPresent ∧ quebecPresent ∧ canadaPresent

def advisoryQuorum (jurisdiction : Jurisdiction) (attending : Nat)
    (localPresent quebecPresent canadaPresent : Prop) : Prop :=
  committeeQuorum jurisdiction 5 7 attending localPresent quebecPresent canadaPresent

/-- Section 10. Written proxy among appointees of the same authority for an absent member. -/
def proxyMayBeExercised (written sameAppointingAuthority principalAbsent : Prop) : Prop :=
  written ∧ sameAppointingAuthority ∧ principalAbsent

/-- Section 11. Annual meeting minimum. -/
def regularMeetingCountComplies (meetingCount : Nat) : Prop :=
  4 ≤ meetingCount

/-- Sections 12 and 20. Chair calls a special meeting within twenty days of a qualifying request. -/
def specialMeetingCallComplies (minimumMembers requestingMembers daysAfterReceipt : Nat)
    (writtenRequest statesPurpose : Prop) : Prop :=
  minimumMembers ≤ requestingMembers ∧ daysAfterReceipt ≤ 20 ∧ writtenRequest ∧ statesPurpose

/-- Section 13. Presiding officer must be the chair or properly acting vice-chair. -/
def presidingOfficerEligible (isChair isProperlyActingViceChair : Prop) : Prop :=
  isChair ∨ isProperlyActingViceChair

/-- Section 14. Staffing cap and core secretariat records duties. -/
def secretariatComplies (fullTimeEmployees : Nat) (agendaAndMinutesSentInAdvance officialRecordKept : Prop) :
    Prop :=
  fullTimeEmployees ≤ 5 ∧ agendaAndMinutesSentInAdvance ∧ officialRecordKept

/-- Section 15. Evaluating Committee vote weights. -/
def evaluatingCommitteeVotes := ordinaryCommitteeVotes

/-- Section 16. Adapted rules for Evaluating Committee presiding officers. -/
def evaluatingCommitteeImports (sectionNumber : Nat) : Prop :=
  sectionNumber = 3 ∨ sectionNumber = 5 ∨ sectionNumber = 8

/-- Section 17. Kativik Environmental Advisory Committee vote weights. -/
def kativikAdvisoryVotes := ordinaryCommitteeVotes

/-- Section 18. Quorum of the Kativik Environmental Advisory Committee. -/
def kativikAdvisoryQuorum (jurisdiction : Jurisdiction) (attending : Nat)
    (localPresent quebecPresent canadaPresent : Prop) : Prop :=
  committeeQuorum jurisdiction 4 6 attending localPresent quebecPresent canadaPresent

/-- Section 19. Vice-chair may preside only when the chair is barred from voting by the exclusive rules. -/
def kativikViceChairMayPreside (chairDisqualifiedUnderSection17ExclusiveRules : Prop) : Prop :=
  chairDisqualifiedUnderSection17ExclusiveRules

/-- Section 20. Cross-references adopted with adaptations for the Kativik advisory committee. -/
def kativikAdvisoryImports (sectionNumber : Nat) : Prop :=
  (3 ≤ sectionNumber ∧ sectionNumber ≤ 6) ∨ sectionNumber = 8 ∨
    (10 ≤ sectionNumber ∧ sectionNumber ≤ 14)

/-- Section 20. Kativik’s special-meeting rule uses a three-member threshold. -/
def kativikSpecialMeetingCallComplies (requestingMembers daysAfterReceipt : Nat)
    (signedWrittenRequest statesPurpose : Prop) : Prop :=
  specialMeetingCallComplies 3 requestingMembers daysAfterReceipt signedWrittenRequest statesPurpose

/-- Section 21. A Kativik Environmental Quality Commission chair only votes to break a tie. -/
def kativikCommissionVotes (isChair tied : Bool) : Nat :=
  if isChair && !tied then 0 else 1

/-- Section 22. Commission quorum with two representatives of each named appointing group. -/
def kativikCommissionQuorum (attending kativikAppointees quebecAppointees : Nat) : Prop :=
  5 ≤ attending ∧ 2 ≤ kativikAppointees ∧ 2 ≤ quebecAppointees

end QuebecLaw.EnvironmentQuality.JamesBayEnvironmentalBodies
