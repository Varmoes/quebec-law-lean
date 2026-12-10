namespace QuebecLaw.CreeInuitNaskapiEducation.Schedules

inductive ArchiveLanguage where
  | french
  | english
  deriving DecidableEq, Repr

/-- I-14 Form 1. This predicate checks its listed form contents. -/
def officialOathFormCoreComplies (municipalityNamed appointeeAndOfficeIdentified
    faithfulPerformanceDeclaration signedAndSworn juratHasDatePlaceSignatureAndCapacity : Prop)
    (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (municipalityNamed ∧ appointeeAndOfficeIdentified ∧
    faithfulPerformanceDeclaration ∧ signedAndSworn ∧ juratHasDatePlaceSignatureAndCapacity)

/-- I-14 Form 2. This predicate checks its listed form contents. -/
def specialWrittenNoticeFormCoreComplies (addresseeNameAndCapacity senderNameAndCapacity
    groundsStated signedDatedAndPlaced : Prop) (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (addresseeNameAndCapacity ∧ senderNameAndCapacity ∧ groundsStated ∧
    signedDatedAndPlaced)

/-- I-14 Form 6. This predicate checks its listed form contents. -/
def dissentNoticeFormCoreComplies (directedToChairOrSecretaryTreasurer
    municipalityCountyAndReligionStated capacityOfSignersStated noticeDeclaresWithdrawal
    statutoryJuly1StartStated signedDatedAndPlaced : Prop) (verifiedArchivedFormApplies : Prop) :
    Prop :=
  verifiedArchivedFormApplies ∧ (directedToChairOrSecretaryTreasurer ∧
    municipalityCountyAndReligionStated ∧ capacityOfSignersStated ∧ noticeDeclaresWithdrawal ∧
    statutoryJuly1StartStated ∧ signedDatedAndPlaced)

/-- I-14 Form 7. This predicate checks its listed form contents. -/
def futureCommissionerDissentFormCoreComplies (addressedToDissentientBoardChairOrSecretaryTreasurer
    signersStatusTerritoryAndReligionIdentified rejectsCommissionerControl
    statesIntentionToElectThreeCommissionersNextNovember signedDatedAndPlaced : Prop)
    (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (addressedToDissentientBoardChairOrSecretaryTreasurer ∧
    signersStatusTerritoryAndReligionIdentified ∧ rejectsCommissionerControl ∧
    statesIntentionToElectThreeCommissionersNextNovember ∧ signedDatedAndPlaced)

/-- I-14 Form 8. This predicate checks its listed form contents. -/
def dissentientMajorityNoticeFormCoreComplies (directedToChairOrSecretaryTreasurer
    signersAndCurrentDissentientBoardIdentified declaresMajority
    statesIntentionToOrganizeAndElectOnElectionDate signedDatedAndPlaced : Prop)
    (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (directedToChairOrSecretaryTreasurer ∧
    signersAndCurrentDissentientBoardIdentified ∧ declaresMajority ∧
    statesIntentionToOrganizeAndElectOnElectionDate ∧ signedDatedAndPlaced)

/-- I-14 Form 9. This predicate checks its listed form contents. -/
def commissionerMeetingNoticeFormCoreComplies (commissionerIdentified issuedOnChairInstruction
    meetingPlaceTimeAndDateStated signedAndDated : Prop) (verifiedArchivedFormApplies : Prop) :
    Prop :=
  verifiedArchivedFormApplies ∧ (commissionerIdentified ∧ issuedOnChairInstruction ∧
    meetingPlaceTimeAndDateStated ∧ signedAndDated)

/-- I-14 Form 10. This predicate checks its listed form contents. -/
def commissionMinutesFormCoreComplies (meetingAndParticipantsRecorded
    chairAndSecretaryTreasurerIdentified motionAndOutcomeRecorded divisionRecordedWhereApplicable
    castingVoteRecordedIfTied amendmentAndItsVoteRecordedIfApplicable
    chairAndSecretaryTreasurerSigned : Prop) (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (meetingAndParticipantsRecorded ∧
    chairAndSecretaryTreasurerIdentified ∧ motionAndOutcomeRecorded ∧
    divisionRecordedWhereApplicable ∧ castingVoteRecordedIfTied ∧
    amendmentAndItsVoteRecordedIfApplicable ∧ chairAndSecretaryTreasurerSigned)

/-- I-14 Form 13. This predicate checks its listed form contents. -/
def collectionRollNoticeFormCoreComplies (language : ArchiveLanguage)
    (availabilityForFifteenDaysStated complaintAndHomologationMeetingInformationStated
    paymentTimingAndDiscountTermsStated signedDatedAndPlaced englishAmendmentStatementIncluded :
    Prop) (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (availabilityForFifteenDaysStated ∧
    complaintAndHomologationMeetingInformationStated ∧ paymentTimingAndDiscountTermsStated ∧
    signedDatedAndPlaced ∧ (language = .english → englishAmendmentStatementIncluded))

/-- I-14 Form 14. This predicate checks its listed form contents. -/
def schoolTaxDemandFormCoreComplies (language : ArchiveLanguage) (partiesAndTaxAccountIdentified
    assessmentAndRateStated serviceDateAndItemizedCostsStated
    fifteenDayDeadlineAndExecutionWarningStated signedDatedAndPlaced monthlyFeeClaimed
    monthlyFeePayableInAdvance monthlyTermsStated frenchChildNamesStated englishChildCountStated :
    Prop) (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (partiesAndTaxAccountIdentified ∧ assessmentAndRateStated ∧
    serviceDateAndItemizedCostsStated ∧ fifteenDayDeadlineAndExecutionWarningStated ∧
    signedDatedAndPlaced ∧ (monthlyFeeClaimed → ¬ monthlyFeePayableInAdvance ∧ monthlyTermsStated ∧
    (match language with
      | .french => frenchChildNamesStated
      | .english => englishChildCountStated)))

/-- I-14 Form 16. This predicate checks its listed form contents. -/
def seizedPropertySaleNoticeFormCoreComplies (language : ArchiveLanguage)
    (auctionDateTimeAndPlaceStated debtorNameAndTaxSeizureGroundStated
    signedWithPlaceDistrictAndDate frenchDebtorStatusStated : Prop) (verifiedArchivedFormApplies :
    Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (auctionDateTimeAndPlaceStated ∧
    debtorNameAndTaxSeizureGroundStated ∧ signedWithPlaceDistrictAndDate ∧ (language = .french →
    frenchDebtorStatusStated))

/-- I-14 Form 17. This predicate checks its listed form contents. -/
def teacherEngagementFormCoreComplies (municipalityPartiesAndResolutionIdentified
    teacherIdentityResidenceAndDiplomaStated assignmentSchoolYearAndInstructionTermsStated
    compensationAndContinuationTermsStated partiesSignedAfterReading duplicatesExecuted : Prop)
    (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (municipalityPartiesAndResolutionIdentified ∧
    teacherIdentityResidenceAndDiplomaStated ∧ assignmentSchoolYearAndInstructionTermsStated ∧
    compensationAndContinuationTermsStated ∧ partiesSignedAfterReading ∧ duplicatesExecuted)

/-- I-14 Form 18. This predicate checks its listed form contents. -/
def teacherNonRenewalNoticeFormCoreComplies (teacherAndDistrictIdentified
    decisionAndResolutionDateStated followingSchoolYearStated datedAndSigned : Prop)
    (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (teacherAndDistrictIdentified ∧ decisionAndResolutionDateStated ∧
    followingSchoolYearStated ∧ datedAndSigned)

/-- I-14 Form 19. This predicate checks its listed form contents. -/
def resolutionPublicNoticeFormCoreComplies (municipalityAndMeetingDateStated
    adoptedResolutionReproduced datedAndSigned : Prop) (verifiedArchivedFormApplies : Prop) : Prop
    :=
  verifiedArchivedFormApplies ∧ (municipalityAndMeetingDateStated ∧ adoptedResolutionReproduced ∧
    datedAndSigned)

/-- I-14 Form 24. This predicate checks its listed form contents. -/
def officialExamOathFormCoreComplies (nameOccupationAndAddressStated officeAndExaminationIdentified
    faithfulLawfulImpartialPerformanceSworn signedAndSworn juratHasDatePlaceSignatureAndCapacity :
    Prop) (verifiedArchivedFormApplies : Prop) : Prop :=
  verifiedArchivedFormApplies ∧ (nameOccupationAndAddressStated ∧ officeAndExaminationIdentified ∧
    faithfulLawfulImpartialPerformanceSworn ∧ signedAndSworn ∧
    juratHasDatePlaceSignatureAndCapacity)

/-- The first repeal clause excepts individual paragraphs and the whole sections 455–465. -/
inductive PredecessorProvision where
  | wholeSection (sectionNumber : Nat)
  | numberedParagraph (sectionNumber paragraphNumber : Nat)
  deriving DecidableEq, Repr

def excludedFromFirstRepeal : PredecessorProvision → Prop
  | .wholeSection sectionNumber =>
      sectionNumber = 16 ∨ sectionNumber = 252 ∨ (455 ≤ sectionNumber ∧ sectionNumber ≤ 465)
  | .numberedParagraph sectionNumber paragraphNumber =>
      (sectionNumber = 16 ∧ paragraphNumber = 3) ∨
      (sectionNumber = 252 ∧ paragraphNumber = 2) ∨
      (455 ≤ sectionNumber ∧ sectionNumber ≤ 465)

/-- Whole-section repeal is incomplete for sections 16 and 252 because specific paragraphs
    remain excepted. Select a paragraph to check its individual treatment. -/
def repeal1977EditionApplies (provision : PredecessorProvision)
    (provisionIn1964Chapter235AsInForceDec31_1977 revisedChapterI14InForce
      verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ provisionIn1964Chapter235AsInForceDec31_1977 ∧
    revisedChapterI14InForce ∧ ¬ excludedFromFirstRepeal provision

/-- Second clause, tied to commencement of the December 31, 1981 update of I-14. -/
def repeal1981EditionApplies (sectionNumber : Nat)
    (sectionIn1964Chapter235AsInForceDec31_1981 revised1981UpdateInForce
      verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ sectionIn1964Chapter235AsInForceDec31_1981 ∧
    revised1981UpdateInForce ∧ ((763 ≤ sectionNumber ∧ sectionNumber ≤ 765) ∨
      sectionNumber = 790 ∨ sectionNumber = 792)

/-- Third clause, tied to commencement of the September 1, 1985 update of I-14. -/
def repeal1985EditionApplies (sectionNumber : Nat)
    (sectionIn1964Chapter235AsInForceSep1_1985 revised1985UpdateInForce
      verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ sectionIn1964Chapter235AsInForceSep1_1985 ∧
    revised1985UpdateInForce ∧ ((766 ≤ sectionNumber ∧ sectionNumber ≤ 779) ∨
      (782 ≤ sectionNumber ∧ sectionNumber ≤ 789) ∨ sectionNumber = 791 ∨
      sectionNumber = 793 ∨ sectionNumber = 794)

end QuebecLaw.CreeInuitNaskapiEducation.Schedules
