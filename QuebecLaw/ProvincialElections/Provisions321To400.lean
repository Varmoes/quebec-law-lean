namespace QuebecLaw.ProvincialElections.Provisions321To400

/-- Applicability of the archived rule to the facts is supplied separately. -/
def inApplicableEdition (editionVerified rule : Prop) : Prop :=
  editionVerified ∧ rule

/-- E-3.3, s. 179. Returning officer establishes division revision boards as needed. -/
def divisionBoardEstablishedAsNeeded (returningOfficerForDivision boardsNeeded : Prop) : Prop :=
  returningOfficerForDivision ∧ boardsNeeded

/-- E-3.3, s. 180. Main and additional board venues. -/
def ordinaryRevisionVenue (mainBoard mainOffice branchOffice otherVenueAuthorizedByChief : Prop) : Prop :=
  (mainBoard ∧ mainOffice) ∨ (¬ mainBoard ∧ (branchOffice ∨ otherVenueAuthorizedByChief))

/-- E-3.3, s. 181. Common timing and number of ordinary appointments. -/
def revisorAppointmentTiming (daysBeforePoll revisors : Nat) : Prop :=
  26 ≤ daysBeforePoll ∧ revisors = 3

/-- E-3.3, s. 187. Returning officer posts the list of appointed revisors at office. -/
def revisorRosterPosting (returningOfficerPostsAtOffice : Prop) : Prop :=
  returningOfficerPostsAtOffice

/-- E-3.3, s. 188. Teams consist of two revising officers. -/
def revisingOfficerTeamSize (officers : Nat) : Prop :=
  officers = 2

/-- E-3.3, s. 189. Secretary assists revision board in its work. -/
def secretaryRole (boardSecretary assistsBoard : Prop) : Prop :=
  boardSecretary ∧ assistsBoard

/-- E-3.3, s. 190. Information-gathering on board request. -/
def revisingOfficersGatherInformation (requestedByBoard informationRelevantToDecision : Prop) : Prop :=
  requestedByBoard ∧ informationRelevantToDecision

/-- E-3.3, s. 191. Prohibition of individual action by revising officers. -/
def revisingOfficersMayNotActAlone (actingAsRevisingOfficer worksIndividually : Prop) : Prop :=
  actingAsRevisingOfficer ∧ worksIndividually

/-- E-3.3, s. 192. Pre-start delivery of directives and electoral list information. -/
def revisorMaterialsDelivery (beforeStartDay sendsChiefDirectives sendsNeededElectorList : Prop) : Prop :=
  beforeStartDay ∧ sendsChiefDirectives ∧ sendsNeededElectorList

/-- E-3.3, s. 193. Filing during statutory ordinary revision dates and no later than the fourteenth day before polling. -/
def ordinaryRevisionRequestTiming (daysBeforePoll : Nat) : Prop :=
  14 ≤ daysBeforePoll ∧ daysBeforePoll ≤ 21

/-- E-3.3, s. 194. Mobile revision dates. -/
def mobileRevisionSittingDates (daysBeforePoll : Nat) : Prop :=
  4 ≤ daysBeforePoll ∧ daysBeforePoll ≤ 21

/-- E-3.3, s. 195. Chair may extend hours after consultation if volume warrants. -/
def revisionHoursMayBeExtended (chairConsultedReturningOfficer numberOfRequestsWarrants : Prop) : Prop :=
  chairConsultedReturningOfficer ∧ numberOfRequestsWarrants

/-- E-3.3, s. 196. Two-revisor quorum. -/
def revisionBoardQuorum (presentRevisors : Nat) : Prop :=
  2 ≤ presentRevisors

/-- E-3.3, s. 196.1. Covered facility must facilitate electors’ access to assigned mobile board. -/
def facilityAccessDuty (personInChargeOfSection135_1Place assignedMobileBoard : Prop) : Prop :=
  personInChargeOfSection135_1Place ∧ assignedMobileBoard

/-- E-3.3, s. 197. Limits personal data in notices sent to each address. -/
def electorNoticeExcludesBirthDateAndSex (containsBirthDate containsSex : Prop) : Prop :=
  ¬ containsBirthDate ∧ ¬ containsSex

/-- E-3.3, s. 198. Inform elector to request revision before competent board. -/
def postOrderRevisionDirection (electorRequestedChangeToPermanentList afterElectionOrder : Prop) : Prop :=
  electorRequestedChangeToPermanentList ∧ afterElectionOrder

/-- E-3.3, s. 199. Elector must apply to register where domiciled on statutory reference day. -/
def registrationNeededToVote (wantsToVote notRegisteredWhereDomiciledOnDay14 : Prop) : Prop :=
  wantsToVote ∧ notRegisteredWhereDomiciledOnDay14

/-- E-3.3, s. 200. Elector applies to transfer wrong subdivision registration. -/
def registrationTransferRequired (wantsToVote knownRegistrationInWrongSubdivisionOnDay14 : Prop) : Prop :=
  wantsToVote ∧ knownRegistrationInWrongSubdivisionOnDay14

/-- E-3.3, s. 201. Elector discovering personal error must request correction. -/
def correctionRequestRequired (electorFoundErrorConcerningSelf : Prop) : Prop :=
  electorFoundErrorConcerningSelf

/-- E-3.3, s. 202. Person must request removal if improperly registered. -/
def removalRequestRequired (personFoundImproperSelfRegistration : Prop) : Prop :=
  personFoundImproperSelfRegistration

/-- E-3.3, s. 203. Elector may request removal. -/
def voluntaryRemoval (electorDoesNotWishToBeListed : Prop) : Prop :=
  electorDoesNotWishToBeListed

/-- E-3.3, s. 204. Representative applicant classes. -/
def authorizedProxyApplicant (proxyIsElector spouse relative livesWithElector : Prop) : Prop :=
  proxyIsElector ∧ (spouse ∨ relative ∨ livesWithElector)

/-- E-3.3, s. 205. Third-party removal request for local subdivision supported by declaration. -/
def thirdPartyRemovalRequest (localSubdivision believedRegistrantIneligible reasonsDeclared : Prop) : Prop :=
  localSubdivision ∧ believedRegistrantIneligible ∧ reasonsDeclared

/-- E-3.3, s. 206. Prescribed form and declaration of accuracy. -/
def revisionRequestForm (prescribedForm declarationAttestsFacts : Prop) : Prop :=
  prescribedForm ∧ declarationAttestsFacts

/-- E-3.3, s. 207. Immediate notice when elector or applicant absent during decision. -/
def decisionNoticeAfterAbsence (electorAbsent applicantAbsent : Prop) : Prop :=
  electorAbsent ∨ applicantAbsent

/-- E-3.3, s. 208. Correction of erroneous domicile matching by Chief Electoral Officer or requested board. -/
def subdivisionMismatchCorrection (domicileAddressMatchedToWrongSubdivision chiefActsOrRequestsBoard : Prop) : Prop :=
  domicileAddressMatchedToWrongSubdivision ∧ chiefActsOrRequestsBoard

/-- E-3.3, s. 209. Board or authorized revisor may inquire and summon. -/
def revisionInquiryAuthority (isBoard revisorAuthorizedByBoard : Prop) : Prop :=
  isBoard ∨ revisorAuthorizedByBoard

/-- E-3.3, s. 210. Written notice gate and statutory exceptions before removal or refusal. -/
def preRemovalWrittenNoticeRequired (proposedRemovalOrRefusal personPresent sameAddressSection205Request qualifyingDisqualificationOrDeathEstablished section211Applies : Prop) : Prop :=
  proposedRemovalOrRefusal ∧ ¬ (personPresent ∨ sameAddressSection205Request ∨ qualifyingDisqualificationOrDeathEstablished ∨ section211Applies)

/-- E-3.3, s. 211. Written-notice exception when person confirms nonqualification in meeting with revising officers. -/
def confirmedIneligibilityNoticeException (officersMetPerson personConfirmedNotQualified : Prop) : Prop :=
  officersMetPerson ∧ personConfirmedNotQualified

/-- E-3.3, s. 212. Right to assistance of counsel for subject or summoned witness. -/
def rightToCounselInRevision (personSubjectToRequest summonedWitness : Prop) : Prop :=
  personSubjectToRequest ∨ summonedWitness

/-- E-3.3, s. 213. Remove existing listing before registering elector again. -/
def registrationDeduplication (registrationAlreadyExists removedFirst : Prop) : Prop :=
  registrationAlreadyExists → removedFirst

/-- E-3.3, s. 214. Transfer required if removal proceeding reveals entitlement elsewhere. -/
def transferOnRemovalRequest (examinesRemovalRequest entitledToOtherSubdivision : Prop) : Prop :=
  examinesRemovalRequest ∧ entitledToOtherSubdivision

/-- E-3.3, s. 215. Person bears burden when board determines citizenship. -/
def citizenshipProofBurden (boardMustDetermineCanadianCitizenship : Prop) : Prop :=
  boardMustDetermineCanadianCitizenship

/-- E-3.3, s. 216. Review or revocation gate for earlier refusal or removal. -/
def revisionOfRefusalOrRemoval (priorRemovalOrRegistrationRefusal materialNewFact sufficientReasonUnableToMakeObservations : Prop) : Prop :=
  priorRemovalOrRegistrationRefusal ∧ (materialNewFact ∨ sufficientReasonUnableToMakeObservations)

/-- E-3.3, s. 217. Designated person incorporates ordinary revisions into list. -/
def incorporateOrdinaryRevisions (personDesignatedByReturningOfficer changesFromOrdinaryRevision : Prop) : Prop :=
  personDesignatedByReturningOfficer ∧ changesFromOrdinaryRevision

/-- E-3.3, s. 218. Deliver revised list by ninth day and show changes. -/
def ordinaryRevisedListToCandidates (daysBeforePoll : Nat) (listShowsRevisionChanges : Prop) : Prop :=
  9 ≤ daysBeforePoll ∧ listShowsRevisionChanges

/-- E-3.3, s. 219. Information is non-public despite A-2.1 §53(2). -/
def revisionInformationNonPublic (personalInformationOfSubject qualifyingRevisionRequest : Prop) : Prop :=
  personalInformationOfSubject ∧ qualifyingRevisionRequest

/-- E-3.3, s. 220. Main and additional special board venues. -/
def specialRevisionVenue (mainSpecialBoard mainOffice branchOffice otherVenueChosenByReturningOfficer : Prop) : Prop :=
  (mainSpecialBoard ∧ mainOffice) ∨ (¬ mainSpecialBoard ∧ (branchOffice ∨ otherVenueChosenByReturningOfficer))

/-- E-3.3, s. 221. Special board may be assisted by two revising officers appointed by returning officer. -/
def specialRevisionOfficerTeam (officers : Nat) : Prop :=
  officers = 2

/-- E-3.3, s. 222. Special revision dates and 2 p.m. cutoff on fourth day. -/
def specialRequestTiming (daysBeforePoll minuteOfDay : Nat) : Prop :=
  (4 < daysBeforePoll ∧ daysBeforePoll ≤ 13) ∨ (daysBeforePoll = 4 ∧ minuteOfDay ≤ 840)

/-- E-3.3, s. 223. Only elector concerned may apply except removal of deceased elector. -/
def specialRevisionApplicant (electorConcerned removalRequestForDeceasedElector : Prop) : Prop :=
  electorConcerned ∨ removalRequestForDeceasedElector

/-- E-3.3, s. 224. No special registration application after specified refusal or removal, subject to §216. -/
def specialReregistrationBar (priorOrdinaryOrMobileRefusalOrRemoval section216AllowsReview : Prop) : Prop :=
  priorOrdinaryOrMobileRefusalOrRemoval ∧ ¬ section216AllowsReview

/-- E-3.3, s. 225. Specially registered elector cannot vote at advance poll. -/
def specialRegistrationBarsAdvanceVoting (registeredBySpecialBoard : Prop) : Prop :=
  registeredBySpecialBoard

/-- E-3.3, s. 226. Designated person incorporates special board changes. -/
def incorporateSpecialRevisions (personDesignatedByReturningOfficer specialBoardChanges : Prop) : Prop :=
  personDesignatedByReturningOfficer ∧ specialBoardChanges

/-- E-3.3, s. 227. Revised list to candidates by third day. -/
def specialRevisedListToCandidates (daysBeforePoll : Nat) : Prop :=
  3 ≤ daysBeforePoll

/-- E-3.3, s. 228. Incorporates ordinary procedures subject to contrary provision. -/
def ordinaryProcedureAppliesToSpecialBoard (withinSubdivision2Or3 contraryProvision : Prop) : Prop :=
  withinSubdivision2Or3 ∧ ¬ contraryProvision

/-- E-3.3, s. 229. Chief Electoral Officer’s board receives eligible outside-Québec revision requests. -/
def outsideQuebecBoardMandate (electorHasRightToVoteOutsideQuebec : Prop) : Prop :=
  electorHasRightToVoteOutsideQuebec

/-- E-3.3, s. 230. No revising-officer team assigned to outside-Québec board. -/
def outsideQuebecNoRevisingOfficerTeam (isOutsideQuebecBoard teamAssigned : Prop) : Prop :=
  isOutsideQuebecBoard ∧ ¬ teamAssigned

/-- E-3.3, s. 231. Removal request deadline within outside-Québec board sitting period. -/
def outsideQuebecRemovalRequestTiming (daysBeforePoll : Nat) : Prop :=
  14 ≤ daysBeforePoll ∧ daysBeforePoll ≤ 21

end QuebecLaw.ProvincialElections.Provisions321To400
