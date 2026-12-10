namespace QuebecLaw.ElectionAct1984.Provisions191To285

/-- Verify the applicable historical version and any transition before applying the archived text. -/
structure Applicability where
  verifiedHistoricalApplicability : Prop

/-- E-3.2, s. 184. Returning officer prepares proclamation at close if several nomination papers received. -/
def contestedNominationProclamation (law : Applicability)
    (nominationPeriodEnded : Prop)
    (papersReceived : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (nominationPeriodEnded ∧ 1 < papersReceived)

/-- E-3.2, s. 185. Proclamation form and required particulars. -/
def proclamationContent (law : Applicability)
    (scheduleDForm candidateNamesAddressAndAffiliation namedAgentsAndMandatariesAsApplicable : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (scheduleDForm ∧ candidateNamesAddressAndAffiliation ∧ namedAgentsAndMandatariesAsApplicable)

/-- E-3.2, s. 186. Proclamation posted and delivered to candidates or mandataries. -/
def proclamationDelivery (law : Applicability)
    (postedAtOfficialReturningOffice copySentToEachCandidateOrMandatary : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (postedAtOfficialReturningOffice ∧ copySentToEachCandidateOrMandatary)

/-- E-3.2, s. 187. Withdrawal requires candidate and two division electors to sign filing. -/
def candidateWithdrawalDeclaration (law : Applicability)
    (filedWithReturningOfficer signedByCandidate : Prop)
    (qualifyingElectorSignatures : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (filedWithReturningOfficer ∧ signedByCandidate ∧ qualifyingElectorSignatures = 2)

/-- E-3.2, s. 188. Omit name on timely withdrawal. -/
def withdrawnNameOmittedFromPrintedBallot (law : Applicability)
    (declarationFiledWithReturningOfficer : Prop)
    (daysAfterNominationDeadline : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (declarationFiledWithReturningOfficer ∧ daysAfterNominationDeadline ≤ 3)

/-- E-3.2, s. 189. Return sole candidate as elected after withdrawal and notify Chief Electoral Officer. -/
def soleContinuingCandidateElected (law : Applicability)
    (withdrawalLeftOneCandidate immediatelyNotifiedChiefElectoralOfficer : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (withdrawalLeftOneCandidate ∧ immediatelyNotifiedChiefElectoralOfficer)

/-- E-3.2, s. 190. Candidate death from 21 days before poll through close triggers postponement and Monday deadlines. -/
def candidateDeathRescheduling (law : Applicability)
    (deathInStatutoryWindow nominationsDueBySecondMonday pollOnSecondSubsequentMonday : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (deathInStatutoryWindow ∧ nominationsDueBySecondMonday ∧ pollOnSecondSubsequentMonday)

/-- E-3.2, s. 191. Advance locations, subdivisions, notices and accessibility. -/
def advanceStationEstablishment (law : Applicability)
    (beforeTwentyEighthDay stationsAndSubdivisionsEstablished interestedPartiesNotified accessibilityMet : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (beforeTwentyEighthDay ∧ stationsAndSubdivisionsEstablished ∧ interestedPartiesNotified ∧ accessibilityMet)

/-- E-3.2, s. 192. Imports listed rules into advance polling subject to exception and adaptation. -/
def advancePollingImportedRule (law : Applicability)
    (sectionNumber : Nat)
    (noContraryProvision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (noContraryProvision ∧ (sectionNumber ∈ [219, 220, 250] ∨ (222 ≤ sectionNumber ∧ sectionNumber ≤ 234) ∨ (237 ≤ sectionNumber ∧ sectionNumber ≤ 248) ∨ (252 ≤ sectionNumber ∧ sectionNumber ≤ 269)))

/-- E-3.2, s. 193. Ordinary advance polls Sunday and Monday, 14:00–22:00. -/
def ordinaryAdvancePollHours (law : Applicability)
    (sundayOrMondayOfPrecedingWeek : Prop)
    (openingHour closingHour : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (sundayOrMondayOfPrecedingWeek ∧ openingHour = 14 ∧ closingHour = 22)

/-- E-3.2, s. 194. Four eligible classes for advance vote. -/
def ordinaryAdvancePollEligibility (law : Applicability)
    (electionOfficer disabledPerson inmate anticipatedAbsenceOrInability : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electionOfficer ∨ disabledPerson ∨ inmate ∨ anticipatedAbsenceOrInability)

/-- E-3.2, s. 195. Poll clerk records advance voter's names and address. -/
def advanceVoterPollBookEntry (law : Applicability)
    (presentedToVote surnameGivenNameAndAddressRecorded : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (presentedToVote ∧ surnameGivenNameAndAddressRecorded)

/-- E-3.2, s. 196. Advance voter signs under oath and indicates qualification reason. -/
def advanceVotingAdmissionOath (law : Applicability)
    (signatureUnderOathOppositeName qualificationReasonStated : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (signatureUnderOathOppositeName ∧ qualificationReasonStated)

/-- E-3.2, s. 197. First-day entries and segregated sealed envelopes. -/
def firstAdvanceDayClosure (law : Applicability)
    (section271EntriesMade separatelyEnvelopedAndSealed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (section271EntriesMade ∧ separatelyEnvelopedAndSealed)

/-- E-3.2, s. 198. Second-day custody resumption and closing record process. -/
def secondAdvanceDayCustody (law : Applicability)
    (resumedPossessionInRequiredPresence closingEntriesAndCustodyCompliant : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (resumedPossessionInRequiredPresence ∧ closingEntriesAndCustodyCompliant)

/-- E-3.2, s. 199. Returning officer sends advance-voter list promptly. -/
def advanceVoterListTransmission (law : Applicability)
    (advanceVoterListImmediatelySentToCandidates : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (advanceVoterListImmediatelySentToCandidates)

/-- E-3.2, s. 200. Reconstruct lost/spoiled advance list and restore custody. -/
def advanceListReconstruction (law : Applicability)
    (advanceElectoralListLostOrSpoiled reconstructedFromPollBook bookReplacedAndBoxResealed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (advanceElectoralListLostOrSpoiled ∧ reconstructedFromPollBook ∧ bookReplacedAndBoxResealed)

/-- E-3.2, s. 201. Historical exception to §27 partisan-work prohibition during named interval. -/
def advanceOfficerPartisanException (law : Applicability)
    (deputyOrClerk intervalAfterSecondDayCustodyBeforeCount : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (deputyOrClerk ∧ intervalAfterSecondDayCustodyBeforeCount)

/-- E-3.2, s. 202. Advance count begins at 20:00 on polling day with specified actors and location. -/
def advanceCountProcess (law : Applicability)
    (after20OnPollingDay placeDeterminedByReturningOfficer deputyCountsWithClerk : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (after20OnPollingDay ∧ placeDeterminedByReturningOfficer ∧ deputyCountsWithClerk)

/-- E-3.2, s. 203. Detention-facility advance voting, counted in domicile division. -/
def inmateGeneralElectionVoting (law : Applicability)
    (generalElection onDetentionFacilityList votesAtFacilityAdvancePoll voteCountedInHomeDivision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (generalElection ∧ onDetentionFacilityList ∧ votesAtFacilityAdvancePoll ∧ voteCountedInHomeDivision)

/-- E-3.2, s. 204. Warden prepares and verifies inmate list and registration preference. -/
def detentionElectoralListPreparation (law : Applicability)
    (wardenListedEligibleInmates prescribedParticularsIncluded preferenceAndAccuracyChecked : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (wardenListedEligibleInmates ∧ prescribedParticularsIncluded ∧ preferenceAndAccuracyChecked)

/-- E-3.2, s. 205. Station establishment and appointments at detention facilities. -/
def detentionPollingStationsEstablished (law : Applicability)
    (returningOfficerForFacilityDivision cooperatesWithWarden neededStationsAndQualifiedOfficers : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (returningOfficerForFacilityDivision ∧ cooperatesWithWarden ∧ neededStationsAndQualifiedOfficers)

/-- E-3.2, s. 206. Authorized party can designate representative under cited rules. -/
def detentionPartyRepresentativeDesignation (law : Applicability)
    (authorizedParty designationUnder231To234 : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (authorizedParty ∧ designationUnder231To234)

/-- E-3.2, s. 207. Chief Electoral Officer prints Schedule E ballots and transmits ballots and list. -/
def detentionBallotAndListTransmission (law : Applicability)
    (ballotsPrintedPerScheduleE ballotsAndFacilityListToReturningOfficer : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (ballotsPrintedPerScheduleE ∧ ballotsAndFacilityListToReturningOfficer)

/-- E-3.2, s. 208. Specified sealed transfer of detention polling materials. -/
def detentionPollMaterialsDelivery (law : Applicability)
    (sealedAndInitialledBox materialsAndRecordsDeliveredToDeputy : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (sealedAndInitialledBox ∧ materialsAndRecordsDeliveredToDeputy)

/-- E-3.2, s. 209. Detention advance poll Monday preceding polling day, 10:00–20:00. -/
def detentionAdvancePollHours (law : Applicability)
    (mondayOfWeekBeforePoll : Prop)
    (openingHour closingHour : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (mondayOfWeekBeforePoll ∧ openingHour = 10 ∧ closingHour = 20)

/-- E-3.2, s. 210. Candidate list and authenticated ballot for admitted inmate. -/
def detentionBallotIssue (law : Applicability)
    (candidateListOfInmatesDivision ballotInitialledWithDivisionAndDetached issuedToAdmittedInmate : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidateListOfInmatesDivision ∧ ballotInitialledWithDivisionAndDetached ∧ issuedToAdmittedInmate)

/-- E-3.2, s. 211. Adapted advance close and special transfer destination. -/
def detentionCloseAndTransfer (law : Applicability)
    (section198ProcedureFollowed boxAndElectoralListEnvelopeToChiefElectoralOfficerOrDesignee : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (section198ProcedureFollowed ∧ boxAndElectoralListEnvelopeToChiefElectoralOfficerOrDesignee)

/-- E-3.2, s. 212. Stations and priority from last general election for deputy and poll clerk. -/
def detentionCountingAppointments (law : Applicability)
    (necessaryCountStations deputyRecommendedByTopParty clerkRecommendedBySecondParty : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (necessaryCountStations ∧ deputyRecommendedByTopParty ∧ clerkRecommendedBySecondParty)

/-- E-3.2, s. 213. Detention count timing, venue and roles. -/
def detentionCountProcess (law : Applicability)
    (from20OnPollingDay countAtChiefElectoralOfficerLocation deputyAndClerkAndPartyRepresentation : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (from20OnPollingDay ∧ countAtChiefElectoralOfficerLocation ∧ deputyAndClerkAndPartyRepresentation)

/-- E-3.2, s. 214. Division statements and segregated envelopes. -/
def detentionDivisionEnvelopeHandling (law : Applicability)
    (statementPerDivisionInPrescribedForm categoriesSeparatedPerDivision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (statementPerDivisionInPrescribedForm ∧ categoriesSeparatedPerDivision)

/-- E-3.2, s. 215. Count statements, division abstracts and box authentication. -/
def detentionCountStatements (law : Applicability)
    (statementPerStation abstractPerDivision boxSealedAndInitialled : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (statementPerStation ∧ abstractPerDivision ∧ boxSealedAndInitialled)

/-- E-3.2, s. 216. Prompt communication and copy of relevant division abstract. -/
def detentionCountResultDelivery (law : Applicability)
    (resultsImmediatelyCommunicated relevantAbstractSent : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (resultsImmediatelyCommunicated ∧ relevantAbstractSent)

/-- E-3.2, s. 217. Chief Electoral Officer may conclude qualifying warden agreements. -/
def wardenVotingAgreement (law : Applicability)
    (qualifiedHouseOfDetention agreementWithWarden facilitatesInmateVoting : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (qualifiedHouseOfDetention ∧ agreementWithWarden ∧ facilitatesInmateVoting)

/-- E-3.2, s. 218. Stations established and candidate notices by 12 days before. -/
def pollingStationPerSubdivision (law : Applicability)
    (oneStationPerSubdivision eachCandidateInformedByTwelfthDay : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (oneStationPerSubdivision ∧ eachCandidateInformedByTwelfthDay)

/-- E-3.2, s. 219. Ordinary grouping and classified split allowed for area or institutions. -/
def electoralPrecinctStationGrouping (law : Applicability)
    (groupedInOnePublicPlace statutoryAreaOrInstitutionException : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (groupedInOnePublicPlace ∨ statutoryAreaOrInstitutionException)

/-- E-3.2, s. 220. Qualifying institutions provide polling premises free. -/
def pollPremisesFreeUse (law : Applicability)
    (municipalitySchoolBoardOrCoveredEstablishment premisesAllowedFree : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (municipalitySchoolBoardOrCoveredEstablishment ∧ premisesAllowedFree)

/-- E-3.2, s. 221. Holiday for covered schools and leave to student electors. -/
def pollDaySchoolLeave (law : Applicability)
    (holidayForSchoolsInElectoralDivision studentElectorsGrantedLeaveByInstitutions : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (holidayForSchoolsInElectoralDivision ∧ studentElectorsGrantedLeaveByInstitutions)

/-- E-3.2, s. 222. Directives about arranging and identifying polling places. -/
def pollingPlaceArrangementDirectives (law : Applicability)
    (chiefElectoralOfficerDirective arrangementOrIdentificationOfPollingPlace : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (chiefElectoralOfficerDirective ∧ arrangementOrIdentificationOfPollingPlace)

/-- E-3.2, s. 223. Polling officer classes and elector status in division. -/
def pollingOfficerEligibility (law : Applicability)
    (deputyClerkOrInformationOrderOfficer electorOfDivision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (deputyClerkOrInformationOrderOfficer ∧ electorOfDivision)

/-- E-3.2, s. 224. Appointment at every polling place regardless of station count. -/
def informationOrderOfficerAppointment (law : Applicability)
    (placeWithOneOrSeveralPollingStations returningOfficerAppointsInformationOrderOfficer : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (placeWithOneOrSeveralPollingStations ∧ returningOfficerAppointsInformationOrderOfficer)

/-- E-3.2, s. 225. Ordinary appointment sources from prior election results. -/
def ordinaryPollOfficerRecommendations (law : Applicability)
    (deputyFromWinningPartyCandidateOrRenominatedIndependent clerkFromStatutoryRunnerUpSource : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (deputyFromWinningPartyCandidateOrRenominatedIndependent ∧ clerkFromStatutoryRunnerUpSource)

/-- E-3.2, s. 226. Alternate determination by Chief Electoral Officer when ordinary recommendation unavailable or altered. -/
def pollOfficerAlternativeRecommendation (law : Applicability)
    (enumeratedExceptionToOrdinaryRecommendations chiefElectoralOfficerUsesPrescribedCriteria : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (enumeratedExceptionToOrdinaryRecommendations ∧ chiefElectoralOfficerUsesPrescribedCriteria)

/-- E-3.2, s. 227. Recommendations must arrive by fourteenth day before polling. -/
def pollOfficerRecommendationDeadline (law : Applicability)
    (recommendationDaysBeforePoll : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (14 ≤ recommendationDaysBeforePoll)

/-- E-3.2, s. 228. Twelfth-day list posting and transmission with immediate changes. -/
def pollOfficerNamesPublication (law : Applicability)
    (postedAtOfficeAndSentTwelfthDay changesImmediatelyCommunicated : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (postedAtOfficeAndSentTwelfthDay ∧ changesImmediatelyCommunicated)

/-- E-3.2, s. 229. Deputy returning officer's main duties. -/
def deputyPollingDuties (law : Applicability)
    (arrangedPollingStation keptOrderAndSecretAccessibleVoting countedAndReported : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (arrangedPollingStation ∧ keptOrderAndSecretAccessibleVoting ∧ countedAndReported)

/-- E-3.2, s. 230. Poll clerk records conduct and assists deputy. -/
def pollClerkDuties (law : Applicability)
    (recordedPollConduct assistedDeputy : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (recordedPollConduct ∧ assistedDeputy)

/-- E-3.2, s. 231. Candidate designates representative by power of attorney before named officers. -/
def candidateRepresentationPowerOfAttorney (law : Applicability)
    (candidateDesignates mandateCoversNamedPollingOfficer : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (candidateDesignates ∧ mandateCoversNamedPollingOfficer)

/-- E-3.2, s. 232. Representative mandate for polling and counting, with signature and presentation. -/
def pollRepresentativeMandateValidity (law : Applicability)
    (signedByCandidateOrMandatary presentedToProperOfficer duringPollingOrCount : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (signedByCandidateOrMandatary ∧ presentedToProperOfficer ∧ duringPollingOrCount)

/-- E-3.2, s. 233. Candidate can assist and attend where representative authorized. -/
def candidateAccompaniesRepresentative (law : Applicability)
    (representativeAuthorizedAtPlace : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (representativeAuthorizedAtPlace)

/-- E-3.2, s. 234. Representative makes statutory secrecy oath. -/
def representativeSecrecyOath (law : Applicability)
    (prescribedOathNoDisclosure : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (prescribedOathNoDisclosure)

/-- E-3.2, s. 235. Mandate to collect list of persons already voted. -/
def pollVoterListCollectionMandate (law : Applicability)
    (personDesignatedPerPollingPlace onPollingDay powerOfAttorneyForListOfPersonsWhoVoted : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (personDesignatedPerPollingPlace ∧ onPollingDay ∧ powerOfAttorneyForListOfPersonsWhoVoted)

/-- E-3.2, s. 236. List collector mandate valid during poll only. -/
def pollVoterListMandateValidity (law : Applicability)
    (signedByCandidateOrMandatary presentedToProperOfficer duringPolling : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (signedByCandidateOrMandatary ∧ presentedToProperOfficer ∧ duringPolling)

/-- E-3.2, s. 237. Ballot printing follows statutory model and directives; printer restricts distribution. -/
def ordinaryBallotPrinting (law : Applicability)
    (scheduleFModel directivesFollowed printerRestrictsSupply : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (scheduleFModel ∧ directivesFollowed ∧ printerRestrictsSupply)

/-- E-3.2, s. 238. Paper provision and confidentiality duty for statutory security feature. -/
def ballotPaperSupplyConfidentiality (law : Applicability)
    (paperProvidedByChiefElectoralOfficer statutoryPaperFeaturePresent featureNotDisclosedByNamedActors : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (paperProvidedByChiefElectoralOfficer ∧ statutoryPaperFeaturePresent ∧ featureNotDisclosedByNamedActors)

/-- E-3.2, s. 239. Both producers meet regulatory standards. -/
def ballotProductionStandards (law : Applicability)
    (printerComplies paperMakerComplies : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (printerComplies ∧ paperMakerComplies)

/-- E-3.2, s. 240. Number correspondence and sequence. -/
def ballotIdentifiers (law : Applicability)
    (counterfoilAndStubWithSameReverseNumber consecutivelyNumbered : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (counterfoilAndStubWithSameReverseNumber ∧ consecutivelyNumbered)

/-- E-3.2, s. 241. Identification, group order and spelling from nominations. -/
def ballotCandidateIdentification (law : Applicability)
    (partyCandidatesThenOtherCandidates groupsAlphabetical nominationPaperSpelling requiredAffiliationsAndReverseParticulars : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (partyCandidatesThenOtherCandidates ∧ groupsAlphabetical ∧ nominationPaperSpelling ∧ requiredAffiliationsAndReverseParticulars)

/-- E-3.2, s. 242. Production standards, quantity and legal qualifications for ballot boxes. -/
def ballotBoxLegalRequirements (law : Applicability)
    (sufficientNumberPerDivision standardsMet durableUniformAndOfficialEmblem : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (sufficientNumberPerDivision ∧ standardsMet ∧ durableUniformAndOfficialEmblem)

/-- E-3.2, s. 243. Returning officer custody from writ through §290 notice. -/
def ballotBoxCustodyDuringElection (law : Applicability)
    (fromElectionOrderThroughSection290Notice returningOfficerHasCustody : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (fromElectionOrderThroughSection290Notice ∧ returningOfficerHasCustody)

/-- E-3.2, s. 244. Sealed day-before transfer and ballot ceiling. -/
def prePollMaterialsAndBallotCap (law : Applicability)
    (deliveredNoLaterThanPreviousDay boxSealedAndInitialled requiredRecordsDelivered : Prop)
    (listedElectors ballotPapers : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (deliveredNoLaterThanPreviousDay ∧ boxSealedAndInitialled ∧ requiredRecordsDelivered ∧ ballotPapers ≤ listedElectors + 25)

/-- E-3.2, s. 245. Named officers present one hour before opening. -/
def pollOfficersPreOpeningPresence (law : Applicability)
    (requiredOfficersPresent : Prop)
    (minutesBeforeOpening : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (requiredOfficersPresent ∧ 60 ≤ minutesBeforeOpening)

/-- E-3.2, s. 246. Deputy inspects materials with clerk under directives. -/
def prePollMaterialsInspection (law : Applicability)
    (clerkPresent deputyOpenedAndExaminedBox requirementsFollowed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (clerkPresent ∧ deputyOpenedAndExaminedBox ∧ requirementsFollowed)

/-- E-3.2, s. 247. Regulated identification of locations and officers. -/
def pollingIdentification (law : Applicability)
    (pollingPlacesAndOfficersIdentifiedUnderRegulation : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (pollingPlacesAndOfficersIdentifiedUnderRegulation)

/-- E-3.2, s. 248. Empty-box check, seal and visibility at opening. -/
def emptyBallotBoxAtOpening (law : Applicability)
    (officersCheckEmptyAtOpening sealedAndVisibleOnPollTable : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (officersCheckEmptyAtOpening ∧ sealedAndVisibleOnPollTable)

/-- E-3.2, s. 249. Ordinary poll 10:00–20:00. -/
def ordinaryPollHours (law : Applicability)
    (openingHour closingHour : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (openingHour = 10 ∧ closingHour = 20)

/-- E-3.2, s. 250. Candidates and mandataries can access named officers during poll. -/
def pollingOfficerAccessibility (law : Applicability)
    (duringPollingHours chiefAndReturningOfficerEasilyAccessibleToCandidatesAndMandataries : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (duringPollingHours ∧ chiefAndReturningOfficerEasilyAccessibleToCandidatesAndMandataries)

/-- E-3.2, s. 251. Voting leave four consecutive hours excluding meal period, without deduction or penalty. -/
def employeeVotingLeave (law : Applicability)
    (minutesConsecutiveExcludingMeals : Nat)
    (withinPollHours noWageDeductionOrPenalty : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (240 ≤ minutesConsecutiveExcludingMeals ∧ withinPollHours ∧ noWageDeductionOrPenalty)

/-- E-3.2, s. 252. Maximum one elector admitted at once. -/
def oneElectorAtStation (law : Applicability)
    (simultaneouslyAdmitted : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (simultaneouslyAdmitted ≤ 1)

/-- E-3.2, s. 253. Polling particulars to both officers including age and occupation if required. -/
def electorParticularsAtPoll (law : Applicability)
    (namesAndAddressGiven toDeputyAndClerk ageAndOccupationWhenRequired : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (namesAndAddressGiven ∧ toDeputyAndClerk ∧ ageAndOccupationWhenRequired)

/-- E-3.2, s. 254. Ordinary admission on list, matching particulars and no previous vote. -/
def ordinaryPollAdmission (law : Applicability)
    (notAlreadyVoted listedInSubdivision requiredParticularsMatch : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (notAlreadyVoted ∧ listedInSubdivision ∧ requiredParticularsMatch)

/-- E-3.2, s. 255. Marking, inspection, stub transfer and deposit. -/
def ordinaryBallotDepositProcedure (law : Applicability)
    (markedInBoothAndFolded initialsAvailableForInspection stubRemovedAndRemitted electorDepositedPaper : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (markedInBoothAndFolded ∧ initialsAvailableForInspection ∧ stubRemovedAndRemitted ∧ electorDepositedPaper)

/-- E-3.2, s. 256. Recognized symbols and supplied writing instrument. -/
def ordinaryBallotMarkingRule (law : Applicability)
    (crossOrXOrCheckOrLine penOrPencilAsSupplied : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (crossOrXOrCheckOrLine ∧ penOrPencilAsSupplied)

/-- E-3.2, s. 257. Clerk promptly notes vote on list. -/
def voterListMarking (law : Applicability)
    (electorVoted listMarkedPromptlyInReservedSpace : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (electorVoted ∧ listMarkedPromptlyInReservedSpace)

/-- E-3.2, s. 258. Mismatched initials trigger cancellation and record. -/
def mismatchedInitialCancellation (law : Applicability)
    (initialsNotDeputys cancelled enteredInPollBook : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (initialsNotDeputys ∧ cancelled ∧ enteredInPollBook)

/-- E-3.2, s. 259. Replace inadvertently marked/spoiled ballot and cancel original. -/
def spoiledBallotReplacement (law : Applicability)
    (inadvertentlyMarkedOrSpoiled cancelled replaced : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (inadvertentlyMarkedOrSpoiled ∧ cancelled ∧ replaced)

/-- E-3.2, s. 260. Sworn voter can receive qualifying assistance. -/
def assistedBallotMarking (law : Applicability)
    (swornInabilityDueToInfirmityOrIlliteracy qualifiedAssistanceRoute : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (swornInabilityDueToInfirmityOrIlliteracy ∧ qualifiedAssistanceRoute)

/-- E-3.2, s. 261. Template and candidate order/particulars for voter with visual impairment. -/
def accessibleTemplate (law : Applicability)
    (coveredVisuallyImpairedElector suppliedRegulatoryTemplate informedOfCandidatesAndParticulars : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (coveredVisuallyImpairedElector ∧ suppliedRegulatoryTemplate ∧ informedOfCandidatesAndParticulars)

/-- E-3.2, s. 262. Specified persons can demand oath before ballot. -/
def requestedVoterOath (law : Applicability)
    (beforeBallotIssue authorizedRequest prescribedOath : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (beforeBallotIssue ∧ authorizedRequest ∧ prescribedOath)

/-- E-3.2, s. 263. No ballot issued upon refusal. -/
def oathRefusalBarsBallot (law : Applicability)
    (refusesOath : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (refusesOath)

/-- E-3.2, s. 264. Admission even if another voted under elector's name, subject to oath. -/
def priorVoteInElectorNameException (law : Applicability)
    (anotherPersonVotedUnderName prescribedOathMade : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (anotherPersonVotedUnderName ∧ prescribedOathMade)

/-- E-3.2, s. 265. Listing discrepancy may be addressed by prescribed authorization with oath. -/
def pollListAuthorization (law : Applicability)
    (omittedFromStationListButOnRevisedList authorizationByReturningOfficerOrClerk presentedAndSworn : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (omittedFromStationListButOnRevisedList ∧ authorizationByReturningOfficerOrClerk ∧ presentedAndSworn)

/-- E-3.2, s. 266. Prohibits signs of political affiliation or support on premises. -/
def pollingPlacePartisanSignBar (law : Applicability)
    (onPollingStationPremises signalsAffiliationOrSupport : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (onPollingStationPremises ∧ signalsAffiliationOrSupport)

/-- E-3.2, s. 267. Justice-of-peace powers during functions. -/
def pollOfficerJusticeOfPeacePower (law : Applicability)
    (returningOfficerOrDeputy actingWithinFunctions : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (returningOfficerOrDeputy ∧ actingWithinFunctions)

/-- E-3.2, s. 268. Continue disrupted poll until total ten hours. -/
def disruptedPollContinues (law : Applicability)
    (lateOpeningIrresistibleForceOrBallotShortage : Prop)
    (totalPollingHours : Nat) : Prop :=
  law.verifiedHistoricalApplicability ∧ (lateOpeningIrresistibleForceOrBallotShortage ∧ totalPollingHours = 10)

/-- E-3.2, s. 269. Waiting electors may vote at closing before declaration of end. -/
def pollClosingElectorEligibility (law : Applicability)
    (onPremisesAtClose unableToVoteBeforeAppointedTime : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (onPremisesAtClose ∧ unableToVoteBeforeAppointedTime)

/-- E-3.2, s. 270. Counting after close in presence of entitled attendees. -/
def countStartAndAttendance (law : Applicability)
    (pollClosed deputyCountsWithClerk candidateAndRepresentativeAttendanceAllowed : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (pollClosed ∧ deputyCountsWithClerk ∧ candidateAndRepresentativeAttendanceAllowed)

/-- E-3.2, s. 271. Poll book counts and participant details before opening box. -/
def preOpenPollBookEntries (law : Applicability)
    (voterCount ballotCategoryCounts officersRepresentativesAndRemuneration : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (voterCount ∧ ballotCategoryCounts ∧ officersRepresentativesAndRemuneration)

/-- E-3.2, s. 272. Use prescribed compiling sheet. -/
def prescribedCompilingSheet (law : Applicability)
    (countUsedChiefElectoralOfficerCompilingSheet : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (countUsedChiefElectoralOfficerCompilingSheet)

/-- E-3.2, s. 273. Count individual ballots and let attendees inspect. -/
def individualBallotCounting (law : Applicability)
    (boxOpenedByDeputy ballotsTakenOneAtATime eachAttendeeAbleToExamine : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (boxOpenedByDeputy ∧ ballotsTakenOneAtATime ∧ eachAttendeeAbleToExamine)

/-- E-3.2, s. 274. Eight statutory rejection grounds including missing initials. -/
def ballotCountRejectionGrounds (law : Applicability)
    (notFurnished missingDeputysInitials unmarked multipleCandidates markedForNoncandidate outsideCircle fancifulOrInjurious identifiesElector : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (notFurnished ∨ missingDeputysInitials ∨ unmarked ∨ multipleCandidates ∨ markedForNoncandidate ∨ outsideCircle ∨ fancifulOrInjurious ∨ identifiesElector)

/-- E-3.2, s. 275. Stub or mark extending beyond circle alone not a rejection ground. -/
def ordinarySoleGroundCannotReject (law : Applicability)
    (soleUndetachedStubOrMarkExtendingBeyondCircle : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (soleUndetachedStubOrMarkExtendingBeyondCircle)

/-- E-3.2, s. 276. Immediate decision on objection, recorded with the decision. -/
def pollBallotObjectionHandling (law : Applicability)
    (objectionByCandidateOrRepresentative decidedImmediately recordedWithDecision : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (objectionByCandidateOrRepresentative ∧ decidedImmediately ∧ recordedWithDecision)

/-- E-3.2, s. 277. Schedule G statement and post-count envelope custody. -/
def pollCountEnvelopeHandling (law : Applicability)
    (scheduleGStatement preparedSeparatedAndSealedEnvelopes requiredInitialsAndBoxContents : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (scheduleGStatement ∧ preparedSeparatedAndSealedEnvelopes ∧ requiredInitialsAndBoxContents)

/-- E-3.2, s. 278. Schedule H results statement and required copies. -/
def statementOfVotesRequired (law : Applicability)
    (scheduleHStatement preparedAndCopyRemittedToEachRepresentativeAndReturningOfficer : Prop) : Prop :=
  law.verifiedHistoricalApplicability ∧ (scheduleHStatement ∧ preparedAndCopyRemittedToEachRepresentativeAndReturningOfficer)

end QuebecLaw.ElectionAct1984.Provisions191To285
