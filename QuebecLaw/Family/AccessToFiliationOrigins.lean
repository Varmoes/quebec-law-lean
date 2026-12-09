namespace QuebecLaw.Family

inductive FiliationOriginsRecordHolder where
  | assistedProcreationCentre
  | professional
  | publicBody
  | other

inductive FiliationOriginsConsultationPurpose where
  | study
  | teaching
  | research
  | publicInquiry
  | other

/-- Article 542. The scope input describes personal information or documents concerning the
    child's origins and involving a contribution by a third person. -/
def originsRecordsConfidentialByDefault
    (holder : FiliationOriginsRecordHolder) (recordsInScope contraryLegalProvision : Bool) :
    Bool :=
  recordsInScope && !contraryLegalProvision && match holder with
    | .other => false
    | _ => true

def courtMayAllowOriginsRecordsConsultation
    (purpose : FiliationOriginsConsultationPurpose)
    (recordsInScope childAnonymous contributorAnonymous projectParentsAnonymous : Bool) :
    Bool :=
  recordsInScope && childAnonymous && contributorAnonymous && projectParentsAnonymous &&
    match purpose with
    | .other => false
    | _ => true

inductive OriginsRequester where
  | personBornWithThirdPersonContribution (age : Nat) (requisiteApproval : Bool)
  | descendantOfPersonBornWithThirdPersonContribution (age : Nat)
      (firstDegree originPersonDeceased : Bool)
  | other

/-- Articles 542.1 and 542.4. Record-specific requirements are checked separately. -/
def OriginsRequester.eligible : OriginsRequester → Bool
  | .personBornWithThirdPersonContribution age requisiteApproval =>
    decide (14 ≤ age) || requisiteApproval
  | .descendantOfPersonBornWithThirdPersonContribution age firstDegree originPersonDeceased =>
    decide (14 ≤ age) && firstDegree && originPersonDeceased
  | .other => false

inductive OriginsRecordKind where
  | contributorName
  | prescribedProfile
  | contactInformation
  | qualifyingDocumentCopy

inductive OriginsContactStatus where
  | unrestricted
  | veto
  | conditionalContact
  deriving DecidableEq

inductive OriginsDisclosure where
  | unavailable
  | disclose
  | discloseNameSubjectToContactTerms
  | provideCopyWithContactDetailsRemoved
  deriving DecidableEq

structure OriginsDisclosureFacts where
  requester : OriginsRequester
  requestToDesignatedAuthority : Bool
  sourceAvailableAndApplicableRequirementsMet : Bool
  contributorDeceased : Bool
  contactStatus : OriginsContactStatus
  contactDisclosurePermittedUnderForeignSurrogacyRule : Bool

/-- Articles 542.1, 542.4 and 542.6–542.8. A qualifying document is an applicable
    surrogacy agreement, filiation judgment, other judicial-file document or prescribed document. -/
def OriginsDisclosureFacts.disposition (facts : OriginsDisclosureFacts) (kind : OriginsRecordKind) :
    OriginsDisclosure :=
  if !(facts.requester.eligible && facts.requestToDesignatedAuthority &&
      facts.sourceAvailableAndApplicableRequirementsMet) then .unavailable
  else
    let contactDetailsRedacted := facts.contactStatus == .veto ||
      !facts.contactDisclosurePermittedUnderForeignSurrogacyRule
    match kind with
    | .contributorName =>
      if facts.contactStatus == .unrestricted then .disclose
      else .discloseNameSubjectToContactTerms
    | .prescribedProfile => .disclose
    | .contactInformation => if contactDetailsRedacted || facts.contributorDeceased then .unavailable else .disclose
    | .qualifyingDocumentCopy =>
      if contactDetailsRedacted then .provideCopyWithContactDetailsRemoved else .disclose

/-- Article 542.2. Disclosure rules cover name, profile, contact information and documents. -/
def parentMustExplainThirdPersonContributionAndDisclosureRules
    (childBornWithThirdPersonContribution : Bool) : Bool :=
  childBornWithThirdPersonContribution

/-- Article 542.3. A register entry is necessary for the modeled disclosure duty. -/
def authorityMustConfirmOriginsAndExplainDisclosureRules
    (age : Nat) (bornOfAssistedProcreationWithThirdPersonContribution
      requestedFromDesignatedAuthority informationAvailableInRegister : Bool) : Bool :=
  decide (14 ≤ age) && bornOfAssistedProcreationWithThirdPersonContribution &&
    requestedFromDesignatedAuthority && informationAvailableInRegister

/-- Article 542.5. First-request notification gives an opportunity to express contact wishes. -/
def authorityMustNotifyContributorOfFirstRequest (firstRequestAboutContributor : Bool) : Bool :=
  firstRequestAboutContributor

def originDisclosureCreatesContactVetoByLaw
    (firstRequestProcess disclosingName contributorUntraceable
      contributorIncapableOfExpressingWill : Bool) : Bool :=
  firstRequestProcess && disclosingName &&
    (contributorUntraceable || contributorIncapableOfExpressingWill)

def contributorMustBeOfferedVetoChoice
    (vetoCreatedByLaw contributorFoundOrRegainedCapacity : Bool) : Bool :=
  vetoCreatedByLaw && contributorFoundOrRegainedCapacity

def contributorMayWithdrawVetoByNotification
    (vetoRegisteredFollowingFirstRequest notifiedDesignatedAuthority : Bool) : Bool :=
  vetoRegisteredFollowingFirstRequest && notifiedDesignatedAuthority

/-- Article 542.7. Punitive damages are a possible remedy, subject to adjudication. -/
def disclosureConditionViolationEngagesLiabilityAndMayLeadToPunitiveDamages
    (receivedNameSubjectToContactTerms violatedThoseTerms : Bool) : Bool :=
  receivedNameSubjectToContactTerms && violatedThoseTerms

/-- Article 542.8. When applicable, the law of the State of domicile can displace the consent
    condition. Its actual effect on disclosure is supplied. -/
inductive ForeignSurrogacyContactLaw where
  | consentConditionApplies
  | permitsWithoutConsent
  | barsDisclosure

def foreignSurrogacyContactRulePermitsDisclosure
    (requestConcernsSurrogateDomiciledOutsideQuebec consent : Bool)
    (law : ForeignSurrogacyContactLaw) : Bool :=
  !requestConcernsSurrogateDomiciledOutsideQuebec || match law with
    | .consentConditionApplies => consent
    | .permitsWithoutConsent => true
    | .barsDisclosure => false

/-- Article 542.9. The referral concerns a provider designated by the responsible Minister. -/
def authorityMustOfferOriginsSupportAndRefer
    (seekingEntitledRecordsOrSubjectOfRequest needExpressedToDesignatedAuthority : Bool) :
    Bool :=
  seekingEntitledRecordsOrSubjectOfRequest && needExpressedToDesignatedAuthority

end QuebecLaw.Family
