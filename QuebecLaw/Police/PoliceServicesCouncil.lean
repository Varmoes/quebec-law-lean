namespace QuebecLaw.Police.PoliceServicesCouncil

/-- Section 303.1: the Council is established under the Minister's authority. -/
def councilEstablishedUnderMinisterAuthority : Prop := True

inductive PoliceServicesTopic where
  | publicNeeds | directionsPrioritiesAndCoordination | cost
  | emergingNeedsNewRealitiesAndQuality | otherPoliceServicesInQuebec

/-- Section 303.2: Council advice covers these topics and any ministerial referral. -/
def opinionRequiredOnPoliceServicesTopic (_topic : PoliceServicesTopic) : Prop := True

def compliantMinisterialReferralResponse (referredByMinister opinionDeliveredWithinSpecifiedTime :
    Prop) : Prop := referredByMinister → opinionDeliveredWithinSpecifiedTime

/-- Sections 303.3–303.4: recommendations are within remit and outputs go to the Minister. -/
def mayRecommend (withinEntrustedResponsibilities : Prop) : Prop :=
  withinEntrustedResponsibilities

def mustSendCouncilOutputToMinister (councilOpinion councilRecommendation : Prop) : Prop :=
  councilOpinion ∨ councilRecommendation

inductive Seat where
  | federationQuebecoiseMunicipalites | unionMunicipalitesQuebec | villeMontreal
  | indigenousNations | sureteManagement | montrealPoliceManagement | quebecCityPoliceManagement
  | municipalLevels1_2_3Management | firstNationsPoliceChiefs | policeDirectors
  | nationalPoliceSchool | provincialPoliceAssociation | montrealPoliceFraternity
  | federationMunicipalPolice | internationalCrimePreventionCentre | ministryPersonnel
  deriving DecidableEq

def seatAllocation : List (Seat × Nat) :=
  [(.federationQuebecoiseMunicipalites, 2), (.unionMunicipalitesQuebec, 2), (.villeMontreal, 1),
    (.indigenousNations, 1), (.sureteManagement, 1), (.montrealPoliceManagement, 1),
    (.quebecCityPoliceManagement, 1), (.municipalLevels1_2_3Management, 2),
    (.firstNationsPoliceChiefs, 1), (.policeDirectors, 1), (.nationalPoliceSchool, 1),
    (.provincialPoliceAssociation, 1), (.montrealPoliceFraternity, 1), (.federationMunicipalPolice, 1),
    (.internationalCrimePreventionCentre, 1), (.ministryPersonnel, 3)]

/-- Section 303.5: 21 seats with designated chair and vice-chair and the prescribed selection process. -/
def validCouncilComposition (members : List Seat)
    (hasChairAndViceChair ministerAppointedRepresentativesOnRecommendations
    personnelMembersChosenFromMinistry : Prop) : Prop :=
  members.length = 21 ∧
    (∀ allocation ∈ seatAllocation,
      members.countP (fun seat => decide (seat = allocation.1)) = allocation.2) ∧
    hasChairAndViceChair ∧ ministerAppointedRepresentativesOnRecommendations ∧
    personnelMembersChosenFromMinistry

def councilSeatMayVote (seat : Seat) : Prop := seat ≠ .ministryPersonnel

/-- Section 303.6: the municipalities' two associations supply the alternating chair. -/
def chairRotates (previous next : Seat) : Prop :=
  (previous = .federationQuebecoiseMunicipalites ∧ next = .unionMunicipalitesQuebec) ∨
    (previous = .unionMunicipalitesQuebec ∧ next = .federationQuebecoiseMunicipalites)

def compliantChairDesignation (previous next : Seat)
    (ministerDesignated rotatesOnTwoYearCycle : Prop) : Prop :=
  ministerDesignated ∧ rotatesOnTwoYearCycle ∧ chairRotates previous next

def compliantViceChairDesignation (ministerDesignated rotatesOnTwoYearCycle
    amongDifferentPoliceForceManagementRepresentatives : Prop) : Prop :=
  ministerDesignated ∧ rotatesOnTwoYearCycle ∧ amongDifferentPoliceForceManagementRepresentatives

/-- Section 303.7: chair functions and Ministry secretariat. -/
def chairDutiesMet (presides ensuresSmoothOperation liaisesWithMinister : Prop) : Prop :=
  presides ∧ ensuresSmoothOperation ∧ liaisesWithMinister

def viceChairMustAssumeFunctions (chairAbsent chairUnableToAct : Prop) : Prop :=
  chairAbsent ∨ chairUnableToAct

def secretariatIsMinistryResponsibility : Prop := True

/-- Section 303.8: the term cap coexists with renewal and holdover. -/
def withinMemberTermCap (months : Nat) : Prop := months ≤ 24

def councilMemberTermRenewable : Prop := True

def memberRemainsAtEndOfTerm (termEnded replaced reappointed : Prop) : Prop :=
  termEnded ∧ ¬replaced ∧ ¬reappointed

/-- Section 303.9: the three-meeting rule creates a vacancy and the replacement serves the balance. -/
def vacancyFromAbsences (consecutiveMeetingsMissed : Nat) : Prop :=
  3 ≤ consecutiveMeetingsMissed

def compliantVacancyReplacement (midtermVacancy filledForUnexpiredTerm followsSection303_6 : Prop) :
    Prop := midtermVacancy → filledForUnexpiredTerm ∧ followsSection303_6

/-- Section 303.10: meetings occur in Québec at least three times a year. -/
def compliantMeetingSchedule (meetingsInQuebec : Prop) (annualMeetings : Nat) : Prop :=
  meetingsInQuebec ∧ 3 ≤ annualMeetings

/-- Section 303.11: quorum includes all member categories, not only voting seats. -/
def quorumAtPointInMeeting (members membersPresent : Nat) (chairOrViceChairPresent : Prop) :
    Prop :=
  membersPresent ≤ members ∧ members < 2 * membersPresent ∧ chairOrViceChairPresent

def quorumThroughoutMeeting (members : Nat) (attendanceAtTime : Nat → Nat)
    (chairOrViceChairAtTime timeWithinMeeting : Nat → Prop) : Prop :=
  ∀ time, timeWithinMeeting time →
    quorumAtPointInMeeting members (attendanceAtTime time) (chairOrViceChairAtTime time)

def majorityOfVotingMembersPresent (votingMembersPresent supporting : Nat) : Prop :=
  supporting ≤ votingMembersPresent ∧ votingMembersPresent < 2 * supporting

def chairMayCastTieBreakingVote (chairVoting votesTied : Prop) : Prop := chairVoting ∧ votesTied

def dissentRecordedWhenRequired (dissentOccurred dissentRecorded : Prop) : Prop :=
  dissentOccurred → dissentRecorded

/-- Section 303.12: the Council may adopt internal bylaws. -/
def councilMayMakeBylaw (internalBylaw : Prop) : Prop := internalBylaw

/-- Section 303.13: council membership is unpaid and represented organizations cover participation costs. -/
def councilMembershipRemunerated : Prop := False

def representedOrganizationMustPay (represented organizationRepresentativeParticipationCosts : Prop) :
    Prop := represented ∧ organizationRepresentativeParticipationCosts

end QuebecLaw.Police.PoliceServicesCouncil
