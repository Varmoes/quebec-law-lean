namespace QuebecLaw.PrivacyRegulations.CommissionReviewApplications

/-- Section 1. Classification under the sections of A-2.1 incorporated by the 1984 rules. -/
inductive DefinedRole where
  | publicBody
  | personInCharge
  | thirdPerson
  deriving DecidableEq

def roleReference : DefinedRole → String
  | .publicBody => "A-2.1, Chapter I"
  | .personInCharge => "A-2.1, s. 8"
  | .thirdPerson => "A-2.1, ss. 25 and 49"

/-- Section 2. A non-juridical day or a Saturday triggers extension to the next juridical day. -/
def deadlineExtended
    (verifiedApplicableVersion expiresOnNonJuridicalDay expiresOnSaturday : Prop) : Prop :=
  verifiedApplicableVersion ∧ (expiresOnNonJuridicalDay ∨ expiresOnSaturday)

/-- Section 3. A defect of form alone cannot invalidate or defeat the proceeding. -/
def formalDefectAloneCannotDefeatProceeding
    (verifiedApplicableVersion proceedingUnderRegulation onlyFormalDefect : Prop) : Prop :=
  verifiedApplicableVersion ∧ proceedingUnderRegulation ∧ onlyFormalDefect

/-- Section 4. Reasons may be included and do not form part of the mandatory particulars. -/
def reviewApplicationParticularsComply
    (verifiedApplicableVersion applicantFullNameAndAddress bodyIdentified : Prop) : Prop :=
  verifiedApplicableVersion ∧ applicantFullNameAndAddress ∧ bodyIdentified

/-- Section 5. Support for a review application depends on whether a decision was supplied. -/
inductive ReviewApplicationSupport where
  | decision (decisionCopyAttached : Prop)
  | failureToRespond (responsePeriodExpired failureAlleged unansweredRequestDateStated : Prop)

def reviewApplicationSupportComplies (verifiedApplicableVersion : Prop) :
    ReviewApplicationSupport → Prop
  | .decision attached => verifiedApplicableVersion ∧ attached
  | .failureToRespond expired alleged dated => verifiedApplicableVersion ∧ expired ∧ alleged ∧ dated

/-- Section 6. The representative signature route requires the representative's particulars. -/
def reviewSignatureComplies
    (verifiedApplicableVersion applicantSigned representativeSigned representativeFullNameAndAddress :
      Prop) : Prop :=
  verifiedApplicableVersion ∧
    (applicantSigned ∨ (representativeSigned ∧ representativeFullNameAndAddress))

/-- Section 7. Filing with or mailing to the Commission duly institutes the application. -/
def applicationDulyInstituted
    (verifiedApplicableVersion filedWithCommission mailedToCommissionAddress : Prop) : Prop :=
  verifiedApplicableVersion ∧ (filedWithCommission ∨ mailedToCommissionAddress)

/-- Section 8. Acknowledgment and notice follow receipt. -/
def receiptNotificationsComply
    (verifiedApplicableVersion receivedReviewApplication
      acknowledgedToApplicantOrRepresentative publicBodyNotified
      thirdPersonApplicable thirdPersonNotified : Prop) : Prop :=
  verifiedApplicableVersion ∧
    (receivedReviewApplication → acknowledgedToApplicantOrRepresentative ∧ publicBodyNotified ∧
      (thirdPersonApplicable → thirdPersonNotified))

/-- Section 9. A request for relief from the section 135 deadline must state reasons for delay. -/
def deadlineReliefReasonsComply (verifiedApplicableVersion reasonsForDelayStated : Prop) : Prop :=
  verifiedApplicableVersion ∧ reasonsForDelayStated

/-- Section 10. Further particulars of the request to be relieved from the deadline. -/
def deadlineReliefParticularsComply
    (verifiedApplicableVersion eventAndDate applicantOrRepresentativeSigned applicantNameAndAddress
      representativeParticularsIfApplicable : Prop) : Prop :=
  verifiedApplicableVersion ∧ eventAndDate ∧ applicantOrRepresentativeSigned ∧
    applicantNameAndAddress ∧ representativeParticularsIfApplicable

end QuebecLaw.PrivacyRegulations.CommissionReviewApplications
