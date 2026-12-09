namespace QuebecLaw.PenalProcedure.PenalAppealInitiation

/-- Section 1. Interpretation alongside C-25.1. -/
def supplementalInterpretation (supplementsPenalProcedureCode interpretedAndAppliedConsistently : Prop) : Prop :=
  supplementsPenalProcedureCode ∧ interpretedAndAppliedConsistently

/-- Section 2. Working day definition. -/
def workingDay (mondayToFriday article18Holiday : Prop) : Prop :=
  mondayToFriday ∧ ¬ article18Holiday

/-- Section 3. Publication of sitting dates. -/
def sittingDaysPublished (courtJudgeOrClerkSittingsPostedOnWebsite : Prop) : Prop :=
  courtJudgeOrClerkSittingsPostedOnWebsite

/-- Section 4. Usher duties. -/
def usherDutiesComply (present openedAndClosed sittingConductOrderly : Prop) : Prop :=
  present ∧ openedAndClosed ∧ sittingConductOrderly

/-- Section 5. Hearing decorum. -/
def decorumDutyComplies (presidingJudgeTookNecessaryMeasures : Prop) : Prop :=
  presidingJudgeTookNecessaryMeasures

/-- Section 6. Device and recording rules. -/
def technologyUseComplies (deviceActive permittedByGuidelines disabilityAccommodation recording officialCourtRecording : Prop) : Prop :=
  (deviceActive → permittedByGuidelines ∨ disabilityAccommodation) ∧ (recording → officialCourtRecording)

/-- Section 7. Role-based attire and waiver. -/
def courtAttireComplies (requiredRoleAttire noticeBeforeHearing physicalConditionWaiver simpleDecorousAttire : Prop) : Prop :=
  requiredRoleAttire ∨ (noticeBeforeHearing ∧ physicalConditionWaiver ∧ simpleDecorousAttire)

/-- Section 8. Confidentiality endorsements. -/
def initialConfidentialityEndorsementComplies (fileConfidential statesNoConfidentialInformation markedConfidential specifiesAspectsAndBasis applicableOrderFiledTimely : Prop) : Prop :=
  (fileConfidential → markedConfidential ∧ specifiesAspectsAndBasis ∧ applicableOrderFiledTimely) ∧ (¬ fileConfidential → statesNoConfidentialInformation)

/-- Section 9. Confidential volumes and markings. -/
def confidentialVolumeComplies (separateVolume paper redSpine redConfidentialCover technologyVersionClearlyMarked : Prop) : Prop :=
  separateVolume ∧ (paper → redSpine ∧ redConfidentialCover) ∧ technologyVersionClearlyMarked

/-- Section 10. Confidential items and sealing. -/
def confidentialItemComplies (paper sealedAndIdentified markedConfidential technologyClearlyMarked : Prop) : Prop :=
  (paper → sealedAndIdentified ∧ markedConfidential) ∧ (¬ paper → technologyClearlyMarked)

/-- Section 11. Restricted consultation and copying. -/
def restrictedFileAccessAllowed (party authorizedByLawOrderCourtOrJudge : Prop) : Prop :=
  party ∨ authorizedByLawOrderCourtOrJudge

/-- Section 12. Technological version of paper filing. -/
def technologicalCopyComplies (technologyVersionSent governingDirectivesDirectionsOrOrdersMet : Prop) : Prop :=
  technologyVersionSent ∧ governingDirectivesDirectionsOrOrdersMet

/-- Section 13. Digital office filing and transmission. -/
def digitalOfficeComplies (chiefJusticeDirectives clerkPracticeDirections : Prop) : Prop :=
  chiefJusticeDirectives ∧ clerkPracticeDirections

/-- Section 14. Party-requested remote hearing. -/
def partyRequestedVideoconferenceComplies (promptWrittenRequestToClerk authorizedByPresidingDecision cooperation : Prop) : Prop :=
  promptWrittenRequestToClerk ∧ authorizedByPresidingDecision ∧ cooperation

/-- Section 15. Regular office hours. -/
def regularOfficeHours (mondayToFriday : Prop) (localMinutesSinceMidnight : Nat) : Prop :=
  mondayToFriday ∧ 510 ≤ localMinutesSinceMidnight ∧ localMinutesSinceMidnight ≤ 990

/-- Section 16. Computerized docket. -/
def docketComplies (computerized relevantInformation contactInformation documentsReceived appealEvents : Prop) : Prop :=
  computerized ∧ relevantInformation ∧ contactInformation ∧ documentsReceived ∧ appealEvents

/-- Section 17. Contact changes. -/
def contactChangeDutyComplies (contactInformationChanged immediatelyAdvisedClerk : Prop) : Prop :=
  contactInformationChanged → immediatelyAdvisedClerk

/-- Section 18. Access and fees for non-confidential copies. -/
def nonConfidentialCopyMayBeDelivered (nonConfidential applicableFeesPaid : Prop) : Prop :=
  nonConfidential ∧ applicableFeesPaid

/-- Section 19. Pleading format and signature. -/
def paperPleadingComplies (paperAndLayoutComply consecutivePagination legibleIfHandwritten signedByPartyOrCounsel : Prop) : Prop :=
  paperAndLayoutComply ∧ consecutivePagination ∧ legibleIfHandwritten ∧ signedByPartyOrCounsel

/-- Section 20. Party designations. -/
def partyDesignationComplies (appealStatusUppercase lowerCourtStatusesLowercase specialStatusRulesComplied : Prop) : Prop :=
  appealStatusUppercase ∧ lowerCourtStatusesLowercase ∧ specialStatusRulesComplied

/-- Section 21. Pleading heading. -/
def pleadingHeadingComplies (firstPage filingParty nature date requestBasisIfAny : Prop) : Prop :=
  firstPage ∧ filingParty ∧ nature ∧ date ∧ requestBasisIfAny

/-- Section 22. Identification of amendments. -/
def amendmentMarkingComplies (amendedHeading additionsMarked deletionsMarked : Prop) : Prop :=
  amendedHeading ∧ additionsMarked ∧ deletionsMarked

/-- Section 23. Service and nonappearance. -/
def serviceComplies (codeServiceComplies prosecutionAppealWithNoRespondentAppearance respondentServedAllFiledDocuments : Prop) : Prop :=
  codeServiceComplies ∧ (prosecutionAppealWithNoRespondentAppearance → respondentServedAllFiledDocuments)

/-- Section 24. Ten-day as-of-right appeal filing and service. -/
def appealAsOfRightTimely (served filed : Prop) (daysFromJudgment : Nat) : Prop :=
  served ∧ filed ∧ daysFromJudgment ≤ 10

/-- Section 25. Required particulars and ten-page cap. -/
def initialPleadingContentsComply (requiredParticulars : Prop) (factAndGroundPages : Nat) : Prop :=
  requiredParticulars ∧ factAndGroundPages ≤ 10

/-- Section 26. Initial filing copy counts. -/
def copyCountComplies (presentedToPanel presentedToJudge noticeOfAppeal : Prop) (copies : Nat) : Prop :=
  (noticeOfAppeal → copies = 1) ∧ (presentedToJudge → copies = 2) ∧ (presentedToPanel → copies = 4)

/-- Section 27. Attestation deadline and routes. -/
def transcriptAttestationTimely (served filed validAttestationRoute : Prop) (elapsedDays : Nat) : Prop :=
  served ∧ filed ∧ validAttestationRoute ∧ elapsedDays ≤ 15

/-- Section 28. Transcript request and disclosure duties. -/
def transcriptRequestDutiesComply (prescribedForm usedTranscriptsMadeAvailable jointStatementAgreed notifiedClerkPromptly : Prop) : Prop :=
  prescribedForm ∧ usedTranscriptsMadeAvailable ∧ (jointStatementAgreed → notifiedClerkPromptly)

/-- Section 29. Transcript costs and release of transcript. -/
def transcriptCostsComply (costsIncurred paidBeforeRelease prosecutionOnlyPortion prosecutionPays : Prop) : Prop :=
  (costsIncurred → paidBeforeRelease) ∧ (prosecutionOnlyPortion → prosecutionPays)

/-- Section 30. Release application and affidavit waiver. -/
def releaseApplicationComplies (conditionsSetOut affidavitWithRequiredFacts waiverWithSignedJointStatement pendingSupremeCourtAppeal writtenProofFiled : Prop) : Prop :=
  conditionsSetOut ∧ (affidavitWithRequiredFacts ∨ waiverWithSignedJointStatement) ∧ (pendingSupremeCourtAppeal → writtenProofFiled)

/-- Section 31. Discretionary fast track. -/
def fastTrackDirectionAvailable (leaveGrantedOrReferred efficientConduct : Prop) : Prop :=
  leaveGrantedOrReferred ∧ efficientConduct

/-- Section 32. Appeal management request. -/
def managementRequestComplies (prompt writtenNoticeToClerk reasonsSetOut : Prop) : Prop :=
  prompt ∧ writtenNoticeToClerk ∧ reasonsSetOut

/-- Section 33. Discontinuance and surrender deadline. -/
def discontinuanceComplies (filed counselSigned partySignedAndCertified releasedUnderArticle298 surrendered : Prop) (surrenderDays : Nat) : Prop :=
  filed ∧ (counselSigned ∨ partySignedAndCertified) ∧ (releasedUnderArticle298 → surrendered ∧ surrenderDays ≤ 3)

/-- Section 34. Brief components by role. -/
def briefContentComplies (appellant argument threeSchedules necessaryAdditionalMaterials : Prop) : Prop :=
  argument ∧ (appellant → threeSchedules) ∧ (¬ appellant → necessaryAdditionalMaterials)

/-- Section 35. Five argument parts. -/
def argumentPartsComply (facts issues grounds conclusions authorities : Prop) : Prop :=
  facts ∧ issues ∧ grounds ∧ conclusions ∧ authorities

/-- Section 36. Placement of joint facts. -/
def jointFactsPlacementComplies (jointStatementAgreed producedAfterPartV judgeDirectedOtherwise : Prop) : Prop :=
  jointStatementAgreed → producedAfterPartV ∨ judgeDirectedOtherwise

/-- Section 37. Argument page limits. -/
def argumentPageLimitComplies (defaultThirtyPageCategory judgeOtherwise : Prop) (partsIThroughIV authorizedOtherLimit : Nat) : Prop :=
  (defaultThirtyPageCategory → partsIThroughIV ≤ 30 ∨ judgeOtherwise) ∧ (¬ defaultThirtyPageCategory → partsIThroughIV ≤ authorizedOtherLimit)

/-- Section 38. Appellant’s three schedules. -/
def briefSchedulesComply (scheduleIJudgments scheduleIIRelevantProceedingsAndLegislation scheduleIIIEvidence : Prop) : Prop :=
  scheduleIJudgments ∧ scheduleIIRelevantProceedingsAndLegislation ∧ scheduleIIIEvidence

/-- Section 39. Final endorsements. -/
def lastPageEndorsementsComply (attestsBriefAndTechVersion depositionsAvailableFree oralTimeAndReplyIfApplicable signed : Prop) : Prop :=
  attestsBriefAndTechVersion ∧ depositionsAvailableFree ∧ oralTimeAndReplyIfApplicable ∧ signed

/-- Section 40. Brief volume size and format. -/
def briefVolumeComplies (applicableFormattingComplies : Prop) (sheets : Nat) : Prop :=
  applicableFormattingComplies ∧ sheets ≤ 225

/-- Section 41. Brief filing, service and proof deadline. -/
def briefServiceComplies (fivePaperCourtCopies digitalCourtVersion timelyDigitalService paperServiceOrConsentedArrangement proofFiled : Prop) (workingDaysAfterFiling : Nat) : Prop :=
  fivePaperCourtCopies ∧ digitalCourtVersion ∧ timelyDigitalService ∧ paperServiceOrConsentedArrangement ∧ proofFiled ∧ workingDaysAfterFiling ≤ 3

end QuebecLaw.PenalProcedure.PenalAppealInitiation
