namespace QuebecLaw.Referendum.Provisions001To027

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Regulated expense period from referendum writ through polling day. -/
def regulatedExpensePeriod (c : Context) (writDay pollingDay expenseDay : Nat) : Prop :=
  c.sectionApplies "1" ∧
    (writDay ≤ expenseDay ∧ expenseDay ≤ pollingDay)

/-- Section 2. Three Court of Québec judges designated by chief judge and one chair. -/
def referendumCouncilComposition (c : Context) (members : Nat) (allCourtOfQuebecJudges chairAmongMembers designatedByChiefJudge : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (members = 3 ∧ allCourtOfQuebecJudges ∧ chairAmongMembers ∧ designatedByChiefJudge)

/-- Section 3. Exception to finality for Court of Appeal review on question of law under sections 41 or 42. -/
def referendumAppealException (c : Context) (decisionUnder41Or42 questionOfLaw : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (decisionUnder41Or42 ∧ questionOfLaw)

/-- Section 4. Qualified prior application and deeming rule if Council gives no timely decision. -/
def sameSubjectApplicationAndDeeming (c : Context) (assemblyPresidentOrMember appliesBeforeAdoption renderedDecisionWithinTenDays : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (assemblyPresidentOrMember ∧ appliesBeforeAdoption ∧ ¬ renderedDecisionWithinTenDays)

/-- Section 5. Council opinion on government question and publication at tabling. -/
def referendumCouncilOpinionAndPublication (c : Context) (governmentRequestsLawOrTechnicalOpinion questionOrBillTabled opinionGiven requestAndOpinionPublic : Prop) : Prop :=
  c.sectionApplies "5" ∧
    ((governmentRequestsLawOrTechnicalOpinion → opinionGiven) ∧ (governmentRequestsLawOrTechnicalOpinion ∧ questionOrBillTabled → requestAndOpinionPublic))

/-- Section 6. Council chair may obtain necessary temporary help. -/
def referendumCouncilTemporaryAssistance (c : Context) (chairConsidersNecessary temporaryServices : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (chairConsidersNecessary ∧ temporaryServices)

/-- Section 7. Government may order consultation on approved question or adopted bill. -/
def referendumSubjectAuthorization (c : Context) (questionApprovedUnder8And9 billAdoptedUnder10 : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (questionApprovedUnder8And9 ∨ billAdoptedUnder10)

/-- Section 8. Assembly can adopt text on Prime Minister’s motion. -/
def assemblyAdoptsReferendumQuestion (c : Context) (primeMinisterMotion adoptedTextOfQuestion : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (primeMinisterMotion ∧ adoptedTextOfQuestion)

/-- Section 9. After 35 hours, President consults house leaders and puts motions to vote. -/
def referendumQuestionVoteAfterDebate (c : Context) (debateHours : Nat) (leadersConsulted substantiveAndAmendmentMotionsPutToVote : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (35 ≤ debateHours → leadersConsulted ∧ substantiveAndAmendmentMotionsPutToVote)

/-- Section 10. Tabling prerequisites for referendum bill and referendum before presentation for assent. -/
def billReferendumPrerequisites (c : Context) (authorizingProvisionAtTabling questionTextAtTabling billAlreadySubmittedToElectors : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (authorizingProvisionAtTabling ∧ questionTextAtTabling ∧ billAlreadySubmittedToElectors)

/-- Section 11. Assent after session prorogation and before dissolution of adopting Legislature. -/
def referendumBillAssentAfterProrogation (c : Context) (submittedToReferendum adoptingSessionProrogued legislatureNotDissolved : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (submittedToReferendum ∧ adoptingSessionProrogued ∧ legislatureNotDissolved)

/-- Section 12. No repeat referendum on identical or substantially similar subject within same Legislature. -/
def repeatReferendumProhibition (c : Context) (sameLegislature subjectIdentical councilFoundSubstantiallySimilar : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (sameLegislature ∧ (subjectIdentical ∨ councilFoundSubstantiallySimilar))

/-- Section 13. Government writ, date and transmission to returning officers. -/
def referendumWrit (c : Context) (governmentWritToChiefElectoralOfficer dateFixed copyToEachReturningOfficer returningOfficersComply : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (governmentWritToChiefElectoralOfficer ∧ dateFixed ∧ copyToEachReturningOfficer ∧ returningOfficersComply)

/-- Section 14. No referendum writ before eighteenth day after Assembly informed. -/
def referendumWritMinimumDelay (c : Context) (daysAfterAssemblyInformed : Nat) : Prop :=
  c.sectionApplies "14" ∧
    (18 ≤ daysAfterAssemblyInformed)

/-- Section 15. Existing referendum writ ceases and new writ barred until general election. -/
def generalElectionSuspendsWrit (c : Context) (generalElectionWritIssued generalElectionHeld existingReferendumWritRemainsEffective newReferendumWritIssued : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (generalElectionWritIssued → ¬ existingReferendumWritRemainsEffective ∧ (¬ generalElectionHeld → ¬ newReferendumWritIssued))

/-- Section 20. Bilingual printed question plus exclusively reserved choice mark space. -/
def bilingualReferendumBallot (c : Context) (printed questionInFrenchAndEnglish exclusiveMarkSpace : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (printed ∧ questionInFrenchAndEnglish ∧ exclusiveMarkSpace)

/-- Section 21. Returning officer selects and translates majority Indigenous language and uses trilingual ballot where printable. -/
def indigenousLanguageReferendumBallot (c : Context) (coveredPollingLocation canPrintInMajorityIndigenousLanguage returningOfficerDeterminedLanguageAndTranslation frenchEnglishAndMajorityLanguage : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (coveredPollingLocation → returningOfficerDeterminedLanguageAndTranslation ∧ (canPrintInMajorityIndigenousLanguage → frenchEnglishAndMajorityLanguage))

/-- Section 22. Written notice to chief electoral officer and notice of five-day member registration window. -/
def referendumAdoptionNotice (c : Context) (adoptionOccurred chiefElectoralOfficerInformedInWriting membersInformedOfFiveDayOption : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (adoptionOccurred → chiefElectoralOfficerInformedInWriting ∧ membersInformedOfFiveDayOption)

/-- Section 23. Discretionary invitation of three to twenty publicly identified electors if no member registered. -/
def noMemberProvisionalCommitteeInvitation (c : Context) (noMemberRegisteredByDeadline inviteesPubliclyIdentifiedWithOption : Prop) (invitees : Nat) : Prop :=
  c.sectionApplies "23" ∧
    (noMemberRegisteredByDeadline ∧ inviteesPubliclyIdentifiedWithOption ∧ 3 ≤ invitees ∧ invitees ≤ 20)

/-- Section 24. Required by-law provisions for aligned groups' affiliation and financing. -/
def nationalCommitteeBylawRequirements (c : Context) (providesAffiliationOfGroupsSharingOption setsAffiliationAndFinanceRules : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (providesAffiliationOfGroupsSharingOption ∧ setsAffiliationAndFinanceRules)

/-- Section 24.1. Two seven-day deadlines for application and decision. -/
def affiliationApplicationAndDecision (c : Context) (daysFromBylawToApplication daysFromApplicationToDecision : Nat) : Prop :=
  c.sectionApplies "24.1" ∧
    (daysFromBylawToApplication ≤ 7 ∧ daysFromApplicationToDecision ≤ 7)

/-- Section 25. Majority signature and forwarding for appointment and by-law resolutions. -/
def provisionalCommitteeResolutionEffect (c : Context) (members signingMembers : Nat) (forwardedToChiefElectoralOfficer : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (signingMembers ≤ members ∧ members < 2 * signingMembers ∧ forwardedToChiefElectoralOfficer)

/-- Section 26. One booklet with equal space for committee texts sent at least ten days before polling. -/
def referendumOptionBooklet (c : Context) (singleBookletSentToElectors everyOptionTextFromOwnNationalCommittee equalSpaceSetByChiefElectoralOfficer : Prop) (daysBeforePolling : Nat) : Prop :=
  c.sectionApplies "26" ∧
    (singleBookletSentToElectors ∧ everyOptionTextFromOwnNationalCommittee ∧ equalSpaceSetByChiefElectoralOfficer ∧ 10 ≤ daysBeforePolling)

end QuebecLaw.Referendum.Provisions001To027
