namespace QuebecLaw.DisclosureOfWrongdoings

def disclosureReceiptAndCompletionNoticesRequired (identityKnown : Bool) : Bool := identityKnown

def disclosureInitialOngoingNoticeThresholdDays : Nat := 60

def disclosureSubsequentOngoingNoticeIntervalDays : Nat := 90

def protectorVerificationRequired (disclosureReceived reasonableGroundsActualOrImminent : Bool) :
    Bool :=
  disclosureReceived || reasonableGroundsActualOrImminent

def protectorMayDelegatePowersToOutsideMandatary (writtenMandate acceptedEquivalentConfidentiality :
    Bool) : Bool :=
  writtenMandate && acceptedEquivalentConfidentiality

def disclosureInvestigatorHasInquiryCommissionerPowers (listedOfficial designatedInWriting
    seeksImprisonmentPower : Bool) : Bool :=
  (listedOfficial || designatedInWriting) && !seeksImprisonmentPower

def investigationCommunicationProhibitedUnderOrder (orderApplies investigationInformation
    recipientIsPersonsLawyer : Bool) : Bool :=
  orderApplies && investigationInformation && !recipientIsPersonsLawyer

def disclosureProcessingMustEndUnderSection12 (courtProceedings relatesToCourtDecision
    protectorFindsGroundToEndExamination : Bool) : Bool :=
  courtProceedings || relatesToCourtDecision || protectorFindsGroundToEndExamination

def disclosureTerminationReasonedNoticeRequired (endedUnderSection12 identityKnown : Bool) : Bool :=
  endedUnderSection12 && identityKnown

inductive MunicipalDisclosureProcessing where
  | municipalCommission | publicProtector | agreeTerms
  deriving DecidableEq

/-- A municipal-only disclosure is covered by the first paragraph, even before its referral. -/
def protectorMunicipalDisclosureRoute (concernsMunicipalClass concernsAnotherClass
    municipalCommissionOrMinistryInvolved : Bool) : MunicipalDisclosureProcessing :=
  if !concernsMunicipalClass then .publicProtector
  else if !concernsAnotherClass then .municipalCommission
  else if municipalCommissionOrMinistryInvolved then .publicProtector
  else .agreeTerms

def protectorMayInformResponsibleMinisterOfInvestigation (investigating appropriate warranted :
    Bool) : Bool :=
  investigating && appropriate && warranted

def protectorMaySuspendDisclosure (duringAudit alreadyKnown beingAddressed : Bool) : Bool :=
  duringAudit && alreadyKnown && beingAddressed

inductive SuspendedDisclosureFollowUp where
  | endProcessing | resumeProcessing
  deriving DecidableEq

def suspendedDisclosureFollowUp (protectorFindsSatisfactoryMeasuresInReasonableTime : Bool) :
    SuspendedDisclosureFollowUp :=
  if protectorFindsSatisfactoryMeasuresInReasonableTime then .endProcessing else .resumeProcessing

def suspendedDisclosureOngoingNoticesContinue (identityKnown : Bool) : Bool := identityKnown

inductive DisclosureReferralGround where
  | antiCorruption | necessaryToProsecute | studentOmbudsman | protectorInvolvement
  | montrealInspectorGeneral | municipalEthics | publicMarkets
  deriving DecidableEq

inductive DisclosureReferralRecipient where
  | antiCorruptionCommissioner | enforcementBody | regionalStudentOmbudsman
  | ethicsCommissioner | montrealInspectorGeneral | municipalCommission | publicMarketsAuthority
  deriving DecidableEq

def disclosureReferralRecipient : DisclosureReferralGround → DisclosureReferralRecipient
  | .antiCorruption => .antiCorruptionCommissioner
  | .necessaryToProsecute => .enforcementBody
  | .studentOmbudsman => .regionalStudentOmbudsman
  | .protectorInvolvement => .ethicsCommissioner
  | .montrealInspectorGeneral => .montrealInspectorGeneral
  | .municipalEthics => .municipalCommission
  | .publicMarkets => .publicMarketsAuthority

def protectorMayContinueAfterReferral (protectorInvolved recipientTermsAllowContinuation : Bool) :
    Bool :=
  !protectorInvolved && recipientTermsAllowContinuation

def section14ReferralUsesAgreementTerms : Bool := true

inductive PrincipalDisclosureFindingsRecipient where
  | highestAdministrativeOfficial | responsibleMinister | ministerOfFamilies
  deriving DecidableEq

def principalDisclosureFindingsRecipient (section2Paragraph9 responsibleMinisterWarranted :
    Bool) : PrincipalDisclosureFindingsRecipient :=
  if section2Paragraph9 then .ministerOfFamilies
  else if responsibleMinisterWarranted then .responsibleMinister
  else .highestAdministrativeOfficial

def protectorWrittenMinisterNoticeRequired (recommendationsMade unsatisfactoryWithinReasonableTime :
    Bool) : Bool :=
  recommendationsMade && unsatisfactoryWithinReasonableTime

def protectorMayRaiseWrongdoingReforms (statutoryRemedialOrPreventivePurpose publicInterest :
    Bool) : Bool :=
  statutoryRemedialOrPreventivePurpose && publicInterest

def deputyProtectorReportSituation (unsatisfactoryAfterMinisterNotice wrongdoingFound
    noWrongdoingFound publicInterest : Bool) : Bool :=
  unsatisfactoryAfterMinisterNotice || wrongdoingFound || (noWrongdoingFound && publicInterest)

def specialDisclosureReportTablingDays : Nat := 3

def annualDisclosureReportDisaggregatesMetric (listedForBreakdown section2Paragraph9Or9_1
    preservesConfidentiality : Bool) : Bool :=
  listedForBreakdown && !section2Paragraph9Or9_1 && preservesConfidentiality

def protectorMayCommentPublicly (eligibleSpecialReportOrCompletedWork publicInterest
    auditOrInvestigationOngoing necessaryInPublicInterest : Bool) : Bool :=
  (eligibleSpecialReportOrCompletedWork && publicInterest) ||
    (auditOrInvestigationOngoing && necessaryInPublicInterest)

def municipalCommissionMustNotifyMunicipalMinister (recommendationsMade
    unsatisfactoryWithinReasonableTime : Bool) : Bool :=
  recommendationsMade && unsatisfactoryWithinReasonableTime

def municipalCommissionMustReferToProtector (outsideMunicipalAdministration
    municipalCommissionOrMinistryInvolved : Bool) : Bool :=
  outsideMunicipalAdministration || municipalCommissionOrMinistryInvolved

def ethicsCommissionerProcessesDisclosure (publicProtectorInvolved : Bool) : Bool :=
  publicProtectorInvolved

def publicBodyPreventionAndDesignationRequired (section2Paragraph9Or9_1 : Bool) : Bool :=
  !section2Paragraph9Or9_1

inductive EthicsAndIntegrityOfficerFunction where
  | coordinateAndImplementPrevention
  | informPersonnelOfDisclosureAndProtection
  | liaisonDuringAuditOrInvestigation
  deriving DecidableEq

def ethicsAndIntegrityOfficerFunctions : List EthicsAndIntegrityOfficerFunction :=
  [.coordinateAndImplementPrevention, .informPersonnelOfDisclosureAndProtection,
    .liaisonDuringAuditOrInvestigation]

end QuebecLaw.DisclosureOfWrongdoings
