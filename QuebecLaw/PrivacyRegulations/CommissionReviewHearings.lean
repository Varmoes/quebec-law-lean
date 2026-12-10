namespace QuebecLaw.PrivacyRegulations.CommissionReviewHearings

/-- The original rules were published October 3, 1984 and commenced ten days later
under section 29. The version must independently be established for the proceeding. -/
def originalRulesApply (verifiedGoverningVersion : Prop) (date : Nat) : Prop :=
  verifiedGoverningVersion ∧ 19841013 ≤ date

/-- Section 11. Commission may demand material relevant to determining the extension. -/
def extensionMaterialMayBeRequired (originalRulesGovern relevantToExtensionDecision : Prop) :
    Prop :=
  originalRulesGovern ∧ relevantToExtensionDecision

inductive ExtensionDisposition where
  | grant | refuse
  deriving DecidableEq

/-- Section 12. Either disposition is notified in writing to parties or representatives. -/
def extensionDecisionNotificationConforms (originalRulesGovern writtenNotification
    sentToPartiesOrRepresentatives : Prop) (_result : ExtensionDisposition) : Prop :=
  originalRulesGovern ∧ writtenNotification ∧ sentToPartiesOrRepresentatives

/-- Section 13. Holding a hearing is discretionary to allow party observations. -/
def reviewHearingMayBeHeld (originalRulesGovern toLetPartiesPresentObservations : Prop) :
    Prop :=
  originalRulesGovern ∧ toLetPartiesPresentObservations

inductive PreliminaryMeetingPurpose where
  | simplifyOrShortenHearing | defineMattersInIssue | admitFactsOrDocuments
  deriving DecidableEq

/-- Section 14. A meeting may be required before the hearing for one of its listed purposes. -/
def preliminaryMeetingMayBeRequired (originalRulesGovern beforeHearing bothSidesOrRepresentatives :
    Prop) (_purpose : PreliminaryMeetingPurpose) : Prop :=
  originalRulesGovern ∧ beforeHearing ∧ bothSidesOrRepresentatives

/-- Section 15. Notice must be sent at least ten days before the hearing and include the
date expressly specified in French as well as the time and place. -/
def originalHearingNoticeConforms (originalRulesGovern sentToPartiesOrRepresentatives
    specifiesDateTimeAndPlace : Prop) (daysBeforeHearing : Nat) : Prop :=
  originalRulesGovern ∧ sentToPartiesOrRepresentatives ∧ specifiesDateTimeAndPlace ∧
    10 ≤ daysBeforeHearing

/-- Section 16. Failure to appear at opening gives the Commission discretion over disposition. -/
def dispositionAfterNonappearanceAuthorized (originalRulesGovern missingPartyAtOpening :
    Prop) : Prop :=
  originalRulesGovern ∧ missingPartyAtOpening

/-- Section 17. The Commission may allow or initiate a postponement or adjournment. -/
def postponementOrAdjournmentAuthorized (originalRulesGovern grantsRequestedRelief
    commissionActsForCause : Prop) : Prop :=
  originalRulesGovern ∧ (grantsRequestedRelief ∨ commissionActsForCause)

/-- Section 18. Public hearing is the default; a discretionary order under the French
text additionally requires public-order grounds. -/
def hearingPublicByDefault (originalRulesGovern validInCameraOrder : Prop) : Prop :=
  originalRulesGovern ∧ ¬ validInCameraOrder

def frenchTextDiscretionaryInCameraOrderAuthorized (originalRulesGovern commissionOrders
    inInterestOfPublicOrder : Prop) : Prop :=
  originalRulesGovern ∧ commissionOrders ∧ inInterestOfPublicOrder

/-- Section 19. Closed hearing is required where necessary to avoid protected disclosure. -/
def privacyHearingMustBeClosed (originalRulesGovern reviewConcernsPersonalInformationProtection
    necessaryToAvoidDisclosureOfProtectedInformation : Prop) : Prop :=
  originalRulesGovern ∧ reviewConcernsPersonalInformationProtection ∧
    necessaryToAvoidDisclosureOfProtectedInformation

/-- Section 20. The applicant's absence and closed hearing are separate conditions. -/
def restrictedDocumentExaminationAuthorized (originalRulesGovern publicBodyOrThirdPerson
    allegesCoveredDivisionIIRestriction applicantAbsent hearingInCamera : Prop) : Prop :=
  originalRulesGovern ∧ publicBodyOrThirdPerson ∧ allegesCoveredDivisionIIRestriction ∧
    applicantAbsent ∧ hearingInCamera

end QuebecLaw.PrivacyRegulations.CommissionReviewHearings
