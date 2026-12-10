namespace QuebecLaw.ElectionAct1984.Provisions001To095

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  eventDate : Nat
  historicalEditionVerified : Prop
  provisionApplicableAtEvent : String → Prop
  postReplacementSavingVerified : String → Prop

def Context.sectionApplies (c : Context) (provision : String) : Prop :=
  c.historicalEditionVerified ∧ c.provisionApplicableAtEvent provision ∧
    (c.eventDate < 19890424 ∨ c.postReplacementSavingVerified provision)

/-- Section 1. Appointment and salary by Assembly resolution approved by two-thirds on Prime Minister motion. -/
def chiefAppointment (c : Context) (members yes : Nat) (premierMoved elector appointedAndSalaryFixed : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (0 < members ∧ yes ≤ members ∧ 2 * members ≤ 3 * yes ∧ premierMoved ∧ elector ∧ appointedAndSalaryFixed)

/-- Section 2. Seven-year chief electoral officer term. -/
def chiefTerm (c : Context) (years : Nat) : Prop :=
  c.sectionApplies "2" ∧
    (years = 7)

/-- Section 3. Written resignation to Assembly President. -/
def chiefResignation (c : Context) (writtenToAssemblyPresident : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (writtenToAssemblyPresident)

/-- Section 4. Schedule A oath before taking office. -/
def chiefOath (c : Context) (scheduleAOath beforeAssemblyPresident beforeOffice : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (scheduleAOath ∧ beforeAssemblyPresident ∧ beforeOffice)

/-- Section 5. Exclusive-office rule and independently verified statutory exceptions. -/
def chiefExclusivity (c : Context) (devotesTimeExclusively separateAssemblyMandate governmentConsultationOnElectionLegislation : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (devotesTimeExclusively ∨ separateAssemblyMandate ∨ governmentConsultationOnElectionLegislation)

/-- Section 6. Temporary designation for at most six months after consultation. -/
def actingChief (c : Context) (incapacityOrVacancy governmentDesignated consultedRepresentedPartyLeaders : Prop) (months : Nat) : Prop :=
  c.sectionApplies "6" ∧
    (incapacityOrVacancy ∧ governmentDesignated ∧ consultedRepresentedPartyLeaders ∧ months ≤ 6)

/-- Section 7. Chief administers Election Act. -/
def chiefAdministrationFunction (c : Context) (administersAct : Prop) : Prop :=
  c.sectionApplies "7" ∧
    (administersAct)

/-- Section 8. Training, process supervision and directives. -/
def chiefElectionSupervision (c : Context) (trainsOfficers supervisesEnumerationRevisionVoting issuesDirectives : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (trainsOfficers ∧ supervisesEnumerationRevisionVoting ∧ issuesDirectives)

/-- Section 9. Selected political financing authorization and monitoring functions. -/
def chiefFinancingResponsibilities (c : Context) (authorizesEligibleEntities verifiesFinancialCompliance : Prop) : Prop :=
  c.sectionApplies "9" ∧
    (authorizesEligibleEntities ∧ verifiesFinancialCompliance)

/-- Section 10. Public advice and access duties. -/
def chiefPublicInformation (c : Context) (respondsToInformationRequests givesAccessToEligibleRecords : Prop) : Prop :=
  c.sectionApplies "10" ∧
    (respondsToInformationRequests ∧ givesAccessToEligibleRecords)

/-- Section 11. By-election procedure test by legally effective written agreement. -/
def byElectionProcedureTest (c : Context) (byElection signedAgreementWithRepresentedPartyLeaders describesChangesAndReplacedSections : Prop) : Prop :=
  c.sectionApplies "11" ∧
    (byElection ∧ signedAgreementWithRepresentedPartyLeaders ∧ describesChangesAndReplacedSections)

/-- Section 12. Inquiry into administration on own initiative or request. -/
def chiefInquiry (c : Context) (concernsAdministrationOfAct : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (concernsAdministrationOfAct)

/-- Section 13. Grounds to refuse or stop an inquiry. -/
def chiefMayRefuseInquiry (c : Context) (frivolous vexatious badFaith unnecessary : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (frivolous ∨ vexatious ∨ badFaith ∨ unnecessary)

/-- Section 14. Notice to requester and written reasons on refusal. -/
def inquiryRefusalReasons (c : Context) (refusedRequestedInquiry requesterInformed writtenReasons : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (refusedRequestedInquiry → requesterInformed ∧ writtenReasons)

/-- Section 15. Public inquiry authority except power to imprison. -/
def incorporatedInquiryAuthority (c : Context) (chiefOrDesignee powerUnderPublicInquiryAct ordersImprisonment : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (chiefOrDesignee ∧ powerUnderPublicInquiryAct ∧ ¬ ordersImprisonment)

/-- Section 16. Personnel appointment and pay under Public Service Act. -/
def chiefPersonnelAppointment (c : Context) (appointedAndPaidUnderPublicServiceAct : Prop) : Prop :=
  c.sectionApplies "16" ∧
    (appointedAndPaidUnderPublicServiceAct)

/-- Section 17. Authority to delegate to assistants with Gazette publication. -/
def chiefAssistantDelegation (c : Context) (assistant delegatedStatutoryFunctions gazettePublication : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (assistant ∧ delegatedStatutoryFunctions ∧ gazettePublication)

/-- Section 18. Delegation of section 330 authority. -/
def delegateSection330 (c : Context) (section330Power personDesignatedByChief : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (section330Power ∧ personDesignatedByChief)

/-- Section 19. Temporary staffing and related remuneration. -/
def chiefTemporaryServices (c : Context) (chiefConsidersNecessary temporary chiefFixesRemunerationAndExpenses : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (chiefConsidersNecessary ∧ temporary ∧ chiefFixesRemunerationAndExpenses)

/-- Section 20. Chief electoral officer personnel cannot engage in partisan work. -/
def chiefStaffNoPartisanship (c : Context) (chiefStaff partisanWork : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (chiefStaff → ¬ partisanWork)

/-- Section 21. Staff oath before office with authorized recipient. -/
def chiefStaffOath (c : Context) (scheduleAOath beforeOffice beforeChiefOrDesignee : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (scheduleAOath ∧ beforeOffice ∧ beforeChiefOrDesignee)

/-- Section 22. Authenticity by authorized signature. -/
def authenticateChiefDocuments (c : Context) (emanatesFromChiefOrStaff chiefSigned authorizedStaffSignedWithinRegulation : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (emanatesFromChiefOrStaff ∧ (chiefSigned ∨ authorizedStaffSignedWithinRegulation))

/-- Section 23. Signature prerequisite to bind or attribute instrument. -/
def instrumentBindsChief (c : Context) (chiefSigned authorizedStaffSignedWithinRegulation : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (chiefSigned ∨ authorizedStaffSignedWithinRegulation)

/-- Section 24. Elector qualifications and oath before proper recipient. -/
def historicElectionOfficerOath (c : Context) (qualifiedElector requiredScheduleAOath beforeOffice correctOathRecipient : Prop) : Prop :=
  c.sectionApplies "24" ∧
    (qualifiedElector ∧ requiredScheduleAOath ∧ beforeOffice ∧ correctOathRecipient)

/-- Section 25. Government regulation sets tariff. -/
def electionOfficerTariff (c : Context) (tariffSetByGovernmentRegulation : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (tariffSetByGovernmentRegulation)

/-- Section 26. Five-year exclusion of convicted electoral officer applicant. -/
def corruptPracticeOfficerDisqualification (c : Context) (qualifyingCorruptPracticeJudgment withinFiveYearsOfJudgment : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (qualifyingCorruptPracticeJudgment ∧ withinFiveYearsOfJudgment)

/-- Section 27. Partisan work prohibition after oath. -/
def electionOfficerNoPartisanship (c : Context) (electionOfficerSworn partisanWork : Prop) : Prop :=
  c.sectionApplies "27" ∧
    (electionOfficerSworn → ¬ partisanWork)

/-- Section 28. Authorized election officers administer statutory oaths free. -/
def electionOfficerFreeOaths (c : Context) (officerInFunctions informationAndOrderOfficer oathAdministeredWithoutCharge : Prop) : Prop :=
  c.sectionApplies "28" ∧
    (officerInFunctions ∧ ¬ informationAndOrderOfficer ∧ oathAdministeredWithoutCharge)

/-- Section 29. Dismissal of qualifying officer on statutory grounds. -/
def returningOfficerDismissal (c : Context) (coveredOfficer neglectOrOtherStatutoryGround : Prop) : Prop :=
  c.sectionApplies "29" ∧
    (coveredOfficer ∧ neglectOrOtherStatutoryGround)

/-- Section 30. Ordinary replacement follows same method when practicable. -/
def replaceDepartedElectionOfficer (c : Context) (ceasedDuties sameMethodPracticable replacedUsingSameMethod : Prop) : Prop :=
  c.sectionApplies "30" ∧
    (ceasedDuties ∧ sameMethodPracticable → replacedUsingSameMethod)

/-- Section 31. Former officer returns documents to appropriate authority. -/
def returnElectionDocuments (c : Context) (leftOffice isReturningOfficer sentToChief sentToReturningOfficer : Prop) : Prop :=
  c.sectionApplies "31" ∧
    (leftOffice → ((isReturningOfficer ∧ sentToChief) ∨ (¬ isReturningOfficer ∧ sentToReturningOfficer)))

/-- Section 32. Unpaid employer leave on written request for electoral duty. -/
def officerUnpaidLeave (c : Context) (writtenEmployeeRequest electionOfficerDuty unpaidLeaveGranted : Prop) : Prop :=
  c.sectionApplies "32" ∧
    (writtenEmployeeRequest ∧ electionOfficerDuty → unpaidLeaveGranted)

/-- Section 33. Chief appoints returning officer in each division. -/
def appointReturningOfficers (c : Context) (everyDivisionHasChiefAppointedReturningOfficer : Prop) : Prop :=
  c.sectionApplies "33" ∧
    (everyDivisionHasChiefAppointedReturningOfficer)

/-- Section 34. Impartial competition, domicile routes and order of merit. -/
def returningOfficerCompetition (c : Context) (qualifiedElector districtDomicile contiguousDomicile equivalentAbility impartialCompetition meritOrder : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (qualifiedElector ∧ (districtDomicile ∨ (contiguousDomicile ∧ equivalentAbility)) ∧ impartialCompetition ∧ meritOrder)

/-- Section 35. Notice allows qualified persons to apply. -/
def publicizeReturningOfficerCompetition (c : Context) (chiefPublished gaveQualifiedPersonsReasonableOpportunity : Prop) : Prop :=
  c.sectionApplies "35" ∧
    (chiefPublished ∧ gaveQualifiedPersonsReasonableOpportunity)

/-- Section 36. Five-year returning officer term. -/
def returningOfficerTerm (c : Context) (years : Nat) : Prop :=
  c.sectionApplies "36" ∧
    (years = 5)

/-- Section 37. Substitute appointed with powers and duties. -/
def actingReturningOfficer (c : Context) (absenceIncapacityOrVacancy chiefAppointed substitutePowersAndDuties : Prop) : Prop :=
  c.sectionApplies "37" ∧
    (absenceIncapacityOrVacancy ∧ chiefAppointed ∧ substitutePowersAndDuties)

/-- Section 38. Regulation determines conditions of office. -/
def returningOfficerRegulatedConditions (c : Context) (conditionsSetByRegulation : Prop) : Prop :=
  c.sectionApplies "38" ∧
    (conditionsSetByRegulation)

/-- Section 39. Appointment notice in Gazette officielle. -/
def returningOfficerGazetteNotice (c : Context) (appointed chiefPublishedGazetteNotice : Prop) : Prop :=
  c.sectionApplies "39" ∧
    (appointed → chiefPublishedGazetteNotice)

/-- Section 40. Appointment of clerk outside specified family relationships. -/
def appointElectionClerk (c : Context) (returningOfficerAppointed clerkAppointed candidateIsProhibitedRelative : Prop) : Prop :=
  c.sectionApplies "40" ∧
    (returningOfficerAppointed ∧ clerkAppointed ∧ ¬ candidateIsProhibitedRelative)

/-- Section 41. Clerk substitution absent chief appointment of substitute. -/
def electionClerkSubstitution (c : Context) (returningOfficerAbsentOrIncapacitated chiefAppointedSubstitute clerkReplaces : Prop) : Prop :=
  c.sectionApplies "41" ∧
    (returningOfficerAbsentOrIncapacitated ∧ ¬ chiefAppointedSubstitute → clerkReplaces)

/-- Section 42. Returning officer administration and training within division. -/
def returningOfficerAdministration (c : Context) (underChiefAuthority administersActInDivision trainsElectionOfficers : Prop) : Prop :=
  c.sectionApplies "42" ∧
    (underChiefAuthority ∧ administersActInDivision ∧ trainsElectionOfficers)

/-- Section 43. Grounds for dismissal of returning officer. -/
def dismissReturningOfficer (c : Context) (neglect partisanWork unqualified otherStatutoryNoncompliance : Prop) : Prop :=
  c.sectionApplies "43" ∧
    (neglect ∨ partisanWork ∨ unqualified ∨ otherStatutoryNoncompliance)

/-- Section 44. Establishes advisory board on Act administration. -/
def advisoryBoardEstablished (c : Context) (advisoryBoardOnActAdministrationEstablished : Prop) : Prop :=
  c.sectionApplies "44" ∧
    (advisoryBoardOnActAdministrationEstablished)

/-- Section 45. Chief and three representatives per authorized represented party, one or more Assembly members. -/
def advisoryBoardPartyRepresentation (c : Context) (representatives : Nat) (chiefSits leadersDesignate includesAssemblyMember : Prop) : Prop :=
  c.sectionApplies "45" ∧
    (representatives = 3 ∧ chiefSits ∧ leadersDesignate ∧ includesAssemblyMember)

/-- Section 46. Chief presides and coordinates Advisory Board. -/
def chiefChairsAdvisoryBoard (c : Context) (chiefPresides directsActivities coordinatesWork : Prop) : Prop :=
  c.sectionApplies "46" ∧
    (chiefPresides ∧ directsActivities ∧ coordinatesWork)

/-- Section 47. Majority including chair as quorum. -/
def advisoryBoardQuorum (c : Context) (members attending : Nat) (chairPresent : Prop) : Prop :=
  c.sectionApplies "47" ∧
    (chairPresent ∧ attending ≤ members ∧ members < 2 * attending)

/-- Section 48. Nonmember of Assembly may receive reasonable expenses and set allowance. -/
def boardMemberBenefits (c : Context) (boardMember isAssemblyMember reasonableExpenses attendanceAllowanceFixed : Prop) : Prop :=
  c.sectionApplies "48" ∧
    (boardMember ∧ ¬ isAssemblyMember ∧ reasonableExpenses ∧ attendanceAllowanceFixed)

/-- Section 49. Meeting request by chair or at least one-third of members. -/
def advisoryBoardMeetingRequest (c : Context) (members requesting : Nat) (chairRequests : Prop) : Prop :=
  c.sectionApplies "49" ∧
    (chairRequests ∨ (0 < members ∧ requesting ≤ members ∧ members ≤ 3 * requesting))

/-- Section 50. Advisory Board provides opinions on questions relating to Act. -/
def advisoryBoardOpinionFunction (c : Context) (questionRelatesToAct : Prop) : Prop :=
  c.sectionApplies "50" ∧
    (questionRelatesToAct)

/-- Section 51. Discretionary publication of Advisory Board work. -/
def publishAdvisoryBoardWork (c : Context) (resultsOfBoardWork : Prop) : Prop :=
  c.sectionApplies "51" ∧
    (resultsOfBoardWork)

/-- Section 52. Chief consults board on administration periodically. -/
def periodicConsultation (c : Context) (chiefConsultsBoardPeriodicallyOnAdministration : Prop) : Prop :=
  c.sectionApplies "52" ∧
    (chiefConsultsBoardPeriodicallyOnAdministration)

/-- Section 53. Prior submission of directives with exception for other directives in election or enumeration period. -/
def priorDirectiveReview (c : Context) (titleVIIIDirective otherDirective electionOrAnnualEnumeration priorSubmissionToBoard : Prop) : Prop :=
  c.sectionApplies "53" ∧
    ((titleVIIIDirective ∨ (otherDirective ∧ ¬ electionOrAnnualEnumeration)) → priorSubmissionToBoard)

/-- Section 54. Archived elector qualification including twelve-month domicile and disabilities under then-applicable law. -/
def qualifiedHistoricalElector (c : Context) (age domicileMonths : Nat) (canadianCitizen interdicted inCloseTreatment underPublicCurator disqualified : Prop) : Prop :=
  c.sectionApplies "54" ∧
    (18 ≤ age ∧ 12 ≤ domicileMonths ∧ canadianCitizen ∧ ¬ interdicted ∧ ¬ inCloseTreatment ∧ ¬ underPublicCurator ∧ ¬ disqualified)

/-- Section 55. Voting prohibited for Chief electoral officer. -/
def chiefMayNotVote (c : Context) (isChief votes : Prop) : Prop :=
  c.sectionApplies "55" ∧
    (isChief → ¬ votes)

/-- Section 56. Partisan work prohibition for named officials. -/
def coveredOfficerNoPartisanship (c : Context) (listedOfficer partisanWork : Prop) : Prop :=
  c.sectionApplies "56" ∧
    (listedOfficer → ¬ partisanWork)

/-- Section 57. Deemed domicile change and governmental assignment exception. -/
def historicalDomicilePresumption (c : Context) (leftQuebecPrincipalEstablishmentMoreThanOneYear governmentalAssignment : Prop) : Prop :=
  c.sectionApplies "57" ∧
    (leftQuebecPrincipalEstablishmentMoreThanOneYear ∧ ¬ governmentalAssignment)

/-- Section 58. Domicile retained in detention. -/
def detentionPreservesDomicile (c : Context) (detained retainsDomicile : Prop) : Prop :=
  c.sectionApplies "58" ∧
    (detained → retainsDomicile)

/-- Section 59. Voting requires polling-day qualification and list entry tied to domicile at order. -/
def ordinaryVoteRequirements (c : Context) (qualifiedOnPollingDay registeredAtWritDayDomicile : Prop) : Prop :=
  c.sectionApplies "59" ∧
    (qualifiedOnPollingDay ∧ registeredAtWritDayDomicile)

/-- Section 60. Choice of domicile or temporary-residence subdivision for covered electors. -/
def temporaryResidenceVoting (c : Context) (temporaryWorkStudyElsewhere hospitalOrReceptionCentreStay domicileSubdivision alternateResidenceSubdivision : Prop) : Prop :=
  c.sectionApplies "60" ∧
    ((temporaryWorkStudyElsewhere ∨ hospitalOrReceptionCentreStay) ∧ (domicileSubdivision ∨ alternateResidenceSubdivision))

/-- Section 60.1. Archived three-hundred-elector subdivision ceiling. -/
def ordinarySubdivisionSize (c : Context) (electors : Nat) : Prop :=
  c.sectionApplies "60.1" ∧
    (electors ≤ 300)

/-- Section 60.2. Thoroughfare index derived from boundaries. -/
def historicalThoroughfareIndex (c : Context) (chiefPreparedIndex basedOnPrecinctAndSubdivisionBoundaries : Prop) : Prop :=
  c.sectionApplies "60.2" ∧
    (chiefPreparedIndex ∧ basedOnPrecinctAndSubdivisionBoundaries)

/-- Section 60.3. Boundary descriptions and index go to eligible recipients. -/
def historicalBoundaryAndIndexDelivery (c : Context) (recipientEntitled boundaryAndIndexSent : Prop) : Prop :=
  c.sectionApplies "60.3" ∧
    (recipientEntitled → boundaryAndIndexSent)

/-- Section 60.4. Optional division map shows precincts and subdivisions. -/
def historicalDivisionMap (c : Context) (divisionMap indicatesPrecinctsAndSubdivisions : Prop) : Prop :=
  c.sectionApplies "60.4" ∧
    (divisionMap ∧ indicatesPrecinctsAndSubdivisions)

/-- Section 61. Selected meaning of community absent contrary context. -/
def historicalCommunityDefinition (c : Context) (peopleLivingTogether commonRules superiorDirects contraryContext : Prop) : Prop :=
  c.sectionApplies "61" ∧
    (peopleLivingTogether ∧ commonRules ∧ superiorDirects ∧ ¬ contraryContext)

/-- Section 62. Chief prescribes required forms and tenor. -/
def enumerationForms (c : Context) (formsRequiredForTitle chiefPrescribedFormAndContents : Prop) : Prop :=
  c.sectionApplies "62" ∧
    (formsRequiredForTitle → chiefPrescribedFormAndContents)

/-- Section 63. Annual subdivision list by two enumerators. -/
def annualEnumerationStaff (c : Context) (enumerators : Nat) (annualListPreparedForSubdivision : Prop) : Prop :=
  c.sectionApplies "63" ∧
    (enumerators = 2 ∧ annualListPreparedForSubdivision)

/-- Section 64. Election-period enumeration replaces regular enumeration when order in prescribed window. -/
def electionPeriodEnumeration (c : Context) (orderInSpecifiedWindow enumerationDuringElection replacesAnnualEnumerationInDivision : Prop) : Prop :=
  c.sectionApplies "64" ∧
    (orderInSpecifiedWindow → enumerationDuringElection ∧ replacesAnnualEnumerationInDivision)

/-- Section 65. Ordinary appointment from recommendations of ranked entities. -/
def enumeratorRecommendationPair (c : Context) (firstRankPartyOrQualifyingIndependentRecommended secondRankAuthorizedPartyRecommended appointedByReturningOfficer : Prop) : Prop :=
  c.sectionApplies "65" ∧
    (firstRankPartyOrQualifyingIndependentRecommended ∧ secondRankAuthorizedPartyRecommended ∧ appointedByReturningOfficer)

/-- Section 66. Chief determines recommenders in listed exceptional circumstances. -/
def specialEnumeratorRecommender (c : Context) (specialDivisionOrRecommendationCircumstance chiefDeterminedUnderRegulation : Prop) : Prop :=
  c.sectionApplies "66" ∧
    (specialDivisionOrRecommendationCircumstance → chiefDeterminedUnderRegulation)

/-- Section 67. Party leader, independent member or person designated in writing recommends. -/
def authorizedEnumeratorRecommender (c : Context) (partyLeaderOrIndependentMember writtenDesignee : Prop) : Prop :=
  c.sectionApplies "67" ∧
    (partyLeaderOrIndependentMember ∨ writtenDesignee)

/-- Section 68. Direct appointment absent qualified recommendation. -/
def enumeratorAppointmentFallback (c : Context) (noRecommendation recommendationUnqualified returningOfficerAppoints : Prop) : Prop :=
  c.sectionApplies "68" ∧
    ((noRecommendation ∨ recommendationUnqualified) → returningOfficerAppoints)

/-- Section 69. Enumerator chosen from division electors. -/
def enumeratorEligibility (c : Context) (electorOfDivision : Prop) : Prop :=
  c.sectionApplies "69" ∧
    (electorOfDivision)

/-- Section 70. Post list and transmit to covered political participants. -/
def postEnumeratorList (c : Context) (postedAtOfficialOffice transmittedToCoveredPartiesAndIndependentMembers : Prop) : Prop :=
  c.sectionApplies "70" ∧
    (postedAtOfficialOffice ∧ transmittedToCoveredPartiesAndIndependentMembers)

/-- Section 71. Directives supplied by day before enumeration. -/
def enumeratorDirectivesDeadline (c : Context) (directivesProvidedAtLatestDayBeforeEnumeration : Prop) : Prop :=
  c.sectionApplies "71" ∧
    (directivesProvidedAtLatestDayBeforeEnumeration)

/-- Section 72. Ordinary Labour Day-based window and special election-period window. -/
def enumerationCalendar (c : Context) (duringElection ordinaryFourthMondayThroughThursday specialFifthWeekMondayThroughThursday : Prop) : Prop :=
  c.sectionApplies "72" ∧
    ((duringElection ∧ specialFifthWeekMondayThroughThursday) ∨ (¬ duringElection ∧ ordinaryFourthMondayThroughThursday))

/-- Section 73. Enumerators work jointly and refer disagreement. -/
def jointEnumeration (c : Context) (worksTogether disagreement submittedToReturningOfficer : Prop) : Prop :=
  c.sectionApplies "73" ∧
    (worksTogether ∧ (disagreement → submittedToReturningOfficer))

/-- Section 74. Prescribed visit hours and return card after no answer. -/
def enumerationVisitWindows (c : Context) (firstVisitMinute secondVisitMinute : Nat) (allQualifiedRegisteredFirst noFirstAnswer secondVisitCardLeft : Prop) : Prop :=
  c.sectionApplies "74" ∧
    (540 ≤ firstVisitMinute ∧ firstVisitMinute ≤ 1080 ∧ (allQualifiedRegisteredFirst ∨ (1140 ≤ secondVisitMinute ∧ secondVisitMinute ≤ 1320)) ∧ (noFirstAnswer → secondVisitCardLeft))

/-- Section 75. Collection of listed information for qualifying electors during joint visit. -/
def enumeratorCollectsPrescribedData (c : Context) (jointVisit duringElection qualifiedAtFirstEnumerationDay qualifiedOnPollingDay
      informationLimitedToPrescribedFields : Prop) : Prop :=
  c.sectionApplies "75" ∧
    (jointVisit ∧ informationLimitedToPrescribedFields ∧
      ((duringElection ∧ qualifiedOnPollingDay) ∨ (¬ duringElection ∧ qualifiedAtFirstEnumerationDay)))

/-- Section 76. At-domicile registration by elector or qualified person when absent or ill. -/
def enumerationRegistrationRequest (c : Context) (requestedAtElectorDomicile electorRequests absenceOrIllness presentQualifiedRequester : Prop) : Prop :=
  c.sectionApplies "76" ∧
    (requestedAtElectorDomicile ∧ (electorRequests ∨ (absenceOrIllness ∧ presentQualifiedRequester)))

/-- Section 77. Signed registration certificate left for each entered elector. -/
def issueEnumerationCertificate (c : Context) (registered signedCertificateLeft : Prop) : Prop :=
  c.sectionApplies "77" ∧
    (registered → signedCertificateLeft)

/-- Section 78. Prescribed reasoned report for serious doubt about registration. -/
def enumeratorReportsDoubt (c : Context) (seriousDoubtAfterEntry prescribedReportWithReasons : Prop) : Prop :=
  c.sectionApplies "78" ∧
    (seriousDoubtAfterEntry → prescribedReportWithReasons)

/-- Section 79. Covered owners, administrators and directors facilitate access. -/
def facilitateEnumerationAccess (c : Context) (coveredPremisesAuthority accessAllowedAndFacilitated : Prop) : Prop :=
  c.sectionApplies "79" ∧
    (coveredPremisesAuthority → accessAllowedAndFacilitated)

/-- Section 80. Prescribed statement records vacant, refused and other required cases. -/
def enumerationExceptionStatement (c : Context) (prescribedForm vacantAndRefusalAndOtherRequiredCasesShown : Prop) : Prop :=
  c.sectionApplies "80" ∧
    (prescribedForm ∧ vacantAndRefusalAndOtherRequiredCasesShown)

/-- Section 81. Alternative enumeration with Chief authorization and represented parties' approval. -/
def alternativeEnumeration (c : Context) (circumstancesRequire chiefAuthorizes meansSpecified representedAuthorizedPartiesApprove : Prop) : Prop :=
  c.sectionApplies "81" ∧
    (circumstancesRequire ∧ chiefAuthorizes ∧ meansSpecified ∧ representedAuthorizedPartiesApprove)

/-- Section 82. Prescribed preparation and inclusion of certificate recipients. -/
def typeElectoralList (c : Context) (prescribedForm chiefDirectivesMet allCertificateRecipientsEntered : Prop) : Prop :=
  c.sectionApplies "82" ∧
    (prescribedForm ∧ chiefDirectivesMet ∧ allCertificateRecipientsEntered)

/-- Section 83. Description accompanies every electoral list. -/
def describeEnumeratedSubdivision (c : Context) (subdivisionDescriptionOnList : Prop) : Prop :=
  c.sectionApplies "83" ∧
    (subdivisionDescriptionOnList)

/-- Section 84. Required identifying heading fields. -/
def electoralListHeading (c : Context) (division municipality precinctNumber subdivisionNumber : Prop) : Prop :=
  c.sectionApplies "84" ∧
    (division ∧ municipality ∧ precinctNumber ∧ subdivisionNumber)

/-- Section 85. Prescribed street and address or dwelling ordering. -/
def electoralListOrder (c : Context) (streetOrderCorrect addressOrDwellingOrderCorrect : Prop) : Prop :=
  c.sectionApplies "85" ∧
    (streetOrderCorrect ∧ addressOrDwellingOrderCorrect)

/-- Section 86. List checked against certificates and subdivision description. -/
def checkElectoralListAccuracy (c : Context) (entriesMatchCertificates subdivisionDescriptionAccurate : Prop) : Prop :=
  c.sectionApplies "86" ∧
    (entriesMatchCertificates ∧ subdivisionDescriptionAccurate)

/-- Section 87. Enumeration-week Saturday transmission and oath certification. -/
def forwardEnumerationMaterials (c : Context) (bySaturday listAndStatementForwardedToProperRecipient certifiedUnderOath : Prop) : Prop :=
  c.sectionApplies "87" ∧
    (bySaturday ∧ listAndStatementForwardedToProperRecipient ∧ certifiedUnderOath)

/-- Section 88. Five certified copies per subdivision by following Tuesday. -/
def distributeCertifiedEnumerationLists (c : Context) (copiesPerSubdivision : Nat) (allowedRecipients byFollowingTuesday : Prop) : Prop :=
  c.sectionApplies "88" ∧
    (copiesPerSubdivision = 5 ∧ allowedRecipients ∧ byFollowingTuesday)

/-- Section 89. Section 80 statement accompanies electoral lists. -/
def transmitEnumerationStatement (c : Context) (electoralListsTransmitted statementCopyIncluded : Prop) : Prop :=
  c.sectionApplies "89" ∧
    (electoralListsTransmitted → statementCopyIncluded)

/-- Section 90. Five certified list copies per subdivision to each candidate if no in-period enumeration. -/
def existingListToCandidates (c : Context) (electionInstituted noElectionPeriodEnumeration promptlySentEachCandidate : Prop) (certifiedCopiesPerSubdivision : Nat) : Prop :=
  c.sectionApplies "90" ∧
    (electionInstituted ∧ noElectionPeriodEnumeration → promptlySentEachCandidate ∧ certifiedCopiesPerSubdivision = 5)

/-- Section 91. Either returning officer or clerk certifies lists for sections 88 and 90. -/
def certifyElectoralLists (c : Context) (returningOfficerOrClerk certificationUnder88Or90 : Prop) : Prop :=
  c.sectionApplies "91" ∧
    (returningOfficerOrClerk ∧ certificationUnder88Or90)

end QuebecLaw.ElectionAct1984.Provisions001To095
