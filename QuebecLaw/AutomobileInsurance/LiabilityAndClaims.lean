/-! Partial A-25 model of automobile property liability and insurance claims. -/
namespace QuebecLaw.AutomobileInsurance.LiabilityAndClaims

structure OwnerDefence where
  victimOrThirdPersonFaultCausedDamage : Prop
  superiorForceCausedDamage : Prop
  forceFromVehicleConditionOrOperation : Prop
  forceFromDriverOrPassengerActsOrHealth : Prop
  unrecoveredTheftAtAccident : Prop
  section103Exception : Prop
  qualifyingCustodyOffPublicHighway : Prop

/-- Qualification for treating the possessor as owner under section 108.
The custody route requires storage, repair or transport. -/
def OwnerDefence.possessorTreatedAsOwner (facts : OwnerDefence) : Prop :=
  (facts.unrecoveredTheftAtAccident ∧ ¬ facts.section103Exception) ∨
    facts.qualifyingCustodyOffPublicHighway

def OwnerDefence.mayRebutOrReduce (facts : OwnerDefence) : Prop :=
  facts.victimOrThirdPersonFaultCausedDamage ∨
    (facts.superiorForceCausedDamage ∧ ¬ facts.forceFromVehicleConditionOrOperation ∧
      ¬ facts.forceFromDriverOrPassengerActsOrHealth) ∨
    facts.possessorTreatedAsOwner

/-- The insurer's direct cap does not cap the owner's underlying liability. -/
def directInsurerAmount (indemnity coverageSubscribed : Nat) : Nat :=
  min indemnity coverageSubscribed

structure DriverDefence where
  victimOrThirdPersonFaultCausedAccident : Prop
  superiorForceCausedAccident : Prop
  forceFromDriverHealth : Prop
  forceFromPassengerConduct : Prop

def DriverDefence.established (facts : DriverDefence) : Prop :=
  facts.victimOrThirdPersonFaultCausedAccident ∨
    (facts.superiorForceCausedAccident ∧ ¬ facts.forceFromDriverHealth ∧
      ¬ facts.forceFromPassengerConduct)

def otherInsurerResidual (payableDamage garagistCoverage : Nat) : Nat :=
  payableDamage - garagistCoverage

def nonExoneratedOwnersSolidary (multipleOwnersUnableToExonerate : Prop) : Prop :=
  multipleOwnersUnableToExonerate

def transportSubrogationPreserved (exclusivePassengerClaim insurerOrOwnerPaid : Prop) : Prop :=
  exclusivePassengerClaim ∧ insurerOrOwnerPaid

def dissatisfiedOwnerOrdinaryRecourseAvailable
    (ownInsurerSettlementUnderAgreement ownerDissatisfied : Prop) : Prop :=
  ownInsurerSettlementUnderAgreement ∧ ownerDissatisfied

def thirdPersonProtectedPaymentLimit (payable compulsoryAmount : Nat) : Nat :=
  min payable compulsoryAmount

def stolenVehicleSolidaryRecovery (dischargeFactsEstablished consequenceIndemnitiesPaid : Prop) :
    Prop :=
  dischargeFactsEstablished ∧ consequenceIndemnitiesPaid

/-- Section 106. Insurance for garagist and persons under authority against entrusted-automobile property liability. -/
def garagistCoverageCompliant
    (contractHeld coversGaragistAndPersonsUnderAuthority coversEntrustedAutomobilePropertyLiability : Prop) : Prop :=
  contractHeld ∧ coversGaragistAndPersonsUnderAuthority ∧ coversEntrustedAutomobilePropertyLiability

/-- Section 107. Duplicate on beneficiary application for loss or theft, with original particulars, date, marking and original-document value. -/
def duplicateDocumentCompliant
    (coveredDocumentLostOrStolen beneficiaryApplied insurerOrAuthorityDelivered preservesOriginalParticulars dated markedDuplicate : Prop) : Prop :=
  coveredDocumentLostOrStolen ∧ beneficiaryApplied ∧ insurerOrAuthorityDelivered ∧ preservesOriginalParticulars ∧ dated ∧ markedDuplicate

/-- Section 108. Base owner liability, exhaustive routes to rebut or reduce it, possessor substitution and direct insurer payment limit modeled separately. -/
def ownerSubjectToPropertyLiability
    (automobileCausedPropertyDamage : Prop) : Prop :=
  automobileCausedPropertyDamage

/-- Section 109. Driver solidarity subject to established causation defences and superior-force exclusions. -/
def driverSolidarilyLiable
    (driverAndOwnerLiabilityContext : Prop) (defence : DriverDefence) : Prop :=
  driverAndOwnerLiabilityContext ∧ ¬ defence.established

/-- Section 110. Non-owner registrant solidarity unless both fraud and ignorance are proved. -/
def nonOwnerRegistrantSolidarilyLiable
    (registeredToPersonOtherThanOwner provedFraud provedIgnorance : Prop) : Prop :=
  registeredToPersonOtherThanOwner ∧ ¬ (provedFraud ∧ provedIgnorance)

/-- Section 111. Contribution limited to excess over the automobile insurer's obligation for an owner-liable loss. -/
def driverInsurerExcessLimit
    (ownerLiableLoss automobileInsurerObligation : Nat) : Nat :=
  ownerLiableLoss - automobileInsurerObligation

/-- Section 112. Garagist policy has priority with other coverage applicable to insufficiency. -/
def garagistPriorityApplies
    (garagistPolicyVehiclesNotExpresslyDesignated qualifyingPropertyDamage nonownedAutomobile professionalActivityAtAccident : Prop) : Prop :=
  garagistPolicyVehiclesNotExpresslyDesignated ∧ qualifyingPropertyDamage ∧ nonownedAutomobile ∧ professionalActivityAtAccident

/-- Section 113. Sections 108–112 retained in multi-auto cases. Non-exonerated owners are solidary with equal internal shares presumed absent contrary fault evidence. -/
def equalOwnerSharesPresumed
    (multipleOwnersUnableToExonerate proofOfUnequalFaults : Prop) : Prop :=
  multipleOwnersUnableToExonerate ∧ ¬ proofOfUnequalFaults

/-- Section 114. Passenger property claim against transport owner or insurer alone, preserving subrogation. -/
def passengerPropertyLiabilityExclusive
    (publicOrPaidTransportInNormalBusiness passengerPropertyDamageFromAccident : Prop) : Prop :=
  publicOrPaidTransportInNormalBusiness ∧ passengerPropertyDamageFromAccident

/-- Section 115. Ordinary law governs issues where sections 108–114 do not derogate. -/
def ordinaryLawGoverns
    (victimOfAutomobileCausedPropertyDamage derogationBy108To114 : Prop) : Prop :=
  victimOfAutomobileCausedPropertyDamage ∧ ¬ derogationBy108To114

/-- Section 116. Own insurer recourse under the agreement, with dissatisfied owner route separately modeled. -/
def directCompensationOwnInsurerOnly
    (ownerSustainedPropertyDamageInAutomobileAccident section173AgreementApplies : Prop) : Prop :=
  ownerSustainedPropertyDamageInAutomobileAccident ∧ section173AgreementApplies

/-- Section 117. Written signed waiver required for opposability. -/
def waiverFormSatisfied
    (written signedByVictimOrInsured : Prop) : Prop :=
  written ∧ signedByVictimOrInsured

/-- Section 118. Exact rational same-accident pro-rata payment share under insufficient coverage. -/
def paymentProRata
    (availableCoverage totalIndemnities indemnity paymentNumerator paymentDenominator : Nat) : Prop :=
  availableCoverage < totalIndemnities ∧ indemnity ≤ totalIndemnities ∧
    0 < paymentDenominator ∧
    paymentNumerator * totalIndemnities = paymentDenominator * availableCoverage * indemnity

/-- Section 119. Bar on insurer defences against third person within compulsory limit. Subrogation remains subject to section 120. -/
def thirdPersonDefencesBarred
    (insuredSubjectTo84 claimWithinCompulsoryAmount : Prop) : Prop :=
  insuredSubjectTo84 ∧ claimWithinCompulsoryAmount

/-- Section 120. Exception to protected-person subrogation bar for payments not required by contract. -/
def subrogationAgainstCoveredPersonException
    (paidIndemnity contractDidNotRequirePayment : Prop) : Prop :=
  paidIndemnity ∧ contractDidNotRequirePayment

/-- Section 121. Discharge toward driver or receiver and recovery of indemnities paid from them solidarily. -/
def stolenVehicleInsuranceDischarge
    (automobileAccident driverStoleOrKnewStolen targetIsThatDriverOrReceiver : Prop) : Prop :=
  automobileAccident ∧ driverStoleOrKnewStolen ∧ targetIsThatDriverOrReceiver

end QuebecLaw.AutomobileInsurance.LiabilityAndClaims
