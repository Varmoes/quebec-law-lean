namespace QuebecLaw.Obligations

def article2712FormalitiesMet (chargesGrantorClaimAgainstThirdPerson
    claimSecuredByRegisteredHypothec outerHypothecPublishedByRegistration
    copyOfCertifiedStatementGivenToClaimDebtor : Bool) : Bool :=
  chargesGrantorClaimAgainstThirdPerson && claimSecuredByRegisteredHypothec &&
    outerHypothecPublishedByRegistration && copyOfCertifiedStatementGivenToClaimDebtor

inductive Article2713Claimant where
  | creditor
  | grantor
  | other
  deriving Repr, DecidableEq

def article2713MaySueToRecoverHypothecatedClaim (claimant : Article2713Claimant)
    (otherPartyImpleaded : Bool) : Bool :=
  claimant != .other && otherPartyImpleaded

structure Article2713_1ClaimFacts where
  requiresPaymentInRespectOfMoney : Bool
  representedByNegotiableInstrument : Bool
  securityOrSecurityEntitlementUnderTransferAct : Bool
  arisesFromDeliveryOfDeterminateCurrencyReturnableByManifestIntent : Bool
  deriving Repr

def Article2713_1ClaimFacts.isMonetaryClaim (facts : Article2713_1ClaimFacts) : Bool :=
  facts.requiresPaymentInRespectOfMoney && !facts.representedByNegotiableInstrument &&
    !facts.securityOrSecurityEntitlementUnderTransferAct &&
    !facts.arisesFromDeliveryOfDeterminateCurrencyReturnableByManifestIntent

/-- This checks delivery and holding, rather than every requirement for constitution or opposability. -/
def Article2713_1ClaimFacts.deliveryAndHoldingMetByControl (facts : Article2713_1ClaimFacts)
    (creditorObtainedControlUnderApplicableProvisions : Bool) : Bool :=
  facts.isMonetaryClaim && creditorObtainedControlUnderApplicableProvisions

inductive Article2713_2ClaimDebtor where
  | creditor
  | thirdPerson
  | other
  deriving Repr, DecidableEq

def article2713_2EligibleForControl (grantorHoldsQualifyingMonetaryClaim : Bool)
    (claimDebtor : Article2713_2ClaimDebtor) : Bool :=
  grantorHoldsQualifyingMonetaryClaim && (claimDebtor != .other)

def article2713_3ObtainsControl (grantorHoldsQualifyingClaimAgainstCreditor
    grantorConsentedToClaimSecuringPerformanceTowardCreditor : Bool) : Bool :=
  grantorHoldsQualifyingClaimAgainstCreditor &&
    grantorConsentedToClaimSecuringPerformanceTowardCreditor

inductive Article2713_4ThirdPersonClaim where
  | financialAccountCreditBalance (thirdPersonMaintainsAccountForGrantor : Bool)
  | moneyTransferredByGrantorToThirdPersonToSecurePerformanceTowardCreditor
  | other
  deriving Repr, DecidableEq

structure Article2713_4ControlFacts where
  grantorHasQualifyingMonetaryClaimAgainstThirdPerson : Bool
  claim : Article2713_4ThirdPersonClaim
  creditorGrantorAndThirdPersonArePartiesToAgreement : Bool
  thirdPersonAgreedToFollowInstructionsWithoutAdditionalGrantorConsent : Bool
  creditorBecameAccountHolder : Bool
  deriving Repr

def Article2713_4ControlFacts.controlObtained (facts : Article2713_4ControlFacts) : Bool :=
  let agreementEligible := match facts.claim with
    | .financialAccountCreditBalance maintainedForGrantor => maintainedForGrantor
    | .moneyTransferredByGrantorToThirdPersonToSecurePerformanceTowardCreditor => true
    | .other => false
  let holderRoute := match facts.claim with
    | .financialAccountCreditBalance _ => facts.creditorBecameAccountHolder
    | _ => false
  facts.grantorHasQualifyingMonetaryClaimAgainstThirdPerson &&
    (holderRoute || (agreementEligible && facts.creditorGrantorAndThirdPersonArePartiesToAgreement &&
      facts.thirdPersonAgreedToFollowInstructionsWithoutAdditionalGrantorConsent))

def article2713_5ThirdPersonMustEnterAgreement : Bool := false

def article2713_5ThirdPersonMustConfirmAgreementExistence
    (grantorRequestedConfirmation : Bool) : Bool :=
  grantorRequestedConfirmation

structure Article2713_6FinancialAccountFacts where
  securitiesAccountUnderTransferAct : Bool
  amountsOfMoneyAreOrMayBeCredited : Bool
  maintainerIsDebtorOfCreditBalance : Bool
  undertakesToTreatHolderAsAuthorizedToExerciseBalanceRights : Bool
  deriving Repr

def Article2713_6FinancialAccountFacts.meetsDefinition
    (facts : Article2713_6FinancialAccountFacts) : Bool :=
  !facts.securitiesAccountUnderTransferAct && facts.amountsOfMoneyAreOrMayBeCredited &&
    facts.maintainerIsDebtorOfCreditBalance && facts.undertakesToTreatHolderAsAuthorizedToExerciseBalanceRights

inductive Article2713_6AccountMaintainer where
  | bank
  | financialServicesCooperative
  | broker
  | authorizedTrustCompany
  | authorizedDepositInstitution
  | maintainsFinancialAccountsForOthersInOrdinaryBusiness
  | other
  deriving Repr, DecidableEq

def Article2713_6AccountMaintainer.recognized (party : Article2713_6AccountMaintainer) : Bool :=
  party != .other

/-- Retained instruction rights alone do not displace control otherwise established. -/
def article2713_7ControlPersistsDespiteRetainedInstructions (controlOtherwiseEstablished : Bool) :
    Bool :=
  controlOtherwiseEstablished

inductive Article2713_7WithdrawalEffect where
  | creditorMayWithdrawAnyTimeWithoutNotificationOrRegistrationForPublication
  | outsideRetainedInstructionRule
  deriving Repr, DecidableEq

def article2713_7WithdrawalEffect (creditorHasControl grantorRetainsInstructionRight : Bool) :
    Article2713_7WithdrawalEffect :=
  if creditorHasControl && grantorRetainsInstructionRight then
    .creditorMayWithdrawAnyTimeWithoutNotificationOrRegistrationForPublication
  else .outsideRetainedInstructionRule

inductive HypothecControlRanking where
  | firstRanksAhead
  | secondRanksAhead
  | samePriorityTimeNeedsAssessment
  | orderNotDeterminedByThisComparison
  deriving Repr, DecidableEq

private def rankByEarlierTime (first second : Nat) : HypothecControlRanking :=
  if first < second then .firstRanksAhead
  else if second < first then .secondRanksAhead
  else .samePriorityTimeNeedsAssessment

inductive Article2713_8MonetaryHypothec where
  | controlOfClaimAgainstCreditor
  | controlAgreement (thirdPersonsAgreementToFollowInstructionsTime : Nat)
  | creditorBecameFinancialAccountHolder
  | otherMovableHypothecWithoutControl
  deriving Repr, DecidableEq

/--
Compares hypothecs over the same claim once the classified control routes
have been obtained. Times are supplied on a common chronological scale.
-/
def article2713_8Rank (first second : Article2713_8MonetaryHypothec) : HypothecControlRanking :=
  match first, second with
  | .creditorBecameFinancialAccountHolder, .creditorBecameFinancialAccountHolder =>
    .orderNotDeterminedByThisComparison
  | .creditorBecameFinancialAccountHolder, _ => .firstRanksAhead
  | _, .creditorBecameFinancialAccountHolder => .secondRanksAhead
  | .controlOfClaimAgainstCreditor, .controlOfClaimAgainstCreditor => .orderNotDeterminedByThisComparison
  | .controlOfClaimAgainstCreditor, _ => .firstRanksAhead
  | _, .controlOfClaimAgainstCreditor => .secondRanksAhead
  | .controlAgreement firstTime, .controlAgreement secondTime => rankByEarlierTime firstTime secondTime
  | .controlAgreement _, .otherMovableHypothecWithoutControl => .firstRanksAhead
  | .otherMovableHypothecWithoutControl, .controlAgreement _ => .secondRanksAhead
  | .otherMovableHypothecWithoutControl, .otherMovableHypothecWithoutControl =>
    .orderNotDeterminedByThisComparison

theorem article2713_8_earlierControlAgreementRanksAhead (first second : Nat)
    (earlier : first < second) :
    article2713_8Rank (.controlAgreement first) (.controlAgreement second) = .firstRanksAhead := by
  simp [article2713_8Rank, rankByEarlierTime, earlier]

def article2713_9GrantorRestrictionMet (naturalPersonNotOperatingEnterprise
    claimCanBeHypothecatedWithoutDeliveryUnderPrescribedConditions : Bool) : Bool :=
  !naturalPersonNotOperatingEnterprise ||
    claimCanBeHypothecatedWithoutDeliveryUnderPrescribedConditions

inductive Article2714ShipRegistration where
  | canadaShippingAct
  | equivalentForeignLaw
  | neither
  deriving Repr, DecidableEq

inductive Article2714Asset where
  | ship (registeredAtPublication : Article2714ShipRegistration)
  | cargoOfRegisteredShip
  | freight
  | other
  deriving Repr, DecidableEq

inductive Article2714Effect where
  | shipRegistrationNotABar
  | ineffectiveOnRegisteredShip
  | cargoOrFreightSubjectToOthersStatutoryRights
  | outsideSpecifiedCases
  deriving Repr, DecidableEq

/-- Cargo and freight need not be on board. Their statutory priorities are assessed separately. -/
def article2714Effect (asset : Article2714Asset) : Article2714Effect :=
  match asset with
  | .ship .neither => .shipRegistrationNotABar
  | .ship _ => .ineffectiveOnRegisteredShip
  | .cargoOfRegisteredShip | .freight => .cargoOrFreightSubjectToOthersStatutoryRights
  | .other => .outsideSpecifiedCases

def article2714_1DeliveryAndHoldingMetByControl (securitiesOrEntitlementsUnderTransferAct
    creditorObtainedControlInAccordanceWithAct : Bool) : Bool :=
  securitiesOrEntitlementsUnderTransferAct && creditorObtainedControlInAccordanceWithAct

/--
For hypothecs on the same securities. None denotes another movable hypothec
without control, and a supplied time denotes already-obtained control.
-/
def article2714_2SecuritiesRank (first second : Option Nat) : HypothecControlRanking :=
  match first, second with
  | some firstTime, some secondTime => rankByEarlierTime firstTime secondTime
  | some _, none => .firstRanksAhead
  | none, some _ => .secondRanksAhead
  | none, none => .orderNotDeterminedByThisComparison

inductive Article2714_2EntitlementControl where
  | becameEntitlementHolderDirectlyOrThroughRepresentative
  | controlAgreement (securitiesIntermediarysAgreementToFollowInstructionsTime : Nat)
  | otherEstablishedControl
  | otherMovableHypothecWithoutControl
  deriving Repr, DecidableEq

/-- Compares hypothecs on the same entitlements under article 2714.2, subject to other rules. -/
def article2714_2EntitlementRank (first second : Article2714_2EntitlementControl) :
    HypothecControlRanking :=
  match first, second with
  | .becameEntitlementHolderDirectlyOrThroughRepresentative,
      .becameEntitlementHolderDirectlyOrThroughRepresentative =>
    .orderNotDeterminedByThisComparison
  | .becameEntitlementHolderDirectlyOrThroughRepresentative, _ => .firstRanksAhead
  | _, .becameEntitlementHolderDirectlyOrThroughRepresentative => .secondRanksAhead
  | .otherMovableHypothecWithoutControl, .otherMovableHypothecWithoutControl =>
    .orderNotDeterminedByThisComparison
  | _, .otherMovableHypothecWithoutControl => .firstRanksAhead
  | .otherMovableHypothecWithoutControl, _ => .secondRanksAhead
  | .controlAgreement firstTime, .controlAgreement secondTime => rankByEarlierTime firstTime secondTime
  | _, _ => .orderNotDeterminedByThisComparison

def article2714_3IntermediaryHasPriority (movableHypothecWithDeliveryFavorsIntermediary
    intermediaryMaintainsSecuritiesAccountForGrantor entitlementToAssetCreditedToThatAccount :
      Bool) : Bool :=
  movableHypothecWithDeliveryFavorsIntermediary && intermediaryMaintainsSecuritiesAccountForGrantor &&
    entitlementToAssetCreditedToThatAccount

/-- This priority does not require control and is independent of the rival's publication date. -/
def article2714_4CertificatedSecuritiesPriority (hypothecWithDeliveryOnRegisteredCertificate
    rivalIsMovableHypothecWithoutDeliveryOnSameSecurities : Bool) : Bool :=
  hypothecWithDeliveryOnRegisteredCertificate && rivalIsMovableHypothecWithoutDeliveryOnSameSecurities

def article2714_5GrantorRestrictionMet (naturalPersonNotOperatingEnterprise
    securitiesRepresentedByCertificates assetCanBeHypothecatedWithoutDeliveryUnderPrescribedConditions :
      Bool) : Bool :=
  !naturalPersonNotOperatingEnterprise || securitiesRepresentedByCertificates ||
    assetCanBeHypothecatedWithoutDeliveryUnderPrescribedConditions

structure Article2714_6CreditorPowers where
  mayAlienate : Bool
  mayGrantMovableHypothecToThirdPerson : Bool
  deriving Repr, DecidableEq

def article2714_6CreditorPowers (holdsHypothecWithDeliveryOnSecuritiesOrEntitlements
    agreementRestrictsAlienation agreementRestrictsThirdPersonHypothec : Bool) :
    Article2714_6CreditorPowers :=
  ⟨holdsHypothecWithDeliveryOnSecuritiesOrEntitlements && !agreementRestrictsAlienation,
    holdsHypothecWithDeliveryOnSecuritiesOrEntitlements && !agreementRestrictsThirdPersonHypothec⟩

/-- Physical delivery and holding do not require the qualifying certificates to be negotiable. -/
def article2714_7CertificateDelivery (representsSecuritiesUnderTransferAct
    physicallyDeliveredInAccordanceWithAct heldByCreditor : Bool) : Bool :=
  representsSecuritiesUnderTransferAct && physicallyDeliveredInAccordanceWithAct && heldByCreditor

end QuebecLaw.Obligations
