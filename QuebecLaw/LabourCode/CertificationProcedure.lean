namespace QuebecLaw.LabourCode

/-- C-27, s. 25. The timing facts are measured from receipt of the petition copy. -/
structure CertificationPetition where
  filedByEmployeeAssociationWithTribunal : Bool
  authorizedByResolution : Bool
  signedByAuthorizedRepresentatives : Bool
  proposedGroupIdentified : Bool
  membershipApplicationsOrCopiesAttached : Bool
  prescribedDocumentsAndInformationAttached : Bool

def CertificationPetition.meetsModeledFilingRequirements (p : CertificationPetition) : Bool :=
  p.filedByEmployeeAssociationWithTribunal && p.authorizedByResolution &&
    p.signedByAuthorizedRepresentatives && p.proposedGroupIdentified &&
    p.membershipApplicationsOrCopiesAttached && p.prescribedDocumentsAndInformationAttached

def tribunalMustForwardCertificationPetition (petitionReceived : Bool) : Bool := petitionReceived

def certificationNoticePostingCompliant
    (petitionAndHearingNoticeConspicuous postedByNextWorkingDay : Bool)
    (consecutiveDaysPosted : Nat) : Bool :=
  petitionAndHearingNoticeConspicuous && postedByNextWorkingDay && (5 ≤ consecutiveDaysPosted)

def certificationEmployeeListDutiesMet
    (completeListWithFunctionsPostedConspicuously copySentForthwithToAssociation
      copyAvailableToOfficer : Bool) (daysAfterReceipt : Nat) : Bool :=
  completeListWithFunctionsPostedConspicuously && (daysAfterReceipt ≤ 5) &&
    copySentForthwithToAssociation && copyAvailableToOfficer

/-- C-27, ss. 26–27. -/
def tribunalMayRequireAssociationGoverningDocuments (petitioningOrCertifiedAssociation : Bool) :
    Bool :=
  petitioningOrCertifiedAssociation

def certificationPetitionPublicConsultationRequired (petitionForCertification : Bool) : Bool :=
  petitionForCertification

/-- C-27, s. 27.1. Receipt at an office controls, and filing on the same day is outside this bar. -/
def laterCertificationPetitionBarred
    (firstGroupNotRepresentedByCertifiedAssociation employeeGroupsOverlap : Bool)
    (firstReceiptDay laterReceiptDay : Nat) : Bool :=
  firstGroupNotRepresentedByCertifiedAssociation && employeeGroupsOverlap &&
    (firstReceiptDay < laterReceiptDay)

/-- C-27, s. 28(a)–(b). Keep the 35–50 percent bracket distinct from majority. -/
def certificationBallotMembershipBracket (members employeesInUnit : Nat) : Bool :=
  (0 < employeesInUnit) && (35 * employeesInUnit ≤ 100 * members) &&
    (2 * members ≤ employeesInUnit)

def certificationAbsoluteMajority (support employeesInUnit : Nat) : Bool :=
  (support ≤ employeesInUnit) && (employeesInUnit < 2 * support)

/-- C-27, s. 28(c). The presumption is as to the unit and supplies no agreement on individuals. -/
def certificationUnitAgreementPresumed
    (reasonsAndAlternativeUnitCommunicatedWithin15Days timeToRespondExpired : Bool) : Bool :=
  !reasonsAndAlternativeUnitCommunicatedWithin15Days && timeToRespondExpired

inductive CertificationUnitAgreement where
  | unitAndPeople
  | unitOnly
  | partialUnit
  | otherUnitDisagreement
  deriving DecidableEq, Repr

inductive CertificationOfficerRoute where
  | certifyImmediatelyInWriting
  | conductSingleAssociationBallot
  | reportReasonsForNoCertification
  | reportUnitOrIndividualDisagreement
  | certifyAndReportIndividualDisagreement
  | certifyAndReportPartialUnitDisagreement
  | certifyAbsoluteMajorityAssociation
  | conductSecretBallotUnder37
  deriving DecidableEq, Repr

/-- C-27, s. 28. Agreement is assessed after applying any s. 28(c) presumption.
The representation finding includes the relevant possible inclusions or unit descriptions
for the two disagreement routes. Section 29 independently bars officer certification. -/
def certificationOfficerRoute (competingOrAlreadyCertifiedAssociation : Bool)
    (agreement : CertificationUnitAgreement)
    (hasRequiredRepresentativeCharacter representativeRegardlessOfDisputedOutcome : Bool)
    (members employeesInUnit : Nat) : CertificationOfficerRoute :=
  if competingOrAlreadyCertifiedAssociation then
    if agreement == .unitAndPeople then
      if certificationAbsoluteMajority members employeesInUnit then .certifyAbsoluteMajorityAssociation
      else .conductSecretBallotUnder37
    else .reportUnitOrIndividualDisagreement
  else
    match agreement with
    | .unitAndPeople =>
      if hasRequiredRepresentativeCharacter then .certifyImmediatelyInWriting
      else if certificationBallotMembershipBracket members employeesInUnit then
        .conductSingleAssociationBallot
      else .reportReasonsForNoCertification
    | .unitOnly =>
      if hasRequiredRepresentativeCharacter && representativeRegardlessOfDisputedOutcome then
        .certifyAndReportIndividualDisagreement
      else .reportUnitOrIndividualDisagreement
    | .partialUnit =>
      if hasRequiredRepresentativeCharacter && representativeRegardlessOfDisputedOutcome then
        .certifyAndReportPartialUnitDisagreement
      else .reportUnitOrIndividualDisagreement
    | .otherUnitDisagreement => .reportUnitOrIndividualDisagreement

def section28SingleAssociationBallotOutcome (votesFor employeesInUnit : Nat) :
    CertificationOfficerRoute :=
  if certificationAbsoluteMajority votesFor employeesInUnit then .certifyImmediatelyInWriting
  else .reportReasonsForNoCertification

/-- C-27, s. 28(d) and (d.1). The two disagreement routes have different bargaining effects. -/
def partialUnitCertificationBarsNegotiationNotice
    (route : CertificationOfficerRoute) (tribunalDecidedUnitDescription : Bool) : Bool :=
  route == .certifyAndReportPartialUnitDisagreement && !tribunalDecidedUnitDescription

def individualDisagreementDoesNotPreventCollectiveAgreement
    (route : CertificationOfficerRoute) : Bool :=
  route == .certifyAndReportIndividualDisagreement

/-- C-27, s. 29. This is the officer's bar based on grounds or receipt of notice of a complaint. -/
def section29OfficerCertificationBar
    (reasonsToBelieveSection12Breach informedOfQualifyingFiledComplaint : Bool) : Bool :=
  reasonsToBelieveSection12Breach || informedOfQualifyingFiledComplaint

def section29InvestigationAuthorized (allegedBreach officerInitiativeOrTribunalRequest : Bool) : Bool :=
  allegedBreach && officerInitiativeOrTribunalRequest

def section29WorkplaceAccessAuthorized
    (forSection29Inquiry partyWorkplaceOrEstablishment reasonableTime seeksNecessaryInformation : Bool) :
    Bool :=
  forSection29Inquiry && partyWorkplaceOrEstablishment && reasonableTime && seeksNecessaryInformation

def section29InformationOrDocumentDemandAuthorized
    (forSection29Inquiry necessaryInformationOrRelatedDocument : Bool) : Bool :=
  forSection29Inquiry && necessaryInformationOrRelatedDocument

def section29OfficerIdentificationRequired (requested : Bool) : Bool := requested

/-- C-27, s. 30. Reports of investigations and suspended examinations follow the same routing. -/
def section30OfficerReportRequired (investigationMade examinationSuspendedUnder29 : Bool) : Bool :=
  investigationMade || examinationSuspendedUnder29

def section30OfficerReportRouted
    (sentToTribunalPresident enteredInRecord sentToInterestedParties : Bool) : Bool :=
  sentToTribunalPresident && enteredInRecord && sentToInterestedParties

def section30ObservationsTimely
    (writtenToTribunal byInterestedParty : Bool) (daysSinceReportReceived : Nat) : Bool :=
  writtenToTribunal && byInterestedParty && (daysSinceReportReceived ≤ 5)

/-- C-27, s. 31. The Tribunal may raise the issue on its own motion and must find breach to bar certification. -/
def section31TribunalCertificationBar (breachEstablishedToTribunalSatisfaction : Bool) : Bool :=
  breachEstablishedToTribunalSatisfaction

def section31TribunalMayRaiseSection12 (mustRuleOnCertificationPetition : Bool) : Bool :=
  mustRuleOnCertificationPetition

inductive CertificationTribunalIssue where
  | bargainingUnitOrPersons
  | representativeCharacter
  deriving DecidableEq, Repr

/-- C-27, s. 32. Party status depends on the issue before the Tribunal. -/
def certificationTribunalInterestedParty (issue : CertificationTribunalIssue)
    (employer associationConcerned employeeIncludedInUnit : Bool) : Bool :=
  match issue with
  | .bargainingUnitOrPersons => employer || associationConcerned
  | .representativeCharacter => associationConcerned || employeeIncludedInUnit

def tribunalDecidesUnitAndRepresentativeCharacter (petitionReferredToTribunal : Bool) : Bool :=
  petitionReferredToTribunal

inductive CertificationRecordItem where
  | officerReportUnder28Or30
  | filedExhibitOrDocument
  | applicableTestimonyRecordingOrNotes
  | tribunalDecision
  | associationMembershipList
  | exhibitOrDocumentIdentifiesEmployeeAffiliation
  deriving DecidableEq, Repr

/-- C-27, s. 35. The affiliation exclusions take precedence over ordinary exhibit or document inclusion. -/
def certificationRecordIncludes : CertificationRecordItem → Bool
  | .associationMembershipList | .exhibitOrDocumentIdentifiesEmployeeAffiliation => false
  | _ => true

inductive CertificationMembershipRecipient where
  | tribunal | tribunalStaff | judgeHearingCertificationJudicialReview | other
  deriving DecidableEq, Repr

/-- C-27, s. 36. This prohibition runs during certification or decertification proceedings. -/
def certificationMembershipDisclosureProhibited
    (duringCertificationOrDecertification : Bool) (recipient : CertificationMembershipRecipient) :
    Bool :=
  duringCertificationOrDecertification && recipient == .other

def certificationMembershipRecipientBoundToSecrecy (becameAwareOfAffiliation : Bool) : Bool :=
  becameAwareOfAffiliation

/-- C-27, s. 36.1. The dues window is relative to the applicable demand, filing,
or registered mailing; the separate satisfaction cutoff uses the demand or filing day. -/
structure CertificationMembershipFacts where
  employeeInUnit : Bool
  signedDatedApplicationNotRevokedBeforeDemandOrFiling : Bool
  personallyPaidDues : Bool
  duesCents : Nat
  withinPrecedingTwelveMonthDuesWindow : Bool
  allConditionsMetByDemandOrFilingDay : Bool

def CertificationMembershipFacts.recognized (facts : CertificationMembershipFacts) : Bool :=
  facts.employeeInUnit && facts.signedDatedApplicationNotRevokedBeforeDemandOrFiling &&
    facts.personallyPaidDues && (200 ≤ facts.duesCents) &&
    facts.withinPrecedingTwelveMonthDuesWindow && facts.allConditionsMetByDemandOrFilingDay

end QuebecLaw.LabourCode
