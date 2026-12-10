namespace QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions101To150

/-- Verify the applicable historical version and any transition before applying the archived text. -/
structure Applicability where
  verifiedHistoricalApplicability : Prop

/-- E-8.1, s. 101. Parents' committee advises on aims and promotes parent participation in the educational plan. -/
def parentsCommitteeEducationalRole (law : Applicability)
    (advisesCouncilOnObjectives : Prop)
    (promotesParentParticipationInEducationalPlan : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (advisesCouncilOnObjectives ∧ promotesParentParticipationInEducationalPlan)

/-- E-8.1, s. 102. Education committee required in each school, composed of assigned teachers and professionals. -/
def educationCommitteeEstablishment (law : Applicability)
    (establishedAtSchool : Prop)
    (composedOfAssignedTeachersAndProfessionals : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (establishedAtSchool ∧ composedOfAssignedTeachersAndProfessionals)

/-- E-8.1, s. 103. Committee planning and participation duties. -/
def educationCommitteePlanningRole (law : Applicability)
    (advisesCouncilOnObjectives : Prop)
    (promotesTeacherAndProfessionalParticipation : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (advisesCouncilOnObjectives ∧ promotesTeacherAndProfessionalParticipation)

/-- E-8.1, s. 104. Principal performs §104 duties when committee defaults. -/
def principalSubstitutesForEducationCommittee (law : Applicability)
    (committeeFailedToPerformDuty : Prop)
    (dutyUnderSection104 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (committeeFailedToPerformDuty ∧ dutyUnderSection104)

/-- E-8.1, s. 105. Standard secondary-school pupil committee formation and 15-member cap. -/
def pupilCommitteeFormation (law : Applicability)
    (secondarySchool : Prop)
    (principalOversawBeforeSeptember30 : Prop)
    (principalChairedElection : Prop)
    (members : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (secondarySchool ∧ principalOversawBeforeSeptember30 ∧ principalChairedElection ∧ members ≤ 15)

/-- E-8.1, s. 106. Pupil participation in planning and activities. -/
def pupilCommitteeParticipation (law : Applicability)
    (promotesPupilParticipationInEducationalPlan : Prop)
    (promotesPupilParticipationInSchoolActivities : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (promotesPupilParticipationInEducationalPlan ∧ promotesPupilParticipationInSchoolActivities)

/-- E-8.1, s. 107. Meeting entitlement and governed access to services and equipment. -/
def committeePremisesAndResources (law : Applicability)
    (committeeOfSchool : Prop)
    (onSchoolPremisesMeetingOrQualifiedEquipmentAndServices : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (committeeOfSchool ∧ onSchoolPremisesMeetingOrQualifiedEquipmentAndServices)

/-- E-8.1, s. 108. All committees adopt internal management rules. -/
def committeeManagementRules (law : Applicability)
    (committeeAdoptsInternalManagementRules : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (committeeAdoptsInternalManagementRules)

/-- E-8.1, s. 109. Participation by principal or assistant unless rules provide otherwise, with voting barred. -/
def principalCommitteeParticipation (law : Applicability)
    (principalOrAssistantParticipated : Prop)
    (committeeRulesProvideOtherwise : Prop)
    (principalOrAssistantVoted : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ ((committeeRulesProvideOtherwise ∨ principalOrAssistantParticipated) ∧ ¬ principalOrAssistantVoted)

/-- E-8.1, s. 110. Language-specific school-board territories and establishment in each assigned territory. -/
def schoolBoardTerritorialStructure (law : Applicability)
    (dividedIntoFrenchAndEnglishBoardTerritories : Prop)
    (boardEstablishedForEachDeterminedTerritory : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (dividedIntoFrenchAndEnglishBoardTerritories ∧ boardEstablishedForEachDeterminedTerritory)

/-- E-8.1, s. 111. Deed of establishment determines board jurisdiction over a covered school. -/
def schoolBoardJurisdictionByDeed (law : Applicability)
    (elementaryOrSecondary : Prop)
    (boardIssuedDeedOfEstablishment : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (elementaryOrSecondary ∧ boardIssuedDeedOfEstablishment)

/-- E-8.1, s. 112. Public legal personality and necessary statutory powers. -/
def schoolBoardStatutoryCapacity (law : Applicability)
    (publicLegalPerson : Prop)
    (powerNeededForStatutoryFunctions : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (publicLegalPerson ∧ powerNeededForStatutoryFunctions)

/-- E-8.1, s. 113. Territorial changes by requested order with effective date and publication within 45 days. -/
def territorialOrderComplies (law : Applicability)
    (requestedByConcernedBoardsAndMatchesRequest : Prop)
    (orderSetsEffectiveDate : Prop)
    (gazettePublication : Prop)
    (daysAfterPassage : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (requestedByConcernedBoardsAndMatchesRequest ∧ orderSetsEffectiveDate ∧ gazettePublication ∧ daysAfterPassage ≤ 45)

/-- E-8.1, s. 114. Succession for amalgamation or total annexation. -/
def fullTransferSuccession (law : Applicability)
    (amalgamationOrTotalAnnexation : Prop)
    (rightsAndObligationsPassToResultingOrAnnexingBoard : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (amalgamationOrTotalAnnexation ∧ rightsAndObligationsPassToResultingOrAnnexingBoard)

/-- E-8.1, s. 115. Three membership classes for council of commissioners. -/
def commissionersCouncilComposition (law : Applicability)
    (universallyElectedCommissioners : Prop)
    (parentMembersElectedBySchoolCouncilMembers : Prop)
    (oneParentMemberFromSpecifiedAdvisoryCommittee : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (universallyElectedCommissioners ∧ parentMembersElectedBySchoolCouncilMembers ∧ oneParentMemberFromSpecifiedAdvisoryCommittee)

/-- E-8.1, s. 116. Director general joins commission without voting right. -/
def directorGeneralNonvoting (law : Applicability)
    (directorGeneralIsMember : Prop)
    (directorGeneralMayVote : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (directorGeneralIsMember ∧ ¬ directorGeneralMayVote)

/-- E-8.1, s. 117. Ordinary ward deviation within ±15 percent using integer cross multiplication. -/
def ordinaryWardDeviation (law : Applicability)
    (wardElectors boardElectors wardCount : Nat)
    (authorizedSection118Exception : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (¬ authorizedSection118Exception ∧ 0 < wardCount ∧ 85 * boardElectors ≤ 100 * wardElectors * wardCount ∧ 100 * wardElectors * wardCount ≤ 115 * boardElectors)

/-- E-8.1, s. 118. Five enrollment tiers fixing baseline ward counts. -/
def ordinaryWardCount (law : Applicability)
    (pupils wards : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (wards = (if pupils < 3000 then 8 else if pupils < 6000 then 10 else if pupils < 15000 then 12 else if pupils < 25000 then 14 else 16))

/-- E-8.1, s. 119. One commissioner for each ward. -/
def wardCommissionerRepresentation (law : Applicability)
    (wardCommissioners : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (wardCommissioners = 1)

/-- E-8.1, s. 120. Parent seat distribution by ward count and elementary or secondary school. -/
def parentSeatAllocation (law : Applicability)
    (wards elementary secondary : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ ((wards, elementary, secondary) ∈ [(8, 2, 1), (10, 2, 2), (12, 3, 2), (14, 3, 3), (16, 4, 3), (18, 4, 4), (20, 5, 4), (22, 5, 5)])

/-- E-8.1, s. 121. Deadline, presiding role and separate advisory representative selection. -/
def parentRepresentativeElections (law : Applicability)
    (heldBeforeThirdOctoberSunday : Prop)
    (directorGeneralPresidesUnderByLaw : Prop)
    (advisoryCommitteeSelectsRepresentative : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (heldBeforeThirdOctoberSunday ∧ directorGeneralPresidesUnderByLaw ∧ advisoryCommitteeSelectsRepresentative)

/-- E-8.1, s. 122. §131 disqualification extends to both representative offices. -/
def representativeDisqualification (law : Applicability)
    (disqualifiedUnder131 : Prop)
    (relevantCouncilOrAdvisoryRepresentative : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (disqualifiedUnder131 ∧ relevantCouncilOrAdvisoryRepresentative)

/-- E-8.1, s. 123. Two-year term and holdover until replacement or reappointment. -/
def representativeContinuity (law : Applicability)
    (yearsOfOrdinaryTerm : Nat)
    (continuedUntilReappointedOrReplaced : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (yearsOfOrdinaryTerm = 2 ∧ continuedUntilReappointedOrReplaced)

/-- E-8.1, s. 124. Fills §213 vacancy using original appointment method for remaining term. -/
def representativeVacancyReplacement (law : Applicability)
    (qualifyingSection213Vacancy : Prop)
    (originalModeOfAppointmentUsed : Prop)
    (onlyUnexpiredTerm : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifyingSection213Vacancy ∧ originalModeOfAppointmentUsed ∧ onlyUnexpiredTerm)

/-- E-8.1, s. 125. Director general normally presides; chair selects replacement if unavailable. -/
def returningOfficerAppointment (law : Applicability)
    (directorGeneralUnavailable : Bool)
    (officerIsDirectorGeneral : Prop)
    (chairDesignatedReplacement : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (if directorGeneralUnavailable then chairDesignatedReplacement else officerIsDirectorGeneral)

/-- E-8.1, s. 126. Time window for returning officer's justice-of-peace powers. -/
def returningOfficerJusticePowers (law : Applicability)
    (fromLastNominationDayThroughDayAfterPoll : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (fromLastNominationDayThroughDayAfterPoll)

/-- E-8.1, s. 127. Written delegation of subdivision duties to designated election officers. -/
def returningOfficerDelegation (law : Applicability)
    (electionOfficerDesignated : Prop)
    (dutiesWithinSubdivision : Prop)
    (writtenDelegation : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electionOfficerDesignated ∧ dutiesWithinSubdivision ∧ writtenDelegation)

/-- E-8.1, s. 128. Election officers must swear or solemnly affirm faithful service. -/
def electionOfficerOath (law : Applicability)
    (returningOfficerOrAppointedAssistant : Prop)
    (requiredOathOrSolemnAffirmationMade : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (returningOfficerOrAppointedAssistant ∧ requiredOathOrSolemnAffirmationMade)

/-- E-8.1, s. 129. Board may set officer fees and costs by by-law. -/
def officerFeeByLaw (law : Applicability)
    (schoolBoardByLaw : Prop)
    (feesAndExpensesForCoveredOfficers : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (schoolBoardByLaw ∧ feesAndExpensesForCoveredOfficers)

/-- E-8.1, s. 130. Citizenship, majority, six-month domicile, electoral list and disqualification conditions. -/
def commissionerEligibilityOnPollDay (law : Applicability)
    (adultCanadianCitizen : Prop)
    (monthsDomiciledInTerritory : Nat)
    (electoralListEntry : Prop)
    (noLegalDisqualification : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (adultCanadianCitizen ∧ 6 ≤ monthsDomiciledInTerritory ∧ electoralListEntry ∧ noLegalDisqualification)

/-- E-8.1, s. 131. Five statutory classes of disqualification. -/
def commissionerLegalDisqualification (law : Applicability)
    (nationalAssemblyMember federalParliamentMember courtJustice boardStaffOrContract servingImprisonmentSentence : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (nationalAssemblyMember ∨ federalParliamentMember ∨ courtJustice ∨ boardStaffOrContract ∨ servingImprisonmentSentence)

/-- E-8.1, s. 132. Twelve-month Québec domicile or entered taxable owner, with adult citizenship and no Election Act bar. -/
def voterEligibilityOnPollDay (law : Applicability)
    (adultCanadianCitizen : Prop)
    (monthsDomiciledInQuebec : Nat)
    (taxableOwnerEnteredOnAssessmentRoll : Prop)
    (noElectionActDisqualification : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (adultCanadianCitizen ∧ (12 ≤ monthsDomiciledInQuebec ∨ taxableOwnerEnteredOnAssessmentRoll) ∧ noElectionActDisqualification)

/-- E-8.1, s. 133. No voting in more than one ward of listed board. -/
def singleWardVote (law : Applicability)
    (wardsVoted : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (wardsVoted ≤ 1)

/-- E-8.1, s. 134. Electoral listing required to vote. -/
def electoralListVotingGate (law : Applicability)
    (enteredOnList : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (enteredOnList)

/-- E-8.1, s. 135. Domiciled elector votes in ward determined at coming into force of list. -/
def domiciledElectorWard (law : Applicability)
    (domiciledInBoardTerritory : Prop)
    (wardAtDomicileWhenListComesIntoForce : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (domiciledInBoardTerritory ∧ wardAtDomicileWhenListComesIntoForce)

/-- E-8.1, s. 136. Owner votes where qualifying immovable lies, using highest standardized assessment when property is in multiple wards. -/
def nondomiciledOwnerWard (law : Applicability)
    (notDomiciledInBoardTerritory : Prop)
    (ownsTaxableImmovable : Prop)
    (wardOfOnlyOrHighestStandardizedAssessmentImmovable : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (notDomiciledInBoardTerritory ∧ ownsTaxableImmovable ∧ wardOfOnlyOrHighestStandardizedAssessmentImmovable)

/-- E-8.1, s. 137. Enumeration and assessment-roll sources for electoral list. -/
def electoralListPreparation (law : Applicability)
    (jointEnumerationOfDomiciledElectorsInCommonTerritory : Prop)
    (assessmentRollUsedForNonDomiciledOwners : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (jointEnumerationOfDomiciledElectorsInCommonTerritory ∧ assessmentRollUsedForNonDomiciledOwners)

/-- E-8.1, s. 138. Deposit and public notice no later than six weeks before poll. -/
def electoralListDeposit (law : Applicability)
    (depositedAtCorporateSeat : Prop)
    (publicNoticeIdentifiesInspectionPlace : Prop)
    (weeksBeforePollingDay : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (depositedAtCorporateSeat ∧ publicNoticeIdentifiesInspectionPlace ∧ 6 ≤ weeksBeforePollingDay)

/-- E-8.1, s. 139. Five-day written application to correct list entry. -/
def listCorrectionApplication (law : Applicability)
    (writtenApplicationToReturningOfficer : Prop)
    (qualifyingBeliefOfOmissionEntryOrError : Prop)
    (daysAfterDepositNotice : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (writtenApplicationToReturningOfficer ∧ qualifyingBeliefOfOmissionEntryOrError ∧ daysAfterDepositNotice ≤ 5)

/-- E-8.1, s. 140. Hearing within next ten days after applications and notice to all affected persons. -/
def correctionHearingNotice (law : Applicability)
    (setAfterFiveDayApplicationPeriod : Prop)
    (hearingDaysAfterApplicationPeriod : Nat)
    (writtenNoticeToApplicantsAndAffectedPersons : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (setAfterFiveDayApplicationPeriod ∧ 0 < hearingDaysAfterApplicationPeriod ∧ hearingDaysAfterApplicationPeriod ≤ 10 ∧ writtenNoticeToApplicantsAndAffectedPersons)

/-- E-8.1, s. 141. Council hearing opportunity on appointed date. -/
def electoralApplicationHearing (law : Applicability)
    (applicationsExaminedAtAppointedTime : Prop)
    (affectedPartiesGivenHearingOpportunity : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (applicationsExaminedAtAppointedTime ∧ affectedPartiesGivenHearingOpportunity)

/-- E-8.1, s. 142. Council confirms or corrects and officer initials alterations. -/
def electoralListChanges (law : Applicability)
    (councilConfirmedOrCorrectedList : Prop)
    (returningOfficerInitialedAllChanges : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (councilConfirmedOrCorrectedList ∧ returningOfficerInitialedAllChanges)

/-- E-8.1, s. 143. Electoral list takes effect 21 days before poll. -/
def electoralListEffectiveDate (law : Applicability)
    (daysBeforePoll : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (daysBeforePoll = 21)

/-- E-8.1, s. 144. Mandatory free candidate copy or cost-paid copy for another requester. -/
def electoralListCopyDuty (law : Applicability)
    (qualifyingWardCandidate : Prop)
    (otherRequesterPaidCopyingCost : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifyingWardCandidate ∨ otherRequesterPaidCopyingCost)

/-- E-8.1, s. 145. Actual injustice required for clerical error to affect validity. -/
def clericalErrorAffectsValidity (law : Applicability)
    (clericalErrorInSpecifiedListStage : Prop)
    (actualInjusticeResults : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (clericalErrorInSpecifiedListStage ∧ actualInjusticeResults)

/-- E-8.1, s. 146. Sections 137–145 prevail despite A-2.1. -/
def electoralListAccessActOverride (law : Applicability)
    (sectionNumber : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (137 ≤ sectionNumber ∧ sectionNumber ≤ 145)

/-- E-8.1, s. 147. Regular election every three years on third Sunday in October. -/
def regularCommissionerElectionDate (law : Applicability)
    (triennialElectionYear : Prop)
    (thirdSundayInOctober : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (triennialElectionYear ∧ thirdSundayInOctober)

/-- E-8.1, s. 148. Election notice including poll and nomination dates no later than 29 days before poll. -/
def electionNoticeRequirements (law : Applicability)
    (daysBeforePoll : Nat)
    (pollDateAndNominationDeadlinePublished : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (29 ≤ daysBeforePoll ∧ pollDateAndNominationDeadlinePublished)

/-- E-8.1, s. 149. Conditional appointment after missed election. -/
def missedElectionAppointment (law : Applicability)
    (electionNotHeldOnPrescribedDay : Prop)
    (ministerRecommended : Prop)
    (requiredQualifiedCommissioners : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electionNotHeldOnPrescribedDay ∧ ministerRecommended ∧ requiredQualifiedCommissioners)

/-- E-8.1, s. 150. Nomination paper filing deadline and support of ten ward electors. -/
def candidateNominationFiling (law : Applicability)
    (filedWithReturningOfficerBy5pmFourteenthDayBeforePoll : Prop)
    (supportingWardElectors : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (filedWithReturningOfficerBy5pmFourteenthDayBeforePoll ∧ 10 ≤ supportingWardElectors)

end QuebecLaw.HistoricalPublicElementarySecondaryEducation.Provisions101To150
