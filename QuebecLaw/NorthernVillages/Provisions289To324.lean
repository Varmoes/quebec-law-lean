namespace QuebecLaw.NorthernVillages.Provisions289To324

/-- V-6.1, s. 250: Protects votes and acts against invalidation on the sole ground of illegal office as against persons acting in good faith. -/
def GoodFaithRegionalActsProtected (goodFaith soleGroundIllegalOffice : Prop) : Prop :=
  goodFaith ∧ soleGroundIllegalOffice

/-- V-6.1, s. 251: Council designation from its members or the ex officio Kawawachikamach mayor. -/
def RegionalRepresentativeDesignated (isKawawachikamach isMayor designatedByMunicipalCouncil isMunicipalCouncillor : Prop) : Prop :=
  (isKawawachikamach ∧ isMayor) ∨ (¬ isKawawachikamach ∧ designatedByMunicipalCouncil ∧ isMunicipalCouncillor)

/-- V-6.1, s. 252: Term ends on the applicable succession event or expiry of the municipal council term. -/
def RegionalTermEnded (municipalCouncilTermExpired isKawawachikamach successorDesignated successorMayorTookOffice : Prop) : Prop :=
  municipalCouncilTermExpired ∨ (isKawawachikamach ∧ successorMayorTookOffice) ∨ (¬ isKawawachikamach ∧ successorDesignated)

/-- V-6.1, s. 253: Thirty-day municipal filling period and ministerial fallback if unfilled. -/
def MinisterialRegionalVacancyDesignationAvailable (vacancy councilFailedToFill : Prop) (elapsedDays : Nat) : Prop :=
  vacancy ∧ councilFailedToFill ∧ 30 ≤ elapsedDays

/-- V-6.1, s. 254: Delivery of signed written resignation ends the regional term. -/
def RegionalCouncillorResignationEffective (writtenSignedResignation deliveredToSecretary : Prop) : Prop :=
  writtenSignedResignation ∧ deliveredToSecretary

/-- V-6.1, s. 255: Retention of seat and voting entitlement upon ordinary appointment. -/
def RegionalExecutiveMemberRetainsOrdinarySeat (regionalCouncillor appointedToExecutiveCommittee : Prop) : Prop :=
  regionalCouncillor ∧ appointedToExecutiveCommittee

/-- V-6.1, s. 256: Written initial address notification in first fifteen days. -/
def RegionalAddressNoticeTimely (secretaryInformedInWriting : Prop) (dayOfTerm : Nat) : Prop :=
  secretaryInformedInWriting ∧ 1 ≤ dayOfTerm ∧ dayOfTerm ≤ 15

/-- V-6.1, s. 257: Selection by council resolution from regional councillors for speaker and deputy. -/
def RegionalSpeakerAppointmentValidInForm (regionalCouncillor resolutionOfCouncil : Prop) : Prop :=
  regionalCouncillor ∧ resolutionOfCouncil

/-- V-6.1, s. 258: Effective on secretary's receipt of signed written notice. -/
def RegionalSpeakerResignationEffective (signedWrittenNotice secretaryReceived : Prop) : Prop :=
  signedWrittenNotice ∧ secretaryReceived

/-- V-6.1, s. 260: Deduction for absence, subject to actual impossibility. -/
def RegionalAbsenceDeductionRequired (councilSitting memberAbsent actuallyImpossibleToAttend : Prop) : Prop :=
  councilSitting ∧ memberAbsent ∧ ¬ actuallyImpossibleToAttend

/-- V-6.1, s. 262: Regional office default and resolution selecting a venue within territory. -/
def RegionalMeetingVenuePermitted (atRegionalOffice alternateVenueWithinTerritory adoptedByResolution : Prop) : Prop :=
  atRegionalOffice ∨ (alternateVenueWithinTerritory ∧ adoptedByResolution)

/-- V-6.1, s. 263: Deputy assumes speaker powers when absent, unwilling or unable. -/
def RegionalDeputyExercisesPresidingPowers (speakerAbsent speakerRefuses speakerUnable : Prop) : Prop :=
  speakerAbsent ∨ speakerRefuses ∨ speakerUnable

/-- V-6.1, s. 263.1: Conditions for council to prohibit personal recording, including free video from the next working day for at least five years. -/
def RegionalRecordingProhibitionAvailable (everyMeetingVideo free authorizedWebsite availableNextWorkingDay : Prop) (yearsAvailable : Nat) : Prop :=
  everyMeetingVideo ∧ free ∧ authorizedWebsite ∧ availableNextWorkingDay ∧ 5 ≤ yearsAvailable

/-- V-6.1, s. 264: Majority quorum threshold including deemed presence where applicable. -/
def RegionalCouncilQuorum (councillors physicallyOrDeemedPresent : Nat) : Prop :=
  councillors < 2 * physicallyOrDeemedPresent

/-- V-6.1, s. 265: Regular-meeting remote participation conditions. Paragraph (d) is repealed. -/
def RegionalRegularRemoteParticipationPermitted (circumstancesJustify presentMajorityConsent physicalQuorum secretaryPresent presiderPresent everyoneCanHear : Prop) : Prop :=
  circumstancesJustify ∧ presentMajorityConsent ∧ physicalQuorum ∧ secretaryPresent ∧ presiderPresent ∧ everyoneCanHear

/-- V-6.1, s. 265.1: Special-meeting remote participation and minimum co-location conditions. -/
def RegionalSpecialRemoteParticipationPermitted (circumstancesJustify executiveChairOrDeputyColocated secretaryColocated presidingConditionMet everyoneCanHear secretaryAttemptedContactBeforeStart : Prop) (colocatedCouncilMembers : Nat) : Prop :=
  circumstancesJustify ∧ 3 ≤ colocatedCouncilMembers ∧ executiveChairOrDeputyColocated ∧ secretaryColocated ∧ presidingConditionMet ∧ everyoneCanHear ∧ secretaryAttemptedContactBeforeStart

/-- V-6.1, s. 266: Regular meeting at least once every three months. -/
def RegionalRegularMeetingIntervalSatisfied (monthsSincePriorRegularMeeting : Nat) : Prop :=
  monthsSincePriorRegularMeeting ≤ 3

/-- V-6.1, s. 267: Secretary prepares agenda under committee or chair direction. -/
def RegionalRegularAgendaPreparedInForm (preparedBySecretary directedByExecutive directedByExecutiveChair : Prop) : Prop :=
  preparedBySecretary ∧ (directedByExecutive ∨ directedByExecutiveChair)

/-- V-6.1, s. 268: Three routes to convening a special meeting. -/
def RegionalSpecialMeetingRequestSufficient (executiveChairRequests executiveCommitteeRequests writtenMemberRequest : Prop) (requestingMembers : Nat) : Prop :=
  executiveChairRequests ∨ executiveCommitteeRequests ∨ (writtenMemberRequest ∧ 4 ≤ requestingMembers)

/-- V-6.1, s. 269: Secretary's fifteen-day convocation and regular agenda deadline. -/
def RegionalMeetingMaterialsGivenTimely (secretaryNotifiedEachMember isRegularMeeting regularAgendaGiven : Prop) (daysBeforeMeeting : Nat) : Prop :=
  secretaryNotifiedEachMember ∧ (isRegularMeeting → regularAgendaGiven) ∧ 15 ≤ daysBeforeMeeting

/-- V-6.1, s. 270: Regular and special meetings must adjourn if business cannot be disposed of on first day. -/
def RegionalMeetingMustAdjourn (canDisposeOfAllBusinessOnFirstDay : Prop) : Prop :=
  ¬ canDisposeOfAllBusinessOnFirstDay

/-- V-6.1, s. 271: One ordinary vote and one additional vote above 500 inhabitants. -/
def RegionalMunicipalRepresentativeVotes (municipalityPopulation : Nat) : Nat :=
  if 500 < municipalityPopulation then 2 else 1

/-- V-6.1, s. 272: Duty to vote for councillors present unless prevented by personal interest. -/
def RegionalCouncillorMustVote (present personalInterestPreventsVote : Prop) : Prop :=
  present ∧ ¬ personalInterestPreventsVote

/-- V-6.1, s. 273: Direct pecuniary interest bar and public tariff service exception. -/
def RegionalDirectPecuniaryInterestBarsVote (directInterestThroughSelfOrPartner tariffPublicServiceOnly : Prop) : Prop :=
  directInterestThroughSelfOrPartner ∧ ¬ tariffPublicServiceOnly

/-- V-6.1, s. 274: Ministerial referral if a majority of councillors has a personal interest. -/
def RegionalQuestionMustBeReferredToMinister (totalMembers interestedMembers : Nat) : Prop :=
  totalMembers < 2 * interestedMembers

/-- V-6.1, s. 275: Entry of minutes, both signatures and public inspection. -/
def RegionalMinutesRequirementsSatisfied (enteredBySecretary signedByPresider signedBySecretary openToInspection : Prop) : Prop :=
  enteredBySecretary ∧ signedByPresider ∧ signedBySecretary ∧ openToInspection

/-- V-6.1, s. 275.1: Council meeting must include an oral question period for those present. -/
def RegionalPublicQuestionPeriodProvided (periodProvided personsPresentMayAskOralQuestions : Prop) : Prop :=
  periodProvided ∧ personsPresentMayAskOralQuestions

/-- V-6.1, s. 276: Five executive members appointed by council resolution and chair/deputy designation. -/
def RegionalExecutiveCompositionSatisfied (appointedByCouncilResolution fromRegionalCouncillors chairAndViceChairDesignated : Prop) (members : Nat) : Prop :=
  members = 5 ∧ appointedByCouncilResolution ∧ fromRegionalCouncillors ∧ chairAndViceChairDesignated

/-- V-6.1, s. 277: Incompatibility of speaker and deputy offices with executive chair and vice-chair offices. -/
def RegionalPresidingOfficesIncompatible (councilSpeakerOrDeputy executiveChairOrViceChair : Prop) : Prop :=
  councilSpeakerOrDeputy ∧ executiveChairOrViceChair

/-- V-6.1, s. 278: Executive member resignation effective upon receipt of signed notice. -/
def RegionalExecutiveResignationEffective (signedWrittenNotice secretaryReceived : Prop) : Prop :=
  signedWrittenNotice ∧ secretaryReceived

/-- V-6.1, s. 279: Council resolution to fill executive vacancy within thirty days. -/
def RegionalExecutiveVacancyFilledTimely (councilFilledByResolution : Prop) (elapsedDays : Nat) : Prop :=
  councilFilledByResolution ∧ elapsedDays ≤ 30

/-- V-6.1, s. 280: Full-time duty, prohibition on other paid work and municipal-office exception to other public office bar. -/
def RegionalExecutiveOutsideRolesCompliant (devotesAllTime otherPaidEmploymentOrOccupation otherPublicOffice permittedMunicipalOffice : Prop) : Prop :=
  devotesAllTime ∧ ¬ otherPaidEmploymentOrOccupation ∧ (otherPublicOffice → permittedMunicipalOffice)

/-- V-6.1, s. 280.1: Loss of ordinary regional councillor office when designated to lead the executive, excluding Kawawachikamach mayor. -/
def RegionalExecutiveDesignationEndsRegionalCouncillorOffice (designatedChairOrViceChair isKawawachikamachMayor : Prop) : Prop :=
  designatedChairOrViceChair ∧ ¬ isKawawachikamachMayor

end QuebecLaw.NorthernVillages.Provisions289To324
