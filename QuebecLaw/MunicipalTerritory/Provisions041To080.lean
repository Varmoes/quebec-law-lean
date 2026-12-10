namespace QuebecLaw.MunicipalTerritory.Provisions041To080

/-- O-9 s. 40. Required county application packet. -/
def countyApplicationPacket (certifiedApplication descriptionDuplicate surveyPlanDuplicate : Prop) : Prop :=
  certifiedApplication ∧ descriptionDuplicate ∧ surveyPlanDuplicate

/-- O-9 s. 41. Presumed naming approval after the 60-day deadline. -/
def nameApprovalPresumed (sixtyDayPeriodElapsed writtenOpinionSentInTime : Prop) : Prop :=
  sixtyDayPeriodElapsed ∧ ¬ writtenOpinionSentInTime

/-- O-9 s. 42. Strict majority, common certificate across counties and certified transmission. -/
def signatureCertificateSupportsApplication (signers interestedPersons : Nat) (multipleCounties commonCertificate certifiedCopySent : Prop) : Prop :=
  interestedPersons < 2 * signers ∧ (multipleCounties → commonCertificate) ∧ certifiedCopySent

/-- O-9 s. 43. Written population estimate and common-estimate requirement.. -/
def populationEstimatePacket (writtenEstimate certifiedCopySent multipleCounties commonEstimate : Prop) : Prop :=
  writtenEstimate ∧ certifiedCopySent ∧ (multipleCounties → commonEstimate)

/-- O-9 s. 44. Three-month timing gate. -/
def countyOpinionSentInTime (sentWithinThreeMonths : Prop) : Prop :=
  sentWithinThreeMonths

/-- O-9 s. 45. Original application and ministerial requests for information and documents.. -/
def ministerApplicationPacket (originalSent allRequestedDocumentsSent allRequestedInformationSupplied : Prop) : Prop :=
  originalSent ∧ allRequestedDocumentsSent ∧ allRequestedInformationSupplied

/-- O-9 s. 46. Written amendment notice routing.. -/
def amendmentNoticeRecipients (writtenNoticeToRepresentative concernsName writtenNoticeToNamingCommission : Prop) : Prop :=
  writtenNoticeToRepresentative ∧ (concernsName → writtenNoticeToNamingCommission)

/-- O-9 s. 47. Default 30-day written response and granted extension alternative.. -/
def representativeResponseTimely (elapsedDays : Nat) (writtenResponse withinGrantedExtension : Prop) : Prop :=
  writtenResponse ∧ (elapsedDays ≤ 30 ∨ withinGrantedExtension)

/-- O-9 s. 48. Gate to sections 49–58. -/
def amendmentProcessMayProceed (representativeApproved ministerReceivedDecisionInTime : Prop) : Prop :=
  representativeApproved ∧ ministerReceivedDecisionInTime

/-- O-9 s. 49. Ministerial notice triggers approval or rejection by interested persons.. -/
def territoryApprovalDecisionRequired (ministerRequiredByNoticeToRepresentative : Prop) : Prop :=
  ministerRequiredByNoticeToRepresentative

/-- O-9 s. 50. Entries and signature on proposal document. -/
def amendmentSignatureEntry (name address capacity signatureOppositeEntries addressMatchesSection39 : Prop) : Prop :=
  name ∧ address ∧ capacity ∧ signatureOppositeEntries ∧ addressMatchesSection39

/-- O-9 s. 51. Strict majority and transmission within 45 days.. -/
def interestedPersonsDeemedToApprove (signers interestedPersons elapsedDays : Nat) (copyTransmitted : Prop) : Prop :=
  interestedPersons < 2 * signers ∧ copyTransmitted ∧ elapsedDays ≤ 45

/-- O-9 s. 52. Routing and transmission of any certificate. -/
def amendmentSignatureDocumentTransmission (copySentToCountyClerk copySentToMinister majorityCertified certificateCopySentToMinister : Prop) : Prop :=
  copySentToCountyClerk ∧ copySentToMinister ∧ (majorityCertified → certificateCopySentToMinister)

/-- O-9 s. 53. Gate to sections 54–58.. -/
def postSignatureProcessMayProceed (majorityApproved ministerReceivedDocumentInTime : Prop) : Prop :=
  majorityApproved ∧ ministerReceivedDocumentInTime

/-- O-9 s. 54. Ministerial request triggers forwarding section 46 notice.. -/
def amendmentNoticeCopyRequiredForCounty (ministerRequestedCopy : Prop) : Prop :=
  ministerRequestedCopy

/-- O-9 s. 55. Written county opinion and extension-sensitive 60-day limit.. -/
def countyAmendmentOpinionTimely (elapsedDays : Nat) (writtenOpinion withinGrantedExtension : Prop) : Prop :=
  writtenOpinion ∧ (elapsedDays ≤ 60 ∨ withinGrantedExtension)

/-- O-9 s. 56. Ministerial request triggers Commission hearing.. -/
def commissionPublicHearingRequired (ministerRequestedHearing : Prop) : Prop :=
  ministerRequestedHearing

/-- O-9 s. 57. Commission hearing report routing. -/
def amendmentHearingReportRouting (reportSentToMinister certifiedCopySentToRepresentative nameWasSubject certifiedCopySentToNamingCommission : Prop) : Prop :=
  reportSentToMinister ∧ certifiedCopySentToRepresentative ∧ (nameWasSubject → certifiedCopySentToNamingCommission)

/-- O-9 s. 58. Ordering and arrangement of referendum. -/
def amendmentReferendumArrangements (ordered statutoryReferendum ministerFixedDate ministerDesignatedPresider : Prop) : Prop :=
  ordered ∧ statutoryReferendum ∧ ministerFixedDate ∧ ministerDesignatedPresider

/-- O-9 s. 59. Appointment duty and two exceptions. -/
def conciliatorAppointmentRequired (qualifyingRequest applicationContainsApportionment countyApprovedApplication ministerReceivedAgreement : Prop) : Prop :=
  qualifyingRequest ∧ ¬ (applicationContainsApportionment ∧ countyApprovedApplication) ∧ ¬ ministerReceivedAgreement

/-- O-9 s. 60. Notice recipients and required contents.. -/
def conciliatorAppointmentNotice (written noticeToRepresentative noticeToCounty namesConciliator statesAgreementDeadline : Prop) : Prop :=
  written ∧ noticeToRepresentative ∧ noticeToCounty ∧ namesConciliator ∧ statesAgreementDeadline

/-- O-9 s. 61. Authorized requesters. -/
def conciliationExtensionRequestAuthorized (representativeRequests countyRequests conciliatorRequests : Prop) : Prop :=
  representativeRequests ∨ countyRequests ∨ conciliatorRequests

/-- O-9 s. 62. Agreement versus report routing. -/
def conciliatorSubmission (agreementReachedInTime : Bool) (agreementCopySentToMinister noAgreementReportSentToMinister : Prop) : Prop :=
  if agreementReachedInTime then agreementCopySentToMinister else noAgreementReportSentToMinister

/-- O-9 s. 63. Trigger for adapted sections 46–58. -/
def agreementAmendmentUsesAdaptedProcedure (ministerProposedAgreementAmendment : Prop) : Prop :=
  ministerProposedAgreementAmendment

/-- O-9 s. 64. Prior approval parties for negotiated agreement amendment.. -/
def negotiatedAgreementAmendmentApproved (representativeApproved countyApproved furtherApprovalApplicable furtherApprovalObtained : Prop) : Prop :=
  representativeApproved ∧ countyApproved ∧ (furtherApprovalApplicable → furtherApprovalObtained)

/-- O-9 s. 65. Identifies both parties bound by agreement.. -/
def agreementBindingParties (bindsMunicipality bindsCounty : Prop) : Prop :=
  bindsMunicipality ∧ bindsCounty

/-- O-9 s. 66. Approval route and agreement-necessity route.. -/
def applicationAmendmentAllowedOnRecommendation (representativeApproved furtherApprovalApplicable furtherApprovalObtained necessaryToReflectAgreement : Prop) : Prop :=
  (representativeApproved ∧ (furtherApprovalApplicable → furtherApprovalObtained)) ∨ necessaryToReflectAgreement

/-- O-9 s. 67. Lists required order contents. -/
def constitutingOrderContents (name officialTerritoryDescription governingAct firstElectionDate secondElectionYear firstSittingPlace firstClerkName county : Prop) : Prop :=
  name ∧ officialTerritoryDescription ∧ governingAct ∧ firstElectionDate ∧ secondElectionYear ∧ firstSittingPlace ∧ firstClerkName ∧ county

/-- O-9 s. 68. Plan approval must precede the order.. -/
def surveyPlanApprovalPrecondition (naturalResourcesMinisterApprovedBeforeOrder : Prop) : Prop :=
  naturalResourcesMinisterApprovedBeforeOrder

/-- O-9 s. 69. January 1 of the following year. -/
def constitutingOrderEffectiveYear (gazettePublicationYear : Nat) : Nat :=
  gazettePublicationYear + 1

/-- O-9 s. 70. Public notice and free transfer of territory records. -/
def postPublicationDuties (publicNoticeInTerritory allTerritoryDocumentsTransferred withoutCharge : Prop) : Prop :=
  publicNoticeInTerritory ∧ allTerritoryDocumentsTransferred ∧ withoutCharge

/-- O-9 s. 70.1. Timing, location and contents of first sitting notice. -/
def firstSittingNoticeComplies (daysBeforeSitting : Nat) (publicNoticeInTerritory datePlaceTime includedRequestedMatters : Prop) : Prop :=
  3 ≤ daysBeforeSitting ∧ publicNoticeInTerritory ∧ datePlaceTime ∧ includedRequestedMatters

/-- O-9 s. 71. Gazette notice trigger for approval or imposition.. -/
def apportionmentGazetteNoticeRequired (ministerApprovedAgreement ministerImposedApportionment : Prop) : Prop :=
  ministerApprovedAgreement ∨ ministerImposedApportionment

/-- O-9 s. 72. Agreement follows the order’s section 69 effective date.. -/
def agreementEffectiveYear (gazettePublicationYear : Nat) : Nat :=
  constitutingOrderEffectiveYear gazettePublicationYear

/-- O-9 s. 74. Substantive and procedural succession cases.. -/
def municipalSuccession (countyRightOrObligationForFormerTerritory pendingTerritoryProceeding : Prop) : Prop :=
  countyRightOrObligationForFormerTerritory ∨ pendingTerritoryProceeding

/-- O-9 s. 75. Continued effect and exceptions for former county instruments.. -/
def formerCountyInstrumentContinues (appliesToTerritory loanBylaw expired objectAttained replaced repealed : Prop) : Prop :=
  appliesToTerritory ∧ ¬ loanBylaw ∧ ¬ expired ∧ ¬ objectAttained ∧ ¬ replaced ∧ ¬ repealed

/-- O-9 s. 76. Continued effects to extent expedient. -/
def formerCountyActRetainsEffects (performedForTerritory remainsExpedient : Prop) : Prop :=
  performedForTerritory ∧ remainsExpedient

/-- O-9 s. 77. Prior law continuation gate. -/
def taxSaleProceedingContinuesUnderPriorLaw (coveredTaxSaleRepurchaseOrRedemption commencedBeforeEffectiveDate : Prop) : Prop :=
  coveredTaxSaleRepurchaseOrRedemption ∧ commencedBeforeEffectiveDate

/-- O-9 s. 78. Conditional application of E-2.2 sections 341 and 344. -/
def firstElectionSpecialByElectionRulesApply (firstGeneralElection firstSundayInNovember : Prop) : Prop :=
  firstGeneralElection ∧ ¬ firstSundayInNovember

/-- O-9 s. 62. Imposed apportionment after the conciliator's report is deemed an agreement. -/
def imposedApportionmentDeemedAgreement (conciliatorReported ministerImposed : Prop) : Prop :=
  conciliatorReported ∧ ministerImposed

/-- O-9 s. 63. For ss. 46–48, the regional county municipality acts as representative. -/
def countyActsAsRepresentativeInAgreementAmendment (ministerProposedAgreementAmendment : Prop)
    (proceduralSection : Nat) : Prop :=
  ministerProposedAgreementAmendment ∧ 46 ≤ proceduralSection ∧ proceduralSection ≤ 48

end QuebecLaw.MunicipalTerritory.Provisions041To080
