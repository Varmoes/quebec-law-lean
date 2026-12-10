namespace QuebecLaw.PublicEducation.Provisions251To300

/-- I-13.3 s. 143.1. Archived English-language composition, expertise, age and selection gates. -/
def englishCentreBoardCompositionCoreComplies (parentRepresentatives communityRepresentatives
    staffRepresentatives : Nat) (englishGovernanceFrameworkApplies parentAndCommunityEligibilityMet
    listedCommunityExpertiseAndAgeRepresented oneOfEachRequiredStaffType
    selectionRoutesCompliedWith : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (englishGovernanceFrameworkApplies ∧ 8 ≤ parentRepresentatives ∧
    parentRepresentatives ≤ 17 ∧ 4 ≤ communityRepresentatives ∧ communityRepresentatives ≤ 13 ∧
    staffRepresentatives = 4 ∧ parentAndCommunityEligibilityMet ∧
    listedCommunityExpertiseAndAgeRepresented ∧ oneOfEachRequiredStaffType ∧
    selectionRoutesCompliedWith)

/-- I-13.3 s. 143.2. Categories subject to s. -/
def supplementalCandidateConditionsApply (frenchCentreBoardCandidate
    englishCentreStaffSeatCandidate : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (frenchCentreBoardCandidate ∨ englishCentreStaffSeatCandidate)

/-- I-13.3 s. 143.3. Three-year term for designations governed by this section. -/
def designationTermLengthComplies (years : Nat) (memberNotGovernedByElectionsActE2_3 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (memberNotGovernedByElectionsActE2_3 ∧ years = 3)

/-- I-13.3 s. 143.3. Oath within 30 days, subject to the statutory exclusions. -/
def designationOathDutyComplies (daysAfterTakingOffice : Nat)
    (memberCoveredBySection representativeOfEnglishLanguageCentreStaff
      sworeRequiredOathBeforeDirectorGeneralOrDesignee oathEnteredInMinutes
      verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧
    ((memberCoveredBySection ∧ ¬ representativeOfEnglishLanguageCentreStaff) →
      daysAfterTakingOffice ≤ 30 ∧ sworeRequiredOathBeforeDirectorGeneralOrDesignee ∧
        oathEnteredInMinutes)

/-- I-13.3 s. 143.4. Eligibility to apply for renewal despite leaving parents’ committee. -/
def formerParentsCommitteeMemberMaySeekRenewal (coveredParentRepresentative
    noLongerOnParentsCommittee childStillAttendsFormerGoverningBoardSchool : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredParentRepresentative ∧ noLongerOnParentsCommittee ∧
    childStillAttendsFormerGoverningBoardSchool)

/-- I-13.3 s. 143.5. Shortfall alone does not bar formation. -/
def representativeShortfallDoesNotPreventFormation (groupHasFewerRepresentativesThanRequired :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (groupHasFewerRepresentativesThanRequired)

/-- I-13.3 s. 143.6. Parent selection by committee under regulation. -/
def parentRepresentationDesignationComplies (coveredParentRepresentative
    designatedByParentsCommittee compliedWithRegulationUnder455_2 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredParentRepresentative ∧ designatedByParentsCommittee ∧
    compliedWithRegulationUnder455_2)

/-- I-13.3 s. 143.7. Director general’s deadline and rule-application duties. -/
def frenchCentreParentDesignationOversightComplies (frenchCentre
    directorGeneralEnsuresTimelyDesignation ensuresActAndRegulationApplied : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (frenchCentre ∧ directorGeneralEnsuresTimelyDesignation ∧
    ensuresActAndRegulationApplied)

/-- I-13.3 s. 143.8. Five-district division and regulatory criteria. -/
def territorialDistrictDivisionComplies (districts : Nat) (directorGeneralDividesCentreTerritory
    compliedWithRegulatoryCriteriaAndTerms : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (directorGeneralDividesCentreTerritory ∧ districts = 5 ∧
    compliedWithRegulatoryCriteriaAndTerms)

/-- I-13.3 s. 143.9. Report on designated parent representatives, ministerial delivery and website
    publication. -/
def parentRepresentativeReportComplies (directorGeneralReport namesDesignatedParents sentToMinister
    publishedOnCentreWebsite : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (directorGeneralReport ∧ namesDesignatedParents ∧ sentToMinister
    ∧ publishedOnCentreWebsite)

/-- I-13.3 s. 143.10. Designation by peers under regulation. -/
def staffRepresentativeDesignationComplies (coveredSchoolServiceCentreStaff designatedByPeers
    compliedWithRegulationUnder455_2 : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredSchoolServiceCentreStaff ∧ designatedByPeers ∧
    compliedWithRegulationUnder455_2)

/-- I-13.3 s. 143.11. Director general’s duty for staff selection and substitutes. -/
def staffDesignationOversightComplies (representativesAndSubstitutesDesignatedOnTime
    directorGeneralEnsuresActAndRegulationApplied : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (representativesAndSubstitutesDesignatedOnTime ∧
    directorGeneralEnsuresActAndRegulationApplied)

/-- I-13.3 s. 143.12. Staff and substitute names, delivery and publication. -/
def staffRepresentativeReportComplies (directorGeneralReport namesDesignatedStaffAndSubstitutes
    sentToMinister publishedOnCentreWebsite : Prop) (verifiedArchivedVersionApplies : Prop) : Prop
    :=
  verifiedArchivedVersionApplies ∧ (directorGeneralReport ∧ namesDesignatedStaffAndSubstitutes ∧
    sentToMinister ∧ publishedOnCentreWebsite)

/-- I-13.3 s. 143.13. Community selection by parent and staff representatives under regulation. -/
def communityRepresentativeDesignationComplies (coveredCommunityRepresentative
    designatedByParentAndStaffMembers compliedWithRegulationUnder455_2 : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredCommunityRepresentative ∧
    designatedByParentAndStaffMembers ∧ compliedWithRegulationUnder455_2)

/-- I-13.3 s. 143.14. Director general’s deadline and rule-application duties for community
    designations. -/
def communityDesignationOversightComplies (directorGeneralEnsuresTimelyCommunityDesignation
    ensuresActAndRegulationApplied : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (directorGeneralEnsuresTimelyCommunityDesignation ∧
    ensuresActAndRegulationApplied)

/-- I-13.3 s. 143.15. Community names, ministerial delivery and website publication. -/
def communityRepresentativeReportComplies (directorGeneralReport
    namesDesignatedCommunityRepresentatives sentToMinister publishedOnCentreWebsite : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (directorGeneralReport ∧ namesDesignatedCommunityRepresentatives
    ∧ sentToMinister ∧ publishedOnCentreWebsite)

/-- I-13.3 s. 154. Authority to call the first meeting and September 1 deadline. -/
def firstBoardMeetingCallComplies (calledByChair chairAbsent calledByDirectorGeneral
    heldBySeptember1OfSchoolYear : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((calledByChair ∨ (chairAbsent ∧ calledByDirectorGeneral)) ∧
    heldBySeptember1OfSchoolYear)

/-- I-13.3 s. 155. Two-thirds of board members required for removal. -/
def boardMayRemoveChairOrViceChair (members votesForRemoval : Nat) (removingChairOrViceChair :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (removingChairOrViceChair ∧ 0 < members ∧ votesForRemoval ≤
    members ∧ 2 * members ≤ 3 * votesForRemoval)

/-- I-13.3 s. 157. Thirty-day replacement deadline and original appointment method. -/
def chairOrViceChairVacancyFilledTimely (days : Nat) (coveredOfficeVacancy
    sameAppointmentRulesFollowed : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (coveredOfficeVacancy ∧ days ≤ 30 ∧
    sameAppointmentRulesFollowed)

/-- I-13.3 s. 158. Substitution order and separate English-language amendment commencement input,
    per paired 2023, c. -/
def substituteChairAvailable (englishLanguageCentre englishLanguageAmendmentCommencementVerified
    chairAbsentOrUnable viceChairAbsentOrUnable appointeeIsViceChair
    boardDesignatedParentRepresentative allParentSeatsVacantOrTheirMembersAbsentOrUnable
    boardDesignatedOtherMember : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ ((englishLanguageCentre →
    englishLanguageAmendmentCommencementVerified) ∧ chairAbsentOrUnable ∧ ((¬
    viceChairAbsentOrUnable ∧ appointeeIsViceChair) ∨ (viceChairAbsentOrUnable ∧
    (boardDesignatedParentRepresentative ∨ (allParentSeatsVacantOrTheirMembersAbsentOrUnable ∧
    boardDesignatedOtherMember)))))

/-- I-13.3 s. 159. Presiding and maintaining order at meetings. -/
def chairMeetingDutiesComply (chairPresides chairMaintainsOrder : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (chairPresides ∧ chairMaintainsOrder)

/-- I-13.3 s. 160. Majority of members actually in office. -/
def boardHasQuorum (membersInOffice presentMembers : Nat) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (presentMembers ≤ membersInOffice ∧ membersInOffice < 2 *
    presentMembers)

/-- I-13.3 s. 161. Majority of present members’ votes cast, with chair casting vote on a tie. -/
def boardDecisionVotePasses (votesCast votesFor : Nat) (chairCastsDecidingVoteFor : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (0 < votesCast ∧ votesFor ≤ votesCast ∧ (votesCast < 2 *
    votesFor ∨ (votesCast = 2 * votesFor ∧ chairCastsDecidingVoteFor)))

/-- I-13.3 s. 162. Operating by-law, minimum annual meetings and advance agenda materials. -/
def regularBoardMeetingRulesComply (regularMeetings noticeDays : Nat) (operatingRulesSetByBylaw
    agendaAndDocumentsSentToMembers : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (operatingRulesSetByBylaw ∧ 4 ≤ regularMeetings ∧
    agendaAndDocumentsSentToMembers ∧ 7 ≤ noticeDays)

/-- I-13.3 s. 163. Special meeting request and notice procedures. -/
def specialBoardMeetingNoticeComplies (daysPrior : Nat) (requestedByChairOrTwoMembers
    secretaryGeneralNotifiedEachMember necessaryDocumentsIncluded
    timelyPublicNoticeWithMeetingDetailsAndMatters : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (requestedByChairOrTwoMembers ∧
    secretaryGeneralNotifiedEachMember ∧ necessaryDocumentsIncluded ∧ 2 ≤ daysPrior ∧
    timelyPublicNoticeWithMeetingDetailsAndMatters)

/-- I-13.3 s. 164. Agenda restriction and all-present exception. -/
def specialMeetingMayDecideMatter (matterMentionedInNotice everyBoardMemberPresent
    boardDecidedToAllowUnlistedMatter : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (matterMentionedInNotice ∨ (everyBoardMemberPresent ∧
    boardDecidedToAllowUnlistedMatter))

/-- I-13.3 s. 165. Attendance waiver with objection exception. -/
def memberWaivedSpecialMeetingNoticeByAttendance (memberPresent specificallyAttendedToObject :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (memberPresent ∧ ¬ specificallyAttendedToObject)

/-- I-13.3 s. 165. An improperly called special meeting must be closed immediately.
    A decision taken despite that defect is absolutely null. -/
def improperlyCalledSpecialMeetingDecisionAbsolutelyNull
    (specialMeeting decisionTaken callingProcedureCompliedWith
      verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ specialMeeting ∧ decisionTaken ∧ ¬ callingProcedureCompliedWith

/-- I-13.3 s. 166. No fresh adjournment notice required to absent members in covered circumstances.
    -/
def adjournmentNeedsNoNoticeToAbsentMembers (regularOrSpecialMeeting
    adjournedToLaterHourOrAnotherDay : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (regularOrSpecialMeeting ∧ adjournedToLaterHourOrAnotherDay)

/-- I-13.3 s. 167. Closed-session exception to public meetings. -/
def boardMayMeetInCamera (boardOrdersClosedSession examinesMatterLiableToPrejudicePerson : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardOrdersClosedSession ∧
    examinesMatterLiableToPrejudicePerson)

/-- I-13.3 s. 167.1. Required nonvoting participants. -/
def nonvotingParticipantRequired (directorGeneral executiveStaffRepresentativeDesignatedByPeers :
    Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (directorGeneral ∨
    executiveStaffRepresentativeDesignatedByPeers)

/-- I-13.3 s. 168. Public question period and operating rules. -/
def publicMeetingQuestionPeriodDutyComplies (publicMeeting oralQuestionPeriodProvided
    boardSetsTimingDurationAndProcedure : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (publicMeeting → oralQuestionPeriodProvided ∧
    boardSetsTimingDurationAndProcedure)

/-- I-13.3 s. 169. Remote attendance and physical-presence safeguards. -/
def remoteBoardMemberDeemedPresent (boardMemberParticipatesByDirectCommunication
    operatingRulesDoNotProvideOtherwise boardMemberOrDirectorGeneralPhysicallyPresent
    meetingPlaceEquippedForDirectCommunication : Prop) (verifiedArchivedVersionApplies : Prop) :
    Prop :=
  verifiedArchivedVersionApplies ∧ (boardMemberParticipatesByDirectCommunication ∧
    operatingRulesDoNotProvideOtherwise ∧ boardMemberOrDirectorGeneralPhysicallyPresent ∧
    meetingPlaceEquippedForDirectCommunication)

/-- I-13.3 s. 170. Registration, next-meeting approval, signatures, and exception to reading with
    advance copies. -/
def meetingMinutesProcessComplies (hoursBeforeApprovalMeeting : Nat) (enteredInMinutesRegister
    approvedAtOpeningOfFollowingMeeting readAtOpening boardExcusedReadingByResolution
    copiesGivenToEveryPresentMember signedByPresidingPerson countersignedBySecretaryGeneral : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (enteredInMinutesRegister ∧ approvedAtOpeningOfFollowingMeeting
    ∧ (readAtOpening ∨ (boardExcusedReadingByResolution ∧ copiesGivenToEveryPresentMember ∧ 6 ≤
    hoursBeforeApprovalMeeting)) ∧ signedByPresidingPerson ∧ countersignedBySecretaryGeneral)

/-- I-13.3 s. 171. Marginal entry and change date. -/
def marginalAmendmentEntryDutyComplies (boardBylawOrResolutionAmendedReplacedOrRepealed
    noteOppositeTextInProperRegister withChangeDate : Prop) (verifiedArchivedVersionApplies : Prop)
    : Prop :=
  verifiedArchivedVersionApplies ∧ (boardBylawOrResolutionAmendedReplacedOrRepealed →
    noteOppositeTextInProperRegister ∧ withChangeDate)

/-- I-13.3 s. 172. Authenticity of approved and signed minutes. -/
def boardMinutesAuthentic (approvedByBoard signedByMeetingChair signedBySecretaryGeneral : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (approvedByBoard ∧ signedByMeetingChair ∧
    signedBySecretaryGeneral)

/-- I-13.3 s. 173. Persons and listed alternative signature forms. -/
def facsimileSignatureAllowed (chairDirectorGeneralSecretaryGeneralOrDesignee
    stampOrListedFacsimile : Prop) (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (chairDirectorGeneralSecretaryGeneralOrDesignee ∧
    stampOrListedFacsimile)

/-- I-13.3 s. 174. Delegation by by-law to prescribed officers. -/
def delegationToAdministrativeOfficerAuthorized (bylawDelegation listedOfficerOrExecutiveStaff
    delegatedFunctionMayBeTransferred exercisedUnderDirectorGeneral : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (bylawDelegation ∧ listedOfficerOrExecutiveStaff ∧
    delegatedFunctionMayBeTransferred ∧ exercisedUnderDirectorGeneral)

/-- I-13.3 s. 175. No remuneration, with statutory attendance allowance and expense reimbursement.
    -/
def boardMemberCompensationComplies (boardMember remunerationPaid attendanceAllowanceConforms
    reimbursedFunctionExpensesReasonable centreBearsAllowanceAndReimbursement : Prop)
    (verifiedArchivedVersionApplies : Prop) : Prop :=
  verifiedArchivedVersionApplies ∧ (boardMember ∧ ¬ remunerationPaid ∧ attendanceAllowanceConforms
    ∧ reimbursedFunctionExpensesReasonable ∧ centreBearsAllowanceAndReimbursement)

end QuebecLaw.PublicEducation.Provisions251To300
