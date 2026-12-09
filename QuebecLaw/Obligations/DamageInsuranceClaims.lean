namespace QuebecLaw.Obligations

/-- The insured must notify as soon as the insured becomes aware of the loss. -/
def article2470NoticeRequired (insuredAware lossPotentiallyCovered : Bool) : Bool :=
  insuredAware && lossPotentiallyCovered

def article2470InterestedPersonMayGiveNotice (interestedPerson : Bool) : Bool :=
  interestedPerson

def article2470MayInvokeForfeiture
    (compliantNoticeMissing insurerInjuredByOmission policyProvidesForfeiture : Bool) : Bool :=
  compliantNoticeMissing && insurerInjuredByOmission && policyProvidesForfeiture

inductive DamageLossInformationDeadline where
  | dutyNotTriggered
  | asSoonAsPossible
  | reasonableTime
  deriving Repr, DecidableEq

def article2471InformationDeadline (insurerRequested seriousReasonPreventsCompliance : Bool) :
    DamageLossInformationDeadline :=
  if !insurerRequested then .dutyNotTriggered
  else if seriousReasonPreventsCompliance then .reasonableTime
  else .asSoonAsPossible

def article2471InterestedPersonMayAct (insuredFailedToComply : Bool) : Bool :=
  insuredFailedToComply

inductive DamageClaimForfeitureScope where
  | none
  | relatedRisk
  | relatedPropertyClass
  deriving Repr, DecidableEq

/-- The forfeiture applies to the person who made the deceitful representation. -/
def article2472ForfeitureScope (deceitfulRepresentation mixedMovableAndImmovableLoss
    mixedOccupationalAndPersonalLoss : Bool) : DamageClaimForfeitureScope :=
  if !deceitfulRepresentation then .none
  else if mixedMovableAndImmovableLoss || mixedOccupationalAndPersonalLoss then .relatedPropertyClass
  else .relatedRisk

inductive DamageClaimPaymentAnchor where
  | receiptOfLossNotice
  | receiptOfRelevantRequestedInformationAndVouchers
  deriving Repr, DecidableEq

def article2473PaymentWindow (insurerRequestedInformationAndVouchers : Bool) :
    DamageClaimPaymentAnchor × Nat :=
  (if insurerRequestedInformationAndVouchers then .receiptOfRelevantRequestedInformationAndVouchers
    else .receiptOfLossNotice, 60)

/-- The recoverable amount and paid indemnity are expressed in the same unit. -/
def article2474SubrogatedAmount (authorOfInjuryInInsuredHousehold : Bool)
    (insuredRecoverableAmount indemnityPaid : Nat) : Nat :=
  if authorOfInjuryInInsuredHousehold then 0 else min insuredRecoverableAmount indemnityPaid

def article2474ReleaseMayBeAvailable (insuredActOrOmissionPreventsSubrogation : Bool) : Bool :=
  insuredActOrOmissionPreventsSubrogation

end QuebecLaw.Obligations
