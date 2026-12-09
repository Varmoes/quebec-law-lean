namespace QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistGovernance

/-- Evidence of historical applicability, including any verified savings after the publisher notice. -/
structure VerifiedHistoricalApplicability where
  relevantDate : Nat
  archivedVersionApplies : Prop
  versionEvidence : archivedVersionApplies
  verifiedSavingsApplies : Prop
  temporalEvidence : relevantDate < 20261102 ∨ verifiedSavingsApplies

inductive Region where
  | east | west

/-- Section 1. Five regulatory subject groups. -/
def governanceRegulationScope
    (_ : VerifiedHistoricalApplicability) (boardConstitution elections terms assemblies
    electedDirectorCompensation : Prop) : Prop :=
  boardConstitution ∨ elections ∨ terms ∨ assemblies ∨ electedDirectorCompensation

/-- Section 2. Secretary oversight and board-designated replacement. -/
def electionAdministrationComplies
    (_ : VerifiedHistoricalApplicability) (secretaryOversees secretaryUnable
    boardDesigneeSubstitutes : Prop) : Prop :=
  (¬ secretaryUnable → secretaryOversees) ∧ (secretaryUnable → boardDesigneeSubstitutes)

/-- Section 3. Impartiality, no electoral commentary and required oath. -/
def electionOfficialsConductComplies
    (_ : VerifiedHistoricalApplicability) (impartial avoidsElectionComment
    swornDiscretionAndImpartialityUnderBoardForm : Prop) : Prop :=
  impartial ∧ avoidsElectionComment ∧ swornDiscretionAndImpartialityUnderBoardForm

/-- Section 4. Automatic rollover to following working day. -/
def dateDeferralRequired
    (_ : VerifiedHistoricalApplicability) (holidayUnderCCP saturday : Prop) : Prop :=
  holidayUnderCCP ∨ saturday

/-- Section 5. Board totals include president, with distinction by election route. -/
def boardSeatCount
    (_ : VerifiedHistoricalApplicability) (presidentElectedByUniversalSuffrage : Bool) : Nat :=
  if presidentElectedByUniversalSuffrage then 9 else 8

/-- Section 6. Three-year terms for president and other elected directors. -/
def electedTermYears
    (_ : VerifiedHistoricalApplicability) : Nat :=
  3

/-- Section 7. Exact territorial grouping and east and west seats, including west adjustment. -/
def regionalDirectorSeats
    (_ : VerifiedHistoricalApplicability) (region : Region)
    (presidentElectedByUniversalSuffrage : Bool) : Nat :=
  match region with
  | .east => 1
  | .west => if presidentElectedByUniversalSuffrage then 4 else 5

/-- Section 8. Ordinary poll closure at 16:00 on first Thursday in June, subject to section 4. -/
def pollClosingComplies
    (_ : VerifiedHistoricalApplicability) (firstThursdayOfJune : Prop) (hour minute : Nat) :
    Prop :=
  firstThursdayOfJune ∧ hour = 16 ∧ minute = 0

/-- Section 9. Election date equals count date for relevant seats. -/
def electionDateIsCountDate
    (_ : VerifiedHistoricalApplicability) (directorOrUniversalPresidentElection datesCoincide :
    Prop) : Prop :=
  directorOrUniversalPresidentElection → datesCoincide

/-- Section 10. At least one year prior board service for president. -/
def presidentialPriorServiceMet
    (_ : VerifiedHistoricalApplicability) (orderMember : Prop) (directorYears : Nat) : Prop :=
  orderMember ∧ 1 ≤ directorYears

/-- Section 11. One-year association and five-year sanctions grounds, with incarceration or sanction endpoint where prescribed. -/
def candidateIneligible
    (_ : VerifiedHistoricalApplicability) (coveredAdvocacyRoleInPrecedingYear
    coveredDisciplineOrConvictionOrMandateRevocationInApplicableFiveYearWindow : Prop) : Prop :=
  coveredAdvocacyRoleInPrecedingYear ∨
    coveredDisciplineOrConvictionOrMandateRevocationInApplicableFiveYearWindow

/-- Section 12. Notice and form within 45–60 days before close, with universal or regional recipients and website option. -/
def nominationNoticeComplies
    (_ : VerifiedHistoricalApplicability) (properElectorate sentOrWebsiteWithAccessDirections
    requiredContentsAndForm : Prop) (daysBeforeClose : Nat) : Prop :=
  properElectorate ∧ sentOrWebsiteWithAccessDirections ∧ requiredContentsAndForm ∧ 45 ≤
    daysBeforeClose ∧ daysBeforeClose ≤ 60

/-- Section 13. Photo, statement, CV and links restrictions with distinct filing and dimension rules. -/
def nominationPackageComplies
    (_ : VerifiedHistoricalApplicability) (recentPhoto publicProtectionMotivationAndObjectives
    cvRequiredContents noWebsiteOrSocialLinks : Prop) (statementWords cvPages : Nat) : Prop :=
  recentPhoto ∧ publicProtectionMotivationAndObjectives ∧ cvRequiredContents ∧
    noWebsiteOrSocialLinks ∧ statementWords ≤ 500 ∧ cvPages ≤ 2

/-- Section 14. Signing multiple forms removes signature from all. -/
def nominationSignatureMayStand
    (_ : VerifiedHistoricalApplicability) (nominationFormsSigned : Nat) : Prop :=
  nominationFormsSigned = 1

/-- Section 15. Acknowledgment and possible request for correction; secretary refuses where defects persist. -/
def nominationAcknowledgmentComplies
    (_ : VerifiedHistoricalApplicability) (correctForm complete accurate eligible
    acknowledgmentSent : Prop) : Prop :=
  correctForm ∧ complete ∧ accurate ∧ eligible ∧ acknowledgmentSent

/-- Section 16. Accurate information, timely responses and prohibited inducements. -/
def candidateConductComplies
    (_ : VerifiedHistoricalApplicability) (informationAccurate repliesInTime
    didNotGiveOrReceiveCandidacyBenefits : Prop) : Prop :=
  informationAccurate ∧ repliesInTime ∧ didNotGiveOrReceiveCandidacyBenefits

/-- Section 17. Board determines correspondence or technological vote. -/
def votingMethodPermitted
    (_ : VerifiedHistoricalApplicability) (chosenByBoard mailOrElectronicMethod : Prop) : Prop
    :=
  chosenByBoard ∧ mailOrElectronicMethod

/-- Section 18. Voter information at least 15 days before close and website option for specified material. -/
def voterPackageComplies
    (_ : VerifiedHistoricalApplicability) (professionalCodeMaterials candidateForms
    votingInstructionsAndDeadline sentOrWebsiteWithAccessDirections : Prop) (daysBeforeClose :
    Nat) : Prop :=
  professionalCodeMaterials ∧ candidateForms ∧ votingInstructionsAndDeadline ∧
    sentOrWebsiteWithAccessDirections ∧ 15 ≤ daysBeforeClose

/-- Section 19. Mandatory ballot contents for presidency and director positions. -/
def ballotContentsComply
    (_ : VerifiedHistoricalApplicability) (orderNameAndSymbol year presidentialElection
    otherDirectorElection alphabeticalCandidateNames regionAndSeats : Prop) : Prop :=
  orderNameAndSymbol ∧ year ∧ ((presidentialElection ∨ otherDirectorElection) →
    alphabeticalCandidateNames) ∧ (otherDirectorElection → regionAndSeats)

/-- Section 20. Secretary declares highest-vote candidates after count. -/
def resultDeclarationComplies
    (_ : VerifiedHistoricalApplicability) (directorWinnersHighestRegionalVotes
    universalPresidentialElection presidentWinnerHighestVotes : Prop) : Prop :=
  directorWinnersHighestRegionalVotes ∧ (universalPresidentialElection →
    presidentWinnerHighestVotes)

/-- Section 21. Secrecy, integrity, 90-day minimum, final judgment where applicable and secure destruction. -/
def voteRecordsRetentionComplies
    (_ : VerifiedHistoricalApplicability) (secrecyAndIntegrity
    preservedUntilChallengeFinalIfApplicable securelyDisposedAfterwards : Prop) (daysRetained :
    Nat) : Prop :=
  secrecyAndIntegrity ∧ 90 ≤ daysRetained ∧ preservedUntilChallengeFinalIfApplicable ∧
    securelyDisposedAfterwards

/-- Section 22. Board-appointed eligible scrutineer. -/
def scrutineerEligible
    (_ : VerifiedHistoricalApplicability) (boardDesignated orderMember notDirectorOrEmployee :
    Prop) : Prop :=
  boardDesignated ∧ orderMember ∧ notDirectorOrEmployee

/-- Section 23. New ballot or envelope on written attestation. -/
def mailBallotReplacementRequired
    (_ : VerifiedHistoricalApplicability) (writtenAttestation itemAlteredLostOrNotReceived :
    Prop) : Prop :=
  writtenAttestation ∧ itemAlteredLostOrNotReceived

/-- Section 24. Delayed count requires seals and scrutineer attendance right. -/
def mailBallotBoxSealingComplies
    (_ : VerifiedHistoricalApplicability) (countDelayed sealedAtClose scrutineersAllowedToAttend
    : Prop) : Prop :=
  countDelayed → sealedAtClose ∧ scrutineersAllowedToAttend

/-- Section 25. Secretary counts within ten days at authorized place. -/
def mailBallotCountComplies
    (_ : VerifiedHistoricalApplicability) (secretaryCounts authorizedLocation
    candidatesOrRepresentativesMayAttend : Prop) (daysAfterClose : Nat) : Prop :=
  secretaryCounts ∧ authorizedLocation ∧ candidatesOrRepresentativesMayAttend ∧ daysAfterClose ≤
    10

/-- Section 26. Finality of secretary's ballot or envelope decision. -/
def mailBallotRulingFinal
    (_ : VerifiedHistoricalApplicability) (secretaryBallotValidityOrEnvelopeRejectionDecision :
    Prop) : Prop :=
  secretaryBallotValidityOrEnvelopeRejectionDecision

/-- Section 27. Segregation of valid/rejected/unused ballots and all envelopes, seals and initials. -/
def mailBallotCustodyComplies
    (_ : VerifiedHistoricalApplicability) (materialsSeparatelyPackaged sealed
    secretaryAndScrutineersInitialledSeals : Prop) : Prop :=
  materialsSeparatelyPackaged ∧ sealed ∧ secretaryAndScrutineersInitialledSeals

/-- Section 28. Reporting and distribution after count. -/
def mailElectionResultsComply
    (_ : VerifiedHistoricalApplicability) (reportPrepared copiesToCandidates
    distributedToMembers filedAtFollowingAssemblyAndBoardMeeting : Prop) : Prop :=
  reportPrepared ∧ copiesToCandidates ∧ distributedToMembers ∧
    filedAtFollowingAssemblyAndBoardMeeting

/-- Section 29. Access through Order website. -/
def electronicVoteAccessComplies
    (_ : VerifiedHistoricalApplicability) (systemAccessibleFromOrderWebsite : Prop) : Prop :=
  systemAccessibleFromOrderWebsite

/-- Section 30. Notice and credentials at least 15 days in advance and reissue on written attestation. -/
def electronicVoterNoticeComplies
    (_ : VerifiedHistoricalApplicability) (eligibleRegionalVoter
    requiredCredentialsAndDocumentsSent writtenLossOrNonreceiptAttestation replacementsSent :
    Prop) (daysBeforeClose : Nat) : Prop :=
  eligibleRegionalVoter → requiredCredentialsAndDocumentsSent ∧ 15 ≤ daysBeforeClose ∧
    (writtenLossOrNonreceiptAttestation → replacementsSent)

/-- Section 31. Independent, conflict-free, certified and experienced expert. -/
def electronicElectionExpertEligibility
    (_ : VerifiedHistoricalApplicability) (atLeastOneIndependentExpert noConflict certified
    relevantExperience : Prop) : Prop :=
  atLeastOneIndependentExpert ∧ noConflict ∧ certified ∧ relevantExperience

/-- Section 32. High-level expert duties for assurances, oversight and authorized access management. -/
def electronicElectionExpertMandateComplies
    (_ : VerifiedHistoricalApplicability) (securityAndSecrecyAndIntegrityAssured
    electionAndPostElectionOverseen serverAccessManaged : Prop) : Prop :=
  securityAndSecrecyAndIntegrityAssured ∧ electionAndPostElectionOverseen ∧ serverAccessManaged

/-- Section 33. Pre-opening expert report and required findings, with topic categories separately modeled. -/
def electronicElectionReadinessReportComplies
    (_ : VerifiedHistoricalApplicability) (beforeOpening providedToSecretary
    statutoryAssessmentTopics confirmedComplianceAndReadiness : Prop) : Prop :=
  beforeOpening ∧ providedToSecretary ∧ statutoryAssessmentTopics ∧
    confirmedComplianceAndReadiness

/-- Section 34. Auditability and voter-ballot unlinkability. -/
def electronicElectionAuditAndAnonymityComply
    (_ : VerifiedHistoricalApplicability) (actionsTraceable noVoterBallotLinkThroughoutAndAfter
    : Prop) : Prop :=
  actionsTraceable ∧ noVoterBallotLinkThroughoutAndAfter

/-- Section 35. Pre-opening lists and control for subsequent modification detection. -/
def electronicElectionInitialControlComplies
    (_ : VerifiedHistoricalApplicability) (updatedCandidateAndElectorListsGivenBeforeOpening
    independentChangeDetectionControl : Prop) : Prop :=
  updatedCandidateAndElectorListsGivenBeforeOpening ∧ independentChangeDetectionControl

/-- Section 36. Access requires issued credentials and eligibility verification. -/
def electronicBallotAccessAvailable
    (_ : VerifiedHistoricalApplicability) (validIssuedCredential verifiedElectorStatus : Prop) :
    Prop :=
  validIssuedCredential ∧ verifiedElectorStatus

/-- Section 37. Submission, recorded vote, confirmation and participation update. -/
def electronicVoteRecordingComplies
    (_ : VerifiedHistoricalApplicability) (choiceFromEligibleCandidates depositedAfterSubmission
    confirmationProvided voterListUpdatedOnConfirmation : Prop) : Prop :=
  choiceFromEligibleCandidates ∧ depositedAfterSubmission ∧ confirmationProvided ∧
    voterListUpdatedOnConfirmation

/-- Section 38. Reliable anonymous participation statistics with no impact. -/
def electronicStatisticsComply
    (_ : VerifiedHistoricalApplicability) (trustedStatisticsAvailableOnSecretaryRequest
    includeParticipationAndVoterCount preserveAnonymity noEffectOnElection : Prop) : Prop :=
  trustedStatisticsAvailableOnSecretaryRequest ∧ includeParticipationAndVoterCount ∧
    preserveAnonymity ∧ noEffectOnElection

/-- Section 39. Telephone help during normal business hours throughout poll. -/
def electronicVoterAssistanceComplies
    (_ : VerifiedHistoricalApplicability) (telephoneHelpAvailableNormalOfficeHoursThroughoutPoll
    : Prop) : Prop :=
  telephoneHelpAvailableNormalOfficeHoursThroughoutPoll

/-- Section 40. Immediate expert report, final determination and register. -/
def electronicIrregularityProcedureComplies
    (_ : VerifiedHistoricalApplicability) (irregularityDetected
    expertReportsImmediatelyAndAssessesImpact secretaryMakesFinalValidityDecision
    logsIrregularityAndTreatment : Prop) : Prop :=
  irregularityDetected → expertReportsImmediatelyAndAssessesImpact ∧
    secretaryMakesFinalValidityDecision ∧ logsIrregularityAndTreatment

/-- Section 41. Immediate closing controls safeguard system and voting list. -/
def electronicElectionClosingControlComplies
    (_ : VerifiedHistoricalApplicability)
    (immediateControlPreventsLaterChangesToSystemAndVoterList : Prop) : Prop :=
  immediateControlPreventsLaterChangesToSystemAndVoterList

/-- Section 42. Count in ten days with at least three designated witnesses. -/
def electronicVoteCountComplies
    (_ : VerifiedHistoricalApplicability) (secretaryAndExpert authorizedPlace
    witnessesBoardDesignated : Prop) (daysAfterClose witnessCount : Nat) : Prop :=
  secretaryAndExpert ∧ authorizedPlace ∧ witnessesBoardDesignated ∧ daysAfterClose ≤ 10 ∧ 3 ≤
    witnessCount

/-- Section 43. Results, witnesses, required findings and archives, with findings separately modeled. -/
def electronicResultsReportComplies
    (_ : VerifiedHistoricalApplicability) (expertPresentedResults candidateCopies
    attendanceOpportunity writtenReportCountersigned requiredFindings evidencedArchiving : Prop)
    : Prop :=
  expertPresentedResults ∧ candidateCopies ∧ attendanceOpportunity ∧ writtenReportCountersigned
    ∧ requiredFindings ∧ evidencedArchiving

/-- Section 44. Board election at meeting following director election with five-day notice. -/
def boardPresidentialElectionComplies
    (_ : VerifiedHistoricalApplicability) (outgoingTermExpiresThisYear
    nextBoardMeetingAfterDirectorElection writtenConvocation secretaryPresides : Prop)
    (advanceDays : Nat) : Prop :=
  outgoingTermExpiresThisYear ∧ nextBoardMeetingAfterDirectorElection ∧ writtenConvocation ∧
    secretaryPresides ∧ 5 ≤ advanceDays

/-- Section 45. Board candidate states objectives and must submit by 16:00 on third preceding day. -/
def boardPresidentialCandidacyComplies
    (_ : VerifiedHistoricalApplicability) (candidateDirector submittedWrittenObjectives
    deadlineMet distributedToBoard : Prop) : Prop :=
  candidateDirector ∧ submittedWrittenObjectives ∧ deadlineMet ∧ distributedToBoard

/-- Section 46. Secretary declares sole candidate elected. -/
def unopposedPresidentDeclared
    (_ : VerifiedHistoricalApplicability) (candidateCount : Nat) : Prop :=
  candidateCount = 1

/-- Section 47. Secret ballot and prior objectives, with second-round elimination and tie draw. -/
def contestedBoardElectionComplies
    (_ : VerifiedHistoricalApplicability) (candidateObjectivesPresented secretVote
    firstRoundMajority secondRoundLowestEliminated secondRoundTied lotteryDeterminesWinner :
    Prop) : Prop :=
  candidateObjectivesPresented ∧ secretVote ∧ (¬ firstRoundMajority →
    secondRoundLowestEliminated ∧ (secondRoundTied → lotteryDeterminesWinner))

/-- Section 48. Taking office by election route including unopposed candidates. -/
def takingOfficeComplies
    (_ : VerifiedHistoricalApplicability) (electedPresidentByBoard takesOfficeAtMeetingClose
    takesOfficeAtNextMeeting : Prop) : Prop :=
  (electedPresidentByBoard → takesOfficeAtMeetingClose) ∧ (¬ electedPresidentByBoard →
    takesOfficeAtNextMeeting)

/-- Section 49. Quorum of 15. -/
def generalMeetingQuorum
    (_ : VerifiedHistoricalApplicability) (membersPresent : Nat) : Prop :=
  15 ≤ membersPresent

/-- Section 50. Thirty-day annual notice with logistics and draft agenda. -/
def annualGeneralMeetingNoticeComplies
    (_ : VerifiedHistoricalApplicability) (secretarySentToMembers dateTimePlaceAndDraftAgenda :
    Prop) (advanceDays : Nat) : Prop :=
  secretarySentToMembers ∧ dateTimePlaceAndDraftAgenda ∧ 30 ≤ advanceDays

/-- Section 51. Allowance for elected directors besides president, with board-set value and possible duration and attendance adjustments. -/
def attendanceAllowanceRequired
    (_ : VerifiedHistoricalApplicability) (electedDirector notPresident
    qualifyingBoardCommitteeOrTrainingAttendance : Prop) : Prop :=
  electedDirector ∧ notPresident ∧ qualifyingBoardCommitteeOrTrainingAttendance

/-- Section 52. Board-set travel allowance beyond 50 km from meeting site. -/
def travelAllowanceRequired
    (_ : VerifiedHistoricalApplicability) (electedDirector qualifyingSessionOrMeeting : Prop)
    (distanceKilometres : Nat) : Prop :=
  electedDirector ∧ qualifyingSessionOrMeeting ∧ 50 < distanceKilometres

/-- Section 53. Reasonable annual compensation segregated into direct and indirect pay. -/
def presidentPayComplies
    (_ : VerifiedHistoricalApplicability) (annual reasonableGivenWorkload
    boardSetsAndSeparatesDirectAndIndirectPay : Prop) : Prop :=
  annual ∧ reasonableGivenWorkload ∧ boardSetsAndSeparatesDirectAndIndirectPay

/-- Section 54. Head office location. -/
def headOfficeComplies
    (_ : VerifiedHistoricalApplicability) (insideMontrealMetropolitanCommunity : Prop) : Prop :=
  insideMontrealMetropolitanCommunity

/-- Section 55. Directors elected before January 17, 2020 serve out terms. -/
def priorIncumbentContinues
    (_ : VerifiedHistoricalApplicability) (electedBeforeCommencement termNotEnded : Prop) : Prop
    :=
  electedBeforeCommencement ∧ termNotEnded

/-- Section 56. Replaces three predecessor regulations. -/
def priorRegulationReplaced
    (_ : VerifiedHistoricalApplicability) (isRegulation223 isRegulation230 isRegulation235 :
    Prop) : Prop :=
  isRegulation223 ∨ isRegulation230 ∨ isRegulation235

/-- Section 7. Administrative regions represented by each electoral region. -/
def electoralRegionAdministrativeCodes (_ : VerifiedHistoricalApplicability) :
    Region → List Nat
  | .west => [5, 6, 7, 8, 13, 14, 15, 16]
  | .east => [1, 2, 3, 4, 9, 10, 11, 12, 17]

/-- Sections 13 and 45. A same-day deadline at 16:00 is inclusive. -/
def filingDeadlineMet (_ : VerifiedHistoricalApplicability)
    (daysBeforeEvent requiredDaysBeforeEvent minuteOfDay : Nat) : Prop :=
  requiredDaysBeforeEvent < daysBeforeEvent ∨
    (requiredDaysBeforeEvent = daysBeforeEvent ∧ minuteOfDay ≤ 16 * 60)

/-- Section 13. Maximum dimensions of each CV page in millimetres. -/
def nominationCvPageDimensionsComply (_ : VerifiedHistoricalApplicability)
    (widthMm heightMm : Nat) : Prop :=
  widthMm ≤ 220 ∧ heightMm ≤ 280

/-- Section 33. Required assessment topics as independent findings. -/
def electronicReadinessAssessmentComplete (_ : VerifiedHistoricalApplicability)
    (intrusionRiskAssessed loadAssessed algorithmValidated architectureValidated : Prop) : Prop :=
  intrusionRiskAssessed ∧ loadAssessed ∧ algorithmValidated ∧ architectureValidated

/-- Section 43. Required post-count attestation findings. -/
def electronicPostCountFindingsComplete (_ : VerifiedHistoricalApplicability)
    (noModificationAndIntegrityAndSecrecy credentialRecipientCount voteCount
    noMaterialIrregularity immediateClosingControl : Prop) : Prop :=
  noModificationAndIntegrityAndSecrecy ∧ credentialRecipientCount ∧ voteCount ∧
    noMaterialIrregularity ∧ immediateClosingControl

end QuebecLaw.ProfessionalCode.HistoricalDentalTechnologistGovernance
