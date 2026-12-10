import QuebecLaw.AccessAndPrivacy.RequestProcedure

namespace QuebecLaw.AccessAndPrivacy.PersonalRequestDecisions

open RequestProcedure

inductive ApplicantCapacity where
  | personConcerned
  | representative
  | heir
  | successor
  | liquidator
  | lifeInsuranceBeneficiary
  | deathBenefitBeneficiary
  | parentalAuthority
  | spouseUnder88_0_1
  | closeRelativeUnder88_0_1

/-- Section 94. The formal request track is available to a natural person who proves
one of the statutory capacities. A qualifying spouse or relative must satisfy section 88.0.1. -/
def requestMayBeConsidered (form : RequestForm) (naturalPerson : Prop)
    (provedCapacity : ApplicantCapacity → Prop) : Prop :=
  isWritten form ∧ naturalPerson ∧ ∃ capacity, provedCapacity capacity

/-- Section 94. The highest authority must promptly forward a misdirected request when the
personal-information protection function was delegated under section 8. -/
def personalInformationForwardingRequired (toHighestAuthority protectionFunctionDelegated : Prop) :
    Prop :=
  toHighestAuthority ∧ protectionFunctionDelegated

/-- Section 95. A release request about information outside a personal information file
must be specific enough for retrieval. -/
def retrievalPrecisionRequirementMet (inPersonalInformationFile preciseEnoughToRetrieve : Prop) :
    Prop :=
  ¬ inPersonalInformationFile → preciseEnoughToRetrieve

/-- Section 95. The officer assists in identifying the likely document on either trigger. -/
def identificationAssistanceRequired (preciseEnoughToRetrieve requestedAssistance : Prop) :
    Prop :=
  ¬ preciseEnoughToRetrieve ∨ requestedAssistance

/-- Section 97. The notice includes the same five particulars as a section 46 receipt notice. -/
def receiptNoticeComplies (notice : ReceiptNotice) : Prop :=
  receiptNoticeSatisfiesSection46 notice

/-- Section 98. Conditions for the exception to the ordinary twenty-day deadline. -/
def personalRequestExtensionValid (extraDays : Nat)
    (normalOperationsWouldBeImpeded electedBeforeExpiry writtenNoticeWithinInitialPeriod : Prop) :
    Prop :=
  extensionMeetsSection47 extraDays normalOperationsWouldBeImpeded electedBeforeExpiry
    writtenNoticeWithinInitialPeriod

/-- Section 98. Only a procedurally valid extension can justify a reply outside twenty days. -/
def withinResponsePeriod (daysAfterReceipt extraDays : Nat) (extensionValid : Prop) : Prop :=
  daysAfterReceipt ≤ regularResponsePeriodDays ∨
    (extensionValid ∧ extraDays ≤ maximumExtensionDays ∧
      daysAfterReceipt ≤ regularResponsePeriodDays + extraDays)

/-- Section 100. Reasons and an enabling provision are required for a denial. -/
def denialExplanationComplies (givesReasons citesActProvision helpRequested helpGiven : Prop) :
    Prop :=
  givesReasons ∧ citesActProvision ∧ (helpRequested → helpGiven)

/-- Section 101. Required form, dispatch and review information for decisions. -/
def decisionDeliveryComplies
    (inWriting copySent refusal refusalProvisionTextAttached reviewNoticeAndDeadline : Prop) :
    Prop :=
  inWriting ∧ copySent ∧ (refusal → refusalProvisionTextAttached) ∧ reviewNoticeAndDeadline

/-- Section 102. Missing the applicable deadline is a reviewable deemed denial. -/
def deemedDenial (replyWithinApplicableDeadline : Prop) : Prop :=
  ¬ replyWithinApplicableDeadline

/-- Section 102.1. An access request triggers retention until statutory recourses can be exhausted. -/
def retentionRequired (informationSubjectToAccessRequest recoursesStillAvailable : Prop) : Prop :=
  informationSubjectToAccessRequest ∧ recoursesStillAvailable

/-- Section 103. The two divisions of the Commission d’accès à l’information. -/
inductive CommissionDivision where
  | oversight
  | adjudication

end QuebecLaw.AccessAndPrivacy.PersonalRequestDecisions
