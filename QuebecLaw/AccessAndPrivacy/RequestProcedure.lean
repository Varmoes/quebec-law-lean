namespace QuebecLaw.AccessAndPrivacy.RequestProcedure

inductive RequestForm where
  | oral
  | paper
  | technological
  deriving DecidableEq

def isWritten : RequestForm → Prop
  | .oral => False
  | .paper | .technological => True

def requestReceivable (preciseEnoughToLocate : Prop) : Prop :=
  preciseEnoughToLocate

def identificationAssistanceRequired (preciseEnoughToLocate assistanceRequested : Prop) : Prop :=
  ¬ preciseEnoughToLocate ∨ assistanceRequested

def promptTransmissionRequired (form : RequestForm)
    (addressedToHighestAuthority accessFunctionDelegated : Prop) : Prop :=
  isWritten form ∧ addressedToHighestAuthority ∧ accessFunctionDelegated

def oralRequestAdviceRequired (form : RequestForm) : Prop :=
  form = .oral

def decisionEligibleByFormForReview (form : RequestForm) : Prop :=
  isWritten form

structure ReceiptNotice where
  written : Prop
  statesReceiptDate : Prop
  statesProcessingDeadline : Prop
  statesEffectOfMissingDeadline : Prop
  describesReviewProceeding : Prop

def receiptNoticeSatisfiesSection46 (notice : ReceiptNotice) : Prop :=
  notice.written ∧ notice.statesReceiptDate ∧ notice.statesProcessingDeadline ∧
    notice.statesEffectOfMissingDeadline ∧ notice.describesReviewProceeding

def receiptNoticeRequired (form : RequestForm) : Prop :=
  isWritten form

inductive Response where
  | grantAccess
  | grantAccessWithReasonableAccommodation
  | stateAccessConditions
  | stateRecordNotHeldOrAccessUnavailable
  | identifyOtherPublicBody
  | stateExistenceCannotBeConfirmed
  | stateChapterDoesNotApply
  | announcePublicNotice
  | announceApplicationToDisregardRequest
  deriving DecidableEq

def regularResponsePeriodDays : Nat := 20

def maximumExtensionDays : Nat := 10

def extensionMeetsSection47 (days : Nat)
    (normalOperationsWouldBeImpeded electedBeforeExpiry writtenNoticeWithinInitialPeriod : Prop) :
    Prop :=
  normalOperationsWouldBeImpeded ∧ electedBeforeExpiry ∧
    writtenNoticeWithinInitialPeriod ∧ days ≤ maximumExtensionDays

end QuebecLaw.AccessAndPrivacy.RequestProcedure
