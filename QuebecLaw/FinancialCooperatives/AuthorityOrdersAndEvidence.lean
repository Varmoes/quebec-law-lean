namespace QuebecLaw.FinancialCooperatives.AuthorityOrdersAndEvidence

/-- Section 565.1. Ordinary AMF guideline recipient classes. -/
def ordinaryGuidelineScope
    (allCooperatives classOfCooperatives creditUnions theirFederation : Prop) : Prop :=
  allCooperatives ∨ classOfCooperatives ∨ creditUnions ∨ theirFederation

/-- Section 566. Guidelines concern measures to meet obligations, while instructions state obligations, in AMF’s opinion. -/
def guidelineOrInstructionProperSubject
    (isGuideline measuresForMeetingActObligations describesIncumbentActObligations : Prop) : Prop :=
   (isGuideline → measuresForMeetingActObligations) ∧ (¬ isGuideline → describesIncumbentActObligations)

/-- Section 567. Cessation or corrective order on deficient performance, including group and third-person routes. -/
def remedialOrderAvailable
    (authorityFindsDeficientPerformance cooperativeOrFund groupFederationForMultipleGroupEntities thirdPersonActsOnBehalf : Prop) : Prop :=
  authorityFindsDeficientPerformance ∧ (cooperativeOrFund ∨ groupFederationForMultipleGroupEntities ∨ thirdPersonActsOnBehalf)

/-- Section 569. AMF may direct qualifying boards to remedy statutory failure. -/
def boardRemedialOrderAvailable
    (coveredSupervisionOrEthicsBoard authorityFindsFunctionsExercisedContraryToAct : Prop) : Prop :=
  coveredSupervisionOrEthicsBoard ∧ authorityFindsFunctionsExercisedContraryToAct

/-- Section 569.1. At least 15 days’ written notice with specified contents and applicable group, federation and principal recipients. -/
def ordinaryOrderNoticeCompliant
    (advanceDays : Nat) (writtenStatutoryNoticeToContravener reasonsAndProposedDateAndObservationRights memberFederationApplies noticeToMemberFederation actsOnBehalf noticeToCooperativeOrFund belongsToCooperativeGroup noticeToGroupFederation : Prop) : Prop :=
  15 ≤ advanceDays ∧ writtenStatutoryNoticeToContravener ∧ reasonsAndProposedDateAndObservationRights ∧ (memberFederationApplies → noticeToMemberFederation) ∧ (actsOnBehalf → noticeToCooperativeOrFund) ∧ (belongsToCooperativeGroup → noticeToGroupFederation)

/-- Section 570. Reasons, transmission to applicable board members, and effectiveness on service or indicated later date. -/
def ordinaryOrderFormAndEffect
    (serviceDay effectiveDay : Nat) (reasons sentToAllApplicableBoardRecipients laterEffectiveDaySpecified : Prop) : Prop :=
  reasons ∧ sentToAllApplicableBoardRecipients ∧ (effectiveDay = serviceDay ∨ (serviceDay < effectiveDay ∧ laterEffectiveDaySpecified))

/-- Section 571. Provisional order without prior notice, with reasons, service and 15-day maximum. -/
def provisionalOrderAvailable
    (durationDays : Nat) (authorityConsidersDelayPotentiallyPrejudicial statesReasons effectiveOnService : Prop) : Prop :=
  durationDays ≤ 15 ∧ authorityConsidersDelayPotentiallyPrejudicial ∧ statesReasons ∧ effectiveOnService

/-- Section 572. AMF may amend or revoke its orders under the division. -/
def authorityMayAmendOrRevoke
    (orderIssuedByAuthorityUnderDivision : Prop) : Prop :=
  orderIssuedByAuthorityUnderDivision

/-- Section 573. AMF may seek Superior Court injunction by action. -/
def authorityInjunctionAvailable
    (matterRelatesToAct applicationToSuperiorCourt : Prop) : Prop :=
  matterRelatesToAct ∧ applicationToSuperiorCourt

/-- Section 573.1. AMF may intervene on own initiative without notice. -/
def authorityMayInterveneWithoutNotice
    (proceedingRelatesToActProvision : Prop) : Prop :=
  proceedingRelatesToActProvision

/-- Section 573.2. Court application to cancel or suspend contract, with depositor-interest balancing and ten-year limit. -/
def contractReliefApplicationAvailable
    (contractMadeByCooperativeContraryToAct depositorInterest depositorInterestPrevailsOverAffectedPersonsLegalSecurity beforeOrAtEndOfTenthYearFromEffect : Prop) : Prop :=
  contractMadeByCooperativeContraryToAct ∧ depositorInterest ∧ depositorInterestPrevailsOverAffectedPersonsLegalSecurity ∧ beforeOrAtEndOfTenthYearFromEffect

/-- Section 584. AMF has custody of registers and records required under the Act. -/
def authorityCustody
    (registerOrRecordRequiredForActAdministration : Prop) : Prop :=
  registerOrRecordRequiredForActAdministration

/-- Section 585. Authenticity of listed Authority documents. -/
def authorityDocumentAuthentic
    (authorityCertificate attachedArticlesCopy documentIssuedByAuthorityUnderAct : Prop) : Prop :=
  authorityCertificate ∨ attachedArticlesCopy ∨ documentIssuedByAuthorityUnderAct

/-- Section 586. Authority may complete or correct certificate. -/
def authorityMayCorrectCertificate
    (certificateIncomplete certificateContainsError : Prop) : Prop :=
  certificateIncomplete ∨ certificateContainsError

/-- Section 587. A materially changed certificate must be copied to the cooperative. -/
def correctedCertificateNoticeRequired
    (completedOrCorrectedCertificate materiallyAmendsPriorCertificate : Prop) : Prop :=
  completedOrCorrectedCertificate ∧ materiallyAmendsPriorCertificate

/-- Section 588. Certified reproduction may prove original in proceedings. -/
def certifiedReproductionSufficient
    (bookDocumentOrderOrRegisterInAuthorityOrRegistrarPossession copyOrExtract certifiedByAppropriateStatutoryOfficer : Prop) : Prop :=
  bookDocumentOrderOrRegisterInAuthorityOrRegistrarPossession ∧ copyOrExtract ∧ certifiedByAppropriateStatutoryOfficer

/-- Section 589. Staff affidavit proves signature and signatory capacity. -/
def affidavitProvesSignatureAndCapacity
    (affidavitFromAuthorityStaff producedInCourt : Prop) : Prop :=
  affidavitFromAuthorityStaff ∧ producedInCourt

/-- Section 589.1. Protection from prosecution based on qualifying good-faith reporting to AMF. -/
def goodFaithInformationProsecutionProtection
    (prosecutionBasedOnInformationGivenToAuthority informationGivenInGoodFaith informationGivenInAccordanceWithAct : Prop) : Prop :=
  prosecutionBasedOnInformationGivenToAuthority ∧ informationGivenInGoodFaith ∧ informationGivenInAccordanceWithAct

inductive GroupGuidelineEdition where
  | french
  | english

/-- Section 565.1. The archives identify different issuers of group-wide guidelines. -/
def groupGuidelineIssuerAllowed (edition : GroupGuidelineEdition)
    (authorityIssues federationIssues concernsAllGroupLegalPersons : Prop) : Prop :=
  concernsAllGroupLegalPersons ∧
    (match edition with
      | .french => authorityIssues
      | .english => federationIssues)

def guidelinePublicationCompliant (general impersonal copySentToMinisterBeforePublication
    authorityPublishesInBulletin : Prop) : Prop :=
  general ∧ impersonal ∧ copySentToMinisterBeforePublication ∧ authorityPublishesInBulletin

/-- Section 571. Observations after receiving a provisional order. -/
def provisionalOrderObservationsTimely (daysAfterReceipt : Nat) : Prop :=
  daysAfterReceipt ≤ 6

/-- Section 573. Security cannot be required of the AMF in such an action. -/
def authorityInjunctionSecurityExempt (authorityMakesSection573Application : Prop) : Prop :=
  authorityMakesSection573Application

/-- Section 573.2. Officer participation gates a discretionary solidary payment order. -/
def officerSolidaryOrderAvailable (officer contractQualifies party authorized otherwiseFacilitated :
    Prop) : Prop :=
  officer ∧ contractQualifies ∧ (party ∨ authorized ∨ otherwiseFacilitated)

/-- Section 585. An authorized signed copy proves custody and stands in place of the original. -/
def signedCopyEquivalentToOriginal (signedByPresidentAndDirectorGeneral
    signedByBylawAuthorizedStaff : Prop) : Prop :=
  signedByPresidentAndDirectorGeneral ∨ signedByBylawAuthorizedStaff

def signaturePresumed (purportsToBearQualifyingSignature contraryProof : Prop) : Prop :=
  purportsToBearQualifyingSignature ∧ ¬ contraryProof

/-- Section 586. Corrected certificate relates back to the proper issue date. -/
def correctedCertificateIssueDate (dateShown : Nat) (dateThatShouldHaveBeenShown : Option Nat) :
    Nat :=
  dateThatShouldHaveBeenShown.getD dateShown

def correctedCertificateRegistrationCompliant (authoritySentCertifiedCopy registrarDepositedCopy :
    Prop) : Prop :=
  authoritySentCertifiedCopy ∧ registrarDepositedCopy

end QuebecLaw.FinancialCooperatives.AuthorityOrdersAndEvidence
