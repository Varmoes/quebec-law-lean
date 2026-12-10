import Std

namespace QuebecLaw.HistoricalProvincialElections.Provisions205To272

/-- E-3.1, s. 201. -/
def dismissElectionClerkOrPollingStaff (verifiedHistoricalApplicability : Prop)
    (inCoveredOffice neglectsDuties partisanWork unqualified : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (inCoveredOffice ∧ (neglectsDuties ∨ partisanWork ∨ unqualified))

/-- E-3.1, s. 202. -/
def replaceDepartingElectionOfficer (verifiedHistoricalApplicability : Prop)
    (ceasedDuties feasibleSameMethod replacedBySameMethod : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (ceasedDuties → feasibleSameMethod → replacedBySameMethod)

/-- E-3.1, s. 203. -/
def returnElectionDocuments (verifiedHistoricalApplicability : Prop)
    (noLongerInOffice returnedAllOfficialDocumentsToProperOfficer : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (noLongerInOffice → returnedAllOfficialDocumentsToProperOfficer)

/-- E-3.1, s. 204. -/
def historicalElectionOfficerLeave (verifiedHistoricalApplicability : Prop)
    (employeeOfficer requestedLeave grantedLeave dismissedBecauseOfLeave subtractedFromVacation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (employeeOfficer → requestedLeave → grantedLeave ∧ ¬ dismissedBecauseOfLeave ∧ ¬ subtractedFromVacation)

/-- E-3.1, s. 205. -/
def appointReturningOfficerEachDivision (verifiedHistoricalApplicability : Prop)
    (directorGeneralAppointedReturningOfficer : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (directorGeneralAppointedReturningOfficer)

/-- E-3.1, s. 206. -/
def returningOfficerCompetition (verifiedHistoricalApplicability : Prop)
    (publicImpartialCompetition qualifiedElector domiciledInDivision domiciledInContiguousDivision equivalentSatisfactoryPerformance meritOrder : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (publicImpartialCompetition ∧ qualifiedElector ∧ (domiciledInDivision ∨ (domiciledInContiguousDivision ∧ equivalentSatisfactoryPerformance)) ∧ meritOrder)

/-- E-3.1, s. 207. -/
def noticeOfCompetition (verifiedHistoricalApplicability : Prop)
    (published byDirectorGeneral qualifiedPersonsHaveReasonableOpportunity : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (published ∧ byDirectorGeneral ∧ qualifiedPersonsHaveReasonableOpportunity)

/-- E-3.1, s. 208. -/
def returningOfficerOrdinaryTerm (verifiedHistoricalApplicability : Prop)
    (years : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (years = 5)

/-- E-3.1, s. 208.1. -/
def directorGeneralAppointsSubstitute (verifiedHistoricalApplicability : Prop)
    (absent incapacitated vacancy : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (absent ∨ incapacitated ∨ vacancy)

/-- E-3.1, s. 209. -/
def conditionsOfReturningOfficerDuties (verifiedHistoricalApplicability : Prop)
    (conditionsDeterminedByRegulation : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (conditionsDeterminedByRegulation)

/-- E-3.1, s. 210. -/
def returningOfficerAppointmentNotice (verifiedHistoricalApplicability : Prop)
    (appointed publishedGazetteNoticeByDirectorGeneral : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (appointed → publishedGazetteNoticeByDirectorGeneral)

/-- E-3.1, s. 211. -/
def clerkAppointmentRequirements (verifiedHistoricalApplicability : Prop)
    (appointedByReturningOfficer prohibitedRelative : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (appointedByReturningOfficer ∧ ¬ prohibitedRelative)

/-- E-3.1, s. 212. -/
def clerkActsInPlaceOfReturningOfficer (verifiedHistoricalApplicability : Prop)
    (absentOrUnable directorGeneralUsedSubstitutePower clerkActs : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (absentOrUnable → ¬ directorGeneralUsedSubstitutePower → clerkActs)

/-- E-3.1, s. 213. -/
def pollingSubdivisionMaximum (verifiedHistoricalApplicability : Prop)
    (electors : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (electors ≤ 300)

/-- E-3.1, s. 214. -/
def directorGeneralDismissesReturningOfficer (verifiedHistoricalApplicability : Prop)
    (neglect partisanWork unqualified breachedOfficeRequirement : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (neglect ∨ partisanWork ∨ unqualified ∨ breachedOfficeRequirement)

/-- E-3.1, s. 215. -/
def returningOfficerHoldover (verifiedHistoricalApplicability : Prop)
    (reappointed replaced : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ reappointed ∧ ¬ replaced)

/-- E-3.1, s. 215.1. -/
def advisoryCommitteeStatutoryScope (verifiedHistoricalApplicability : Prop)
    (administersE31 administersL41 administersF2 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (administersE31 ∧ administersL41 ∧ administersF2)

/-- E-3.1, s. 215.2. -/
def advisoryCommitteeRepresentativeAllocation (verifiedHistoricalApplicability : Prop)
    (directorGeneralMember : Prop) (partyRepresentatives : List Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (directorGeneralMember ∧ ∀ n ∈ partyRepresentatives, n = 3)

/-- E-3.1, s. 215.3. -/
def advisoryCommitteeChair (verifiedHistoricalApplicability : Prop)
    (directorGeneralPresides directsActivities coordinatesWork : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (directorGeneralPresides ∧ directsActivities ∧ coordinatesWork)

/-- E-3.1, s. 215.4. -/
def advisoryCommitteeQuorum (verifiedHistoricalApplicability : Prop)
    (chairPresent : Prop) (members present : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (chairPresent ∧ members < 2 * present)

/-- E-3.1, s. 215.5. -/
def nonMemberExpenseAllowance (verifiedHistoricalApplicability : Prop)
    (assemblyMember incurredReasonableExpenses performingDuties : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ assemblyMember ∧ incurredReasonableExpenses ∧ performingDuties)

/-- E-3.1, s. 215.6. -/
def advisoryCommitteeMeetingRequest (verifiedHistoricalApplicability : Prop)
    (requestedByChair : Prop) (supportingMembers members : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (requestedByChair ∨ members ≤ 3 * supportingMembers)

/-- E-3.1, s. 215.7. -/
def advisoryCommitteeOpinion (verifiedHistoricalApplicability : Prop)
    (questionRelatesToCoveredActs committeeGivesOpinion : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (questionRelatesToCoveredActs → committeeGivesOpinion)

/-- E-3.1, s. 215.8. -/
def publishAdvisoryCommitteeResults (verifiedHistoricalApplicability : Prop)
    (resultsOfCommitteeWork : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (resultsOfCommitteeWork)

/-- E-3.1, s. 215.9. -/
def periodicAdvisoryConsultation (verifiedHistoricalApplicability : Prop)
    (directorGeneralConsultsPeriodicallyOnCoveredActs : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (directorGeneralConsultsPeriodicallyOnCoveredActs)

/-- E-3.1, s. 215.10. -/
def advanceDirectiveSubmission (verifiedHistoricalApplicability : Prop)
    (financingDirective electionOrElectoralListDirective duringElectionOrEnumeration previouslySubmitted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ ((financingDirective ∨ (electionOrElectoralListDirective ∧ ¬ duringElectionOrEnumeration)) → previouslySubmitted)

/-- E-3.1, s. 216. -/
def knowingDisqualifiedCandidacy (verifiedHistoricalApplicability : Prop)
    (offeredAsCandidate knewDisqualified : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (offeredAsCandidate ∧ knewDisqualified)

/-- E-3.1, s. 217. -/
def repeatVotingOffence (verifiedHistoricalApplicability : Prop)
    (votesCastInSameElection : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (1 < votesCastInSameElection)

/-- E-3.1, s. 218. -/
def falsifyElectoralStatement (verifiedHistoricalApplicability : Prop)
    (falsifiedStatementOfVotesOrPoll : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (falsifiedStatementOfVotesOrPoll)

/-- E-3.1, s. 219. -/
def unauthorizedOfficerDuties (verifiedHistoricalApplicability : Prop)
    (performedReservedDuties qualifiedElector officiallyAppointed requiredOathMade : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (performedReservedDuties ∧ (¬ qualifiedElector ∨ ¬ officiallyAppointed ∨ ¬ requiredOathMade))

/-- E-3.1, s. 220. -/
def employerElectionLeaveOffence (verifiedHistoricalApplicability : Prop)
    (isEmployer contravened31 contravened96 contravened204 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (isEmployer ∧ (contravened31 ∨ contravened96 ∨ contravened204))

/-- E-3.1, s. 221. -/
def firstOffenceNaturalPersonFine (verifiedHistoricalApplicability : Prop)
    (offenceUnder216To220 firstOffence naturalPerson : Prop) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (offenceUnder216To220 ∧ firstOffence ∧ naturalPerson ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 1000)

/-- E-3.1, s. 222. -/
def knowinglyInterfereWithVote (verifiedHistoricalApplicability : Prop)
    (knowing secrecyOrFreedomOrOperationOrResultAffectedOrAttempted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (knowing ∧ secrecyOrFreedomOrOperationOrResultAffectedOrAttempted)

/-- E-3.1, s. 223. -/
def candidateBenefitToInfluenceVoting (verifiedHistoricalApplicability : Prop)
    (candidateOrLaterCandidate offeredOrGrantedBenefit toInfluenceVoteOrAbstention statutoryException : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (candidateOrLaterCandidate ∧ offeredOrGrantedBenefit ∧ toInfluenceVoteOrAbstention ∧ ¬ statutoryException)

/-- E-3.1, s. 224. -/
def personationCorruptPractice (verifiedHistoricalApplicability : Prop)
    (votesOrAttempts falseElectorIdentityOrFictitiousOrDeceasedName : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (votesOrAttempts ∧ falseElectorIdentityOrFictitiousOrDeceasedName)

/-- E-3.1, s. 225. -/
def historicCorruptPracticePenalty (verifiedHistoricalApplicability : Prop)
    (offenceUnder222To224 : Prop) (fineDollars imprisonmentMonths : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (offenceUnder222To224 ∧ 100 ≤ fineDollars ∧ fineDollars ≤ 1000 ∧ 1 ≤ imprisonmentMonths ∧ imprisonmentMonths ≤ 12)

/-- E-3.1, s. 226. -/
def residualElectionOffencePenalty (verifiedHistoricalApplicability : Prop)
    (contravention noOtherPenaltyProvided : Prop) (fineDollars : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (contravention ∧ noOtherPenaltyProvided ∧ fineDollars ≤ 200)

/-- E-3.1, s. 227. -/
def aidOrEncourageElectoralOffence (verifiedHistoricalApplicability : Prop)
    (knowingActOrOmissionToAid advisedEncouragedOrIncited : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (knowingActOrOmissionToAid ∨ advisedEncouragedOrIncited)

/-- E-3.1, s. 228. -/
def listedCorruptElectoralPractice (verifiedHistoricalApplicability : Prop)
    (sectionNumber paragraphNumber : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ ( (sectionNumber = 216 ∧ paragraphNumber = 5) ∨ (sectionNumber = 217 ∧ paragraphNumber = 1) ∨ (sectionNumber = 218 ∧ (paragraphNumber = 1 ∨ paragraphNumber = 3)) ∨ (sectionNumber = 219 ∧ paragraphNumber = 2) ∨ (222 ≤ sectionNumber ∧ sectionNumber ≤ 224))

/-- E-3.1, s. 229. -/
def corruptPracticeFiveYearDisqualification (verifiedHistoricalApplicability : Prop)
    (foundGuilty withinFiveYearsAfterJudgment : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (foundGuilty ∧ withinFiveYearsAfterJudgment)

/-- E-3.1, s. 230. -/
def electionProsecutionAuthorization (verifiedHistoricalApplicability : Prop)
    (undertakenByDirectorGeneral authorizedByDirectorGeneral : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (undertakenByDirectorGeneral ∨ authorizedByDirectorGeneral)

/-- E-3.1, s. 231. -/
def electoralRegulationOrdinaryCommencement (verifiedHistoricalApplicability : Prop)
    (committeeApproved gazettePublished : Prop) (publicationDate commencementDate : Nat) (laterDate : Option Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (committeeApproved ∧ gazettePublished ∧ commencementDate = laterDate.getD publicationDate ∧ publicationDate ≤ commencementDate)

/-- E-3.1, s. 232. -/
def governmentElectionRegulatorySubjects (verifiedHistoricalApplicability : Prop)
    (recountTariff officerRemunerationOrExpenses limitsUnder192Or197 : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (recountTariff ∨ officerRemunerationOrExpenses ∨ limitsUnder192Or197)

/-- E-3.1, s. 232.1. -/
def electionCostsFromConsolidatedRevenue (verifiedHistoricalApplicability : Prop)
    (coveredStatutoryAdministrationOrResponsibility paidFromConsolidatedRevenue : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredStatutoryAdministrationOrResponsibility → paidFromConsolidatedRevenue)

/-- E-3.1, s. 232.2. -/
def annualElectionActivitiesReport (verifiedHistoricalApplicability : Prop)
    (submittedToAssemblyPresident requiredActivityAndFinancialInformation : Prop) (month day : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (submittedToAssemblyPresident ∧ requiredActivityAndFinancialInformation ∧ (month < 9 ∨ (month = 9 ∧ day ≤ 30)))

/-- E-3.1, s. 232.3. -/
def annualElectionBudgetEstimates (verifiedHistoricalApplicability : Prop)
    (prepared filedWithAssemblyPresident : Prop) (month : Nat) : Prop :=
  verifiedHistoricalApplicability ∧ (prepared ∧ filedWithAssemblyPresident ∧ month < 4)

/-- E-3.1, s. 232.4. -/
def budgetEstimatesCommitteeReferral (verifiedHistoricalApplicability : Prop)
    (assemblyReferredEstimatesToCommittee : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (assemblyReferredEstimatesToCommittee)

/-- E-3.1, s. 232.5. -/
def providePreliminaryFinancialReport (verifiedHistoricalApplicability : Prop)
    (budgetStudy preliminaryReportForPreviousFiscalPeriodProvided : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (budgetStudy → preliminaryReportForPreviousFiscalPeriodProvided)

/-- E-3.1, s. 232.6. -/
def committeeElectionExpenseStudy (verifiedHistoricalApplicability : Prop)
    (madeWithViewToPollOrAtPoll madeForAssemblyMandate : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (madeWithViewToPollOrAtPoll ∨ madeForAssemblyMandate)

/-- E-3.1, s. 232.7. -/
def committeeApprovesAndReportsEstimates (verifiedHistoricalApplicability : Prop)
    (approvedEstimates tabledReportInAssembly : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (approvedEstimates ∧ tabledReportInAssembly)

/-- E-3.1, s. 233. -/
def noInvalidityForImmaterialPollDefect (verifiedHistoricalApplicability : Prop)
    (pollOrCountDefectOrOfficerUnqualified principlesObserved defectDidNotAffectResult : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (pollOrCountDefectOrOfficerUnqualified ∧ principlesObserved ∧ defectDidNotAffectResult)

/-- E-3.1, s. 234. -/
def noInvalidityForImmaterialDelay (verifiedHistoricalApplicability : Prop)
    (timeLimitBreach noResultEffect : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (timeLimitBreach ∧ noResultEffect)

/-- E-3.1, s. 235. -/
def noInvalidityForNominationSupporter (verifiedHistoricalApplicability : Prop)
    (invalidatedSolelyForSupporterNotElectorOrNotDomiciled : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (¬ invalidatedSolelyForSupporterNotElectorOrNotDomiciled)

/-- E-3.1, s. 236. -/
def pollingDayArrestWarrantRestriction (verifiedHistoricalApplicability : Prop)
    (isElectionOfficer pollingDay warrantExecuted : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (isElectionOfficer → pollingDay → ¬ warrantExecuted)

/-- E-3.1, s. 237. -/
def pollingDayWitnessAppearance (verifiedHistoricalApplicability : Prop)
    (qualifiedElector pollingDay compelledToAppearAsWitness : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (qualifiedElector → pollingDay → ¬ compelledToAppearAsWitness)

/-- E-3.1, s. 238. -/
def superiorCourtHistoricalElectionJurisdictionBar (verifiedHistoricalApplicability : Prop)
    (matterArisesFromAct damagesSuit : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (matterArisesFromAct ∧ ¬ damagesSuit)

/-- E-3.1, s. 239. -/
def extraordinaryRecourseHistoricalRestriction (verifiedHistoricalApplicability : Prop)
    (coveredElectionActor exercisingFunctions extraordinaryOrProvisionalRemedy : Prop) : Prop :=
  verifiedHistoricalApplicability ∧ (coveredElectionActor ∧ exercisingFunctions ∧ extraordinaryOrProvisionalRemedy)

end QuebecLaw.HistoricalProvincialElections.Provisions205To272
