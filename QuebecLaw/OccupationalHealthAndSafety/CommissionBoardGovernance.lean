namespace QuebecLaw.OccupationalHealthAndSafety

def section137CommissionName : String :=
  "Commission des normes, de l’équité, de la santé et de la sécurité du travail"

def section138CommissionIsLegalPerson : Bool := true

def section139HeadOfficeComplies (locationDeterminedByGovernment noticePublishedInGazette : Bool) :
    Bool :=
  locationDeterminedByGovernment && noticePublishedInGazette

def section140BoardCompositionComplies (governmentAppointedMembers : Nat)
    (governmentAppointeesIncludeChair ceoExOfficioWithoutVote : Bool) : Bool :=
  decide (governmentAppointedMembers = 17) && governmentAppointeesIncludeChair &&
    ceoExOfficioWithoutVote

def section140ChairAppointmentComplies
    (consultedMostRepresentativeUnionAndEmployerAssociations
      governmentConsidersCandidateIndependentUnderSection4 followedAdaptedSections5Through7 :
      Bool) : Bool :=
  consultedMostRepresentativeUnionAndEmployerAssociations &&
    governmentConsidersCandidateIndependentUnderSection4 && followedAdaptedSections5Through7

def section141DesignationsComply
    (chosenFromRepresentativeUnionLists chosenFromRepresentativeEmployerLists
      representativesOfPublicAndParapublicEmployers : Nat) : Bool :=
  decide (chosenFromRepresentativeUnionLists = 8 ∧ chosenFromRepresentativeEmployerLists = 7 ∧
    representativesOfPublicAndParapublicEmployers = 1)

def section141_1CEOAppointmentComplies
    (governmentAppointed responsibleForDirectionAndManagement concurrentlyBoardChair : Bool) :
    Bool :=
  governmentAppointed && responsibleForDirectionAndManagement && !concurrentlyBoardChair

def section142ViceChairAppointmentsComply
    (governmentAppointed oneExclusivelyResponsibleForPayEquity anotherResponsibleForLabourStandards
      consultedLabourAdvisoryCommitteeForPayEquityAppointment : Bool) : Bool :=
  governmentAppointed && oneExclusivelyResponsibleForPayEquity &&
    anotherResponsibleForLabourStandards && consultedLabourAdvisoryCommitteeForPayEquityAppointment

def section142_1ExecutiveConditionsComply
    (governmentFixedRemuneration benefits otherEmploymentConditions : Bool) : Bool :=
  governmentFixedRemuneration && benefits && otherEmploymentConditions

def section143LeadershipTermComplies (termYears : Nat) : Bool :=
  decide (termYears ≤ 5)

def section143LeadershipTermRenewable : Bool := true

def section144OtherMemberTermComplies (termYears : Nat) : Bool :=
  decide (termYears ≤ 3)

/-- The renewal count includes consecutive and nonconsecutive terms. -/
def section144OtherMemberReappointmentPermitted (priorReappointments : Nat)
    (followedSections140And141 : Bool) : Bool :=
  decide (priorReappointments < 3) && followedSections140And141

def section145ObserverArrangementComplies
    (appointedByResponsibleMinister participatesInAllBoardMeetings withoutVote : Bool) : Bool :=
  appointedByResponsibleMinister && participatesInAllBoardMeetings && withoutVote

def section146ExecutiveFullTimeRequired (ceoOrViceChair : Bool) : Bool :=
  ceoOrViceChair

def section147HoldsOfficeAfterTermExpiry
    (boardMemberCEOOrViceChair appointedReplacementOrReappointed : Bool) : Bool :=
  boardMemberCEOOrViceChair && !appointedReplacementOrReappointed

def section148AppointmentRulesApplyToVacancy (boardVacancy ceoPosition : Bool) : Bool :=
  boardVacancy && !ceoPosition

def section149GovernmentFixesBoardCompensation (boardMember ceoPosition : Bool) : Bool :=
  boardMember && !ceoPosition

def section150MeetingPlacePermitted (inQuebec : Bool) : Bool :=
  inQuebec

structure CommissionQuorumAttendance where
  membersPresent : Nat
  chairOrSection155SubstitutePresent : Bool
  section141UnionMembersPresent : Nat
  section141EmployerMembersPresent : Nat

def section151HasQuorum (attendance : CommissionQuorumAttendance) : Bool :=
  attendance.chairOrSection155SubstitutePresent &&
    decide (10 ≤ attendance.membersPresent ∧ 4 ≤ attendance.section141UnionMembersPresent ∧
      4 ≤ attendance.section141EmployerMembersPresent ∧
      1 + attendance.section141UnionMembersPresent + attendance.section141EmployerMembersPresent ≤
        attendance.membersPresent)

def section151ChairCastingVoteAvailable (chair tiedVote : Bool) : Bool :=
  chair && tiedVote

def section152ExecutiveForfeitureApplies
    (chairCEOOrViceChair directOrIndirectConflictingInterest
      inheritedOrReceivedAsGift promptlyRenouncedOrDisposed : Bool) : Bool :=
  chairCEOOrViceChair && directOrIndirectConflictingInterest &&
    !(inheritedOrReceivedAsGift && promptlyRenouncedOrDisposed)

def section152DisclosureRequired (otherBoardMember directPersonalInterestConflicts : Bool) : Bool :=
  otherBoardMember && directPersonalInterestConflicts

def section152ConflictFromSection136_3FunctionsAlone : Bool := false

def section153AbstentionRequired
    (boardDecisionMayGrantContractOrBenefitToMemberOrInterestedUndertaking : Bool) : Bool :=
  boardDecisionMayGrantContractOrBenefitToMemberOrInterestedUndertaking

def section153_1ConcurrentMembershipProhibited
    (managesEmployerOrUnionAssociation onCommissionBoard onConstructionCommissionBoard : Bool) :
    Bool :=
  managesEmployerOrUnionAssociation && onCommissionBoard && onConstructionCommissionBoard

end QuebecLaw.OccupationalHealthAndSafety
