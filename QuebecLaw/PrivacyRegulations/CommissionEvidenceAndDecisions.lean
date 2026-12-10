namespace QuebecLaw.PrivacyRegulations.CommissionEvidenceAndDecisions

/-- Section 21. A reopening order may be made before the decision. -/
def reopeningOrderAvailable (decisionAlreadyMade : Prop) : Prop := ¬ decisionAlreadyMade

def reopeningNoticeCompliant (reopeningOrdered orderCommunicatedToParties : Prop) : Prop :=
  reopeningOrdered → orderCommunicatedToParties

/-- Section 22. The Commission has separate evidence and document-production powers. -/
def evidenceMayBeAdmitted (commissionDeemsBestServesJustice : Prop) : Prop :=
  commissionDeemsBestServesJustice

def productionMayBeRequired (commissionDeemsDocumentNecessary : Prop) : Prop :=
  commissionDeemsDocumentNecessary

/-- Section 23. Summons and testimony under oath may follow either form of initiative. -/
def witnessMayBeSummonedAndCompelled (commissionOwnInitiative applicationMade : Prop) :
    Prop :=
  commissionOwnInitiative ∨ applicationMade

/-- Section 24. The Commission may require witnesses to testify separately. -/
def witnessesMayBeSeparated (commissionDeemsExpedient : Prop) : Prop :=
  commissionDeemsExpedient

/-- Section 25. The incorporated witness indemnity rules fix the amount. -/
def mayPayWitnessIndemnity (personRequiredToAppear amountFixedUnderIncorporatedRegulation :
    Prop) : Prop :=
  personRequiredToAppear ∧ amountFixedUnderIncorporatedRegulation

inductive RecordingMethod where
  | mechanical
  | shorthand
  | stenotype
  | other
  deriving DecidableEq

/-- Section 26. Recording at a party's expense remains subject to section 20. -/
def reviewRecordingPermitted (partyBearsExpense compliesWithSection20 : Prop)
    (method : RecordingMethod) : Prop :=
  partyBearsExpense ∧ compliesWithSection20 ∧ method ≠ .other

/-- Section 27. Hearing members render the Commission's reasoned written decision. -/
def reviewDecisionCompliant (renderedByHearingMembers inWriting givesReasons : Prop) : Prop :=
  renderedByHearingMembers ∧ inWriting ∧ givesReasons

inductive DeliveryMethod where
  | registeredMail
  | certifiedMail
  | other

/-- Section 28. Alternative delivery must establish the date of receipt. -/
def decisionCopyDeliveryMethodCompliant (method : DeliveryMethod)
    (providesEvidenceOfReceiptDate : Prop) : Prop :=
  match method with
  | .registeredMail | .certifiedMail => True
  | .other => providesEvidenceOfReceiptDate

def decisionRecordAndDeliveryCompliant (secretaryRetainsOriginal trueCopyToEachPartyOrRepresentative
    requiredDeliveryMethodForEachCopy : Prop) : Prop :=
  secretaryRetainsOriginal ∧ trueCopyToEachPartyOrRepresentative ∧ requiredDeliveryMethodForEachCopy

/-- Section 29. The Gazette was published on October 3, 1984. -/
def commencementDate : Nat := 19841013

/-- Date values are valid Gregorian YYYYMMDD dates. Version applicability remains an input. -/
def applicableGazetteVersion (date : Nat) (operativeVersionVerified : Prop) : Prop :=
  commencementDate ≤ date ∧ operativeVersionVerified

end QuebecLaw.PrivacyRegulations.CommissionEvidenceAndDecisions
