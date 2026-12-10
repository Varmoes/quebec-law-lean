/-! Partial Highway Safety Code proceedings, notices and proof. -/
namespace QuebecLaw.HighwaySafety.ProceedingsAndProof

/-- Section 585, second paragraph. Trigger for attributing the payment to the served defendant. -/
def paymentAttributedToServedDefendant (paymentDeemed statementServedOnDefendant : Prop) : Prop :=
  paymentDeemed ∧ statementServedOnDefendant

inductive CourtNoticeEvent where
  | convictionWithLicenceOrClassEffect | code165 | code166
  | automobileInsurance186 | automobileInsurance187 | automobileInsurance191
  | automobileInsurance192 | criminalConveyanceProhibition | order5511 | endOfOrder5511 | other

def CourtNoticeEvent.requiresNotice : CourtNoticeEvent → Prop
  | .other => False
  | _ => True

/-- Section 587, third paragraph. Alcohol level stated in the decision, mg per 100 ml. -/
def alcoholLevelMentionRequired (decisionStatesLevelForSection180 : Prop) (level : Nat) : Prop :=
  decisionStatesLevelForSection180 ∧ 160 ≤ level

inductive HeavyCaseEvent where
  | statementIssued | conviction | other

def HeavyCaseEvent.reportable : HeavyCaseEvent → Prop
  | .statementIssued | .conviction => True
  | .other => False

inductive DelayProtectedNotice where
  | section112 | section51956 | section586 | section587 | other

def DelayProtectedNotice.delayImmaterial : DelayProtectedNotice → Prop
  | .other => False
  | _ => True

inductive AgentCaseConvictionChoice where
  | owner | agent | both

/-- Section 592, second paragraph. Alternatives open to the court in the statutory
agent-driver case once the qualifying case has been established. -/
def agentCaseChoicePermitted (qualifyingAgentDriverCaseEstablished : Prop)
    (_ : AgentCaseConvictionChoice) : Prop :=
  qualifyingAgentDriverCaseEstablished



/-- Section 573.1. Société institutes proceedings for Code duties or fees. -/
def recoveryProceedingCompliant
    (seeksCodeDutiesOrFees institutedBySociete : Prop) : Prop :=
  seeksCodeDutiesOrFees → institutedBySociete

/-- Section 576. Municipal parking authority may act under the chapter for alleged Code parking infractions. -/
def municipalParkingEnforcementActAuthorized
    (councilAuthorizedParkingBylawEnforcement allegedCodeParkingInfraction peaceOfficerActUnderChapter : Prop) : Prop :=
  councilAuthorizedParkingBylawEnforcement ∧ allegedCodeParkingInfraction ∧ peaceOfficerActUnderChapter

/-- Section 583. Omission or error concerning demerit points creates no bar to entry of the correct number. -/
def demeritEntryUnaffectedByStatementDefect
    (correctNumberOfPoints independentEntryConditionsMet : Prop) (_omissionOrErrorInStatement : Prop) : Prop :=
  correctNumberOfPoints ∧ independentEntryConditionsMet

/-- Section 585. Payment effective on receipt of proper amount by prosecutor or designee, with defendant attribution modeled separately. -/
def paymentDeemedMade
    (properAmountReceived recipientIsProsecutor recipientDesignatedByProsecutor : Prop) : Prop :=
  properAmountReceived ∧ (recipientIsProsecutor ∨ recipientDesignatedByProsecutor)

/-- Section 586. Payment recipient must notify Société of qualifying payment. -/
def paymentRecipientNoticeRequired
    (acceptedOffencePayment convictionEntailsLicenceSuspensionOrCancellation convictionEntailsRegistrationSuspension : Prop) : Prop :=
  acceptedOffencePayment ∧ (convictionEntailsLicenceSuspensionOrCancellation ∨ convictionEntailsRegistrationSuspension)

/-- Section 587. Notice for specified convictions and orders or termination, with the section 180 alcohol reporting threshold modeled separately. -/
def courtNoticeRequired
    (clerkOrPersonUnderClerkAuthority : Prop) (event : CourtNoticeEvent) : Prop :=
  clerkOrPersonUnderClerkAuthority ∧ event.requiresNotice

/-- Section 587.1. Responsible official gives notice of a qualifying statement of offence or conviction. -/
def heavyVehicleCaseNoticeRequired
    (responsibleStatutoryOfficer : Prop) (event : HeavyCaseEvent) (titleVIII1OwnerOrOperator heavyVehicleDriverCase : Prop) : Prop :=
  responsibleStatutoryOfficer ∧ event.reportable ∧ (titleVIII1OwnerOrOperator ∨ heavyVehicleDriverCase)

/-- Section 588. Notices under sections 112, 586 and 587 within 30 days of judgment, with required information and form. -/
def convictionNoticeCompliant
    (daysFromConvictionJudgment : Nat) (requiredInformationIncluded prescribedFormAndParticulars : Prop) : Prop :=
  daysFromConvictionJudgment ≤ 30 ∧ requiredInformationIncluded ∧ prescribedFormAndParticulars

/-- Section 589. Société document proves its contents absent contrary evidence. -/
def documentProvesContents
    (issuedBySociete recordsPaymentAlcoholLevelOrConviction contraryEvidence : Prop) : Prop :=
  issuedBySociete ∧ recordsPaymentAlcoholLevelOrConviction ∧ ¬ contraryEvidence

/-- Section 590. Delay alone leaves decision authority intact for the four listed notices. -/
def delayDoesNotBarDecision
    (notice : DelayProtectedNotice) (transmissionLate : Prop) : Prop :=
  transmissionLate → notice.delayImmaterial

/-- Section 592. Registered-owner liability, possession defence, driver or passenger restriction and photo exception. Separate predicate captures choice of conviction in agent case. -/
def registeredOwnerMayBeConvicted
    (registeredOwner qualifyingOffenceCommittedWithVehicle provedUnconsentedThirdPartyPossession listedOffenceOrEquivalent detectedBySystemPhotographs ownerDrove ownerRodeWithDrivingAgent : Prop) : Prop :=
  registeredOwner ∧ qualifyingOffenceCommittedWithVehicle ∧ ¬ provedUnconsentedThirdPartyPossession ∧ ((listedOffenceOrEquivalent ∧ ¬ detectedBySystemPhotographs) → ownerDrove ∨ ownerRodeWithDrivingAgent)

/-- Section 592.0.1. Transponder registrant may be convicted under section 417.2 subject to the possession defence. -/
def transponderRegistrantMayBeConvicted
    (transponderRegisteredToPerson section4172Offence establishedUnconsentedThirdPartyPossessionOfTransponder : Prop) : Prop :=
  transponderRegisteredToPerson ∧ section4172Offence ∧ ¬ establishedUnconsentedThirdPartyPossessionOfTransponder

/-- Section 592.0.2. Partner account holder may be convicted under section 417.2 subject to the vehicle possession defence. -/
def partnerAccountHolderMayBeConvicted
    (partnerCustomerAccountHeld section4172Offence establishedUnconsentedThirdPartyPossessionOfAssociatedVehicle : Prop) : Prop :=
  partnerCustomerAccountHeld ∧ section4172Offence ∧ ¬ establishedUnconsentedThirdPartyPossessionOfAssociatedVehicle

end QuebecLaw.HighwaySafety.ProceedingsAndProof
