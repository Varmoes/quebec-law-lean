namespace QuebecLaw.Cooperatives.ConflictsCommitteesAndCorporateRecords

def directorConflictDutyApplies (conflictingDirectOrIndirectInterest
    arisesFromMembershipCapacity : Prop) : Prop :=
  conflictingDirectOrIndirectInterest ∧ ¬ arisesFromMembershipCapacity

def directorConflictCompliant (writtenDisclosure enteredInMinutes abstained
    didNotInfluence leftForDeliberationAndDecision : Prop) : Prop :=
  writtenDisclosure ∧ enteredInMinutes ∧ abstained ∧ didNotInfluence ∧
    leftForDeliberationAndDecision

def remainingDirectorsDeemedQuorum (noQuorum solelyBecauseConflictedDirectorsLeftUnder106 :
    Prop) : Prop :=
  noQuorum ∧ solelyBecauseConflictedDirectorsLeftUnder106

def otherMandataryConflictCompliant (writtenDisclosureToBoard didNotInfluence departureApplicable
    leftMeeting : Prop) : Prop :=
  writtenDisclosureToBoard ∧ didNotInfluence ∧ (departureApplicable → leftMeeting)

def solidarityCommitteeComposition (reflectsMembershipDiversity : Prop)
    (supportingMembers committeeMembers : Nat) : Prop :=
  reflectsMembershipDiversity ∧ 3 * supportingMembers ≤ committeeMembers

def executiveCommitteeAuthorized (bylawsAuthorize allCommitteeMembersDirectors : Prop)
    (boardMembers committeeMembers : Nat) : Prop :=
  bylawsAuthorize ∧ allCommitteeMembersDirectors ∧
    6 ≤ boardMembers ∧ 3 ≤ committeeMembers ∧ 2 * committeeMembers ≤ boardMembers

def executiveCommitteeHasPower (boardDelegatedPower : Prop) : Prop := boardDelegatedPower

def otherDirectorsCommitteeAuthorized (bylawsAuthorize allCommitteeMembersDirectors : Prop)
    (priorFiscalYearRevenuesDollars committeeMembers : Nat) : Prop :=
  bylawsAuthorize ∧ allCommitteeMembersDirectors ∧
    10000000 ≤ priorFiscalYearRevenuesDollars ∧ 3 ≤ committeeMembers

def otherDirectorsCommitteeMandateCompliant (boardDeterminesMandate reportsToBoard : Prop) :
    Prop := boardDeterminesMandate ∧ reportsToBoard

def appliedCommitteeSection (sectionNumber : Nat) : Prop :=
  (92 ≤ sectionNumber ∧ sectionNumber ≤ 98) ∨ sectionNumber = 102

def boardMayReplaceCommitteeMember (isCommitteeMember : Prop) : Prop := isCommitteeMember

inductive ExecutiveOffice where
  | president | vicePresident | secretary | treasurer | generalManagerOrManager

def isExecutiveOffice (applicable : Prop) : ExecutiveOffice → Prop
  | .president | .vicePresident | .secretary => True
  | .treasurer | .generalManagerOrManager => applicable

def boardMayCreateAdditionalOffice (authorizedByBylaws : Prop) : Prop :=
  authorizedByBylaws

def leadershipSelectionCompliant (boardChoosesChairAndViceChairFromDirectors
    atOrAfterOrganizationOrAnnualMeeting : Prop) : Prop :=
  boardChoosesChairAndViceChairFromDirectors ∧ atOrAfterOrganizationOrAnnualMeeting

def executiveOfficeFromChairRole (isChair : Bool) : ExecutiveOffice :=
  if isChair then .president else .vicePresident

def viceChairReplacesChair (absent unableToAct : Prop) : Prop := absent ∨ unableToAct

def officerAppointmentsCompliant (boardAppointsSecretary treasurerNeeded boardAppointsTreasurer :
    Prop) : Prop :=
  boardAppointsSecretary ∧ (treasurerNeeded → boardAppointsTreasurer)

def officerRemunerationFixedCompliantly (secretaryOrTreasurerIsDirector : Bool)
    (generalMeetingFixes boardFixes : Prop) : Prop :=
  if secretaryOrTreasurerIsDirector then generalMeetingFixes else boardFixes

def dutiesDeterminedCompliantly (specifiedByBylaw officerIsNondirector
    boardDeterminesUnderBylawAuthority : Prop) : Prop :=
  specifiedByBylaw ∨ (officerIsNondirector ∧ boardDeterminesUnderBylawAuthority)

def executiveOfficeIncompatibleWithDirector (isGeneralManagerOrManager
    nonmemberDirector bylawMakesOtherOfficeIncompatible : Prop) : Prop :=
  isGeneralManagerOrManager ∨ (nonmemberDirector ∧ bylawMakesOtherOfficeIncompatible)

def articleAmendmentResolutionRequired (proposesArticleAmendment : Prop) : Prop :=
  proposesArticleAmendment

def amendmentVotePasses (votesInFavour votesCast : Nat) : Prop :=
  0 < votesCast ∧ votesInFavour ≤ votesCast ∧ 2 * votesCast ≤ 3 * votesInFavour

def amendmentResolutionCompliant (annualOrPurposeCalledSpecialMeeting authorizesDirectorSigner :
    Prop) (votesInFavour votesCast : Nat) : Prop :=
  annualOrPurposeCalledSpecialMeeting ∧ authorizesDirectorSigner ∧
    amendmentVotePasses votesInFavour votesCast

def amendmentApplicationCompliant (section119Attestation additionalRequiredMaterials
    signedApplicationAndArticlesSentToMinister : Prop) : Prop :=
  section119Attestation ∧ additionalRequiredMaterials ∧ signedApplicationAndArticlesSentToMinister

def ministerMayAcceptAmendment (receivedCompletePackageIncludingFees advisable : Prop) : Prop :=
  receivedCompletePackageIncludingFees ∧ advisable

def amendmentProcessingCompliant (endorsementDatedAndSigned certifiedCopySentAndDeposited :
    Prop) : Prop := endorsementDatedAndSigned ∧ certifiedCopySentAndDeposited

def amendmentEffectiveDate (approvalDate : Nat) (laterSpecified : Option Nat) : Nat :=
  max approvalDate (laterSpecified.getD approvalDate)

def articlesCorrectionAvailable (obviousReferenceTypographicalTranscriptionOrSimilarError :
    Prop) : Prop := obviousReferenceTypographicalTranscriptionOrSimilarError

def correctionRequestAuthorizationCompliant (boardAuthorizesDirectorSigner : Prop) : Prop :=
  boardAuthorizesDirectorSigner

def correctionFilingCompliant (formerArticlesCopy additionalMaterialsIfRequired signedRequestAndCorrectedArticlesSent :
    Prop) : Prop :=
  formerArticlesCopy ∧ additionalMaterialsIfRequired ∧ signedRequestAndCorrectedArticlesSent

def correctionReplacementCompliant (completePackageAndFeesReceived
    ministerAndRegistrarReplaceArticles certifiedCopySentToRegistrar : Prop) : Prop :=
  completePackageAndFeesReceived →
    ministerAndRegistrarReplaceArticles ∧ certifiedCopySentToRegistrar

def correctedDateControls (oldDate correctedDate : Nat) : Prop := oldDate < correctedDate

def correctedArticlesGenerallyEffectiveFromOrigin (articlesCorrected : Prop) : Prop :=
  articlesCorrected

def bylawsAdoptedCompliantly (generalMeetingAdopts : Prop) : Prop := generalMeetingAdopts

def generalMeetingNoticeCompliant (written : Bool) (mentionsProposedBylawsAndResolutions
    copyOrSummaryAttached documentsAvailableAtDesignatedSite : Prop) : Prop :=
  mentionsProposedBylawsAndResolutions ∧
    (if written then copyOrSummaryAttached else documentsAvailableAtDesignatedSite)

structure RegisterContents where
  articlesBylawsSection61AgreementAndAddressNotice : Prop
  directorsAndOfficersWithTerms : Prop
  generalMeetingMinutesAndResolutions : Prop
  boardAndCommitteeMinutesAndResolutions : Prop
  membershipAndShareholderAddresses : Prop
  commonAndPreferredShareCounts : Prop
  shareEventDatesAndAmountsOwing : Prop
  latestSixAnnualReports : Prop

def registerCompliant (atHeadOffice : Prop) (r : RegisterContents) : Prop :=
  atHeadOffice ∧ r.articlesBylawsSection61AgreementAndAddressNotice ∧
    r.directorsAndOfficersWithTerms ∧ r.generalMeetingMinutesAndResolutions ∧
    r.boardAndCommitteeMinutesAndResolutions ∧ r.membershipAndShareholderAddresses ∧
    r.commonAndPreferredShareCounts ∧ r.shareEventDatesAndAmountsOwing ∧ r.latestSixAnnualReports

def storageDevicePermitted (reproducesIntelligibleWrittenData : Prop) : Prop :=
  reproducesIntelligibleWrittenData

def memberRegisterInspectionAvailable (member duringUsualOfficeHours : Prop)
    (paragraphNumber : Nat) : Prop :=
  member ∧ duringUsualOfficeHours ∧
    ((1 ≤ paragraphNumber ∧ paragraphNumber ≤ 3) ∨ (5 ≤ paragraphNumber ∧ paragraphNumber ≤ 8))

def memberCopyAvailable (member listedCopyableDocument : Prop) : Prop :=
  member ∧ listedCopyableDocument

def shareholderShareTermsCopyAvailable (holder documentDeterminesTermsOfHeldShares : Prop) :
    Prop := holder ∧ documentDeterminesTermsOfHeldShares

def shareholderLastAnnualReportInspectionAvailable (holder usualOfficeHours : Prop) : Prop :=
  holder ∧ usualOfficeHours

def writtenUseDeclarationMayBeRequired (memberOrShareholder informationUnder127Or127_1 :
    Prop) : Prop := memberOrShareholder ∧ informationUnder127Or127_1

end QuebecLaw.Cooperatives.ConflictsCommitteesAndCorporateRecords
