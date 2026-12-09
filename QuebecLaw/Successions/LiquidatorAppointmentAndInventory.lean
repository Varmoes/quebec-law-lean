namespace QuebecLaw.Successions

def article786DesignationsAllowed (personsDesignated : Nat) : Bool :=
  personsDesignated > 0

def article786DesignationConfersOffice (designatedByTestatorToLiquidateOrExecuteWill : Bool) :
    Bool :=
  designatedByTestatorToLiquidateOrExecuteWill

def article787JointLiquidatorsMayActSeparately
    (willExempts willAddressesJointAction heirsExempt oneLiquidatorPrevented
      actConservatory actRequiresDispatch : Bool) : Bool :=
  willExempts || (!willAddressesJointAction && heirsExempt) ||
    (oneLiquidatorPrevented && (actConservatory || actRequiresDispatch))

def article788CourtMayAppointOrReplace
    (interestedPersonApplies noAgreementAmongHeirs appointmentOrReplacementImpossible : Bool) :
    Bool :=
  interestedPersonApplies && (noAgreementAmongHeirs || appointmentOrReplacementImpossible)

def article789ExpenseReimbursable (incurredInFulfillingOffice : Bool) : Bool :=
  incurredInFulfillingOffice

def article789RemunerationPermitted (isHeir willProvides heirsAgree : Bool) : Bool :=
  !isHeir || willProvides || heirsAgree

inductive LiquidatorRemunerationSetter where
  | testator
  | heirs
  | court
  deriving DecidableEq, Repr

def article789RemunerationSetter (testatorFixed interestedPersonsDisagree : Bool) :
    LiquidatorRemunerationSetter :=
  if testatorFixed then .testator
  else if interestedPersonsDisagree then .court
  else .heirs

def article790SecurityRequired
    (testatorRequires majorityOfHeirsRequires courtOrdersOnInterestedPersonsShowing : Bool) :
    Bool :=
  testatorRequires || majorityOfHeirsRequires || courtOrdersOnInterestedPersonsShowing

def article790OfficeForfeited (securityRequired failedOrRefused courtRelievedDefault : Bool) :
    Bool :=
  securityRequired && failedOrRefused && !courtRelievedDefault

def article791MayApplyForReplacement
    (interestedPerson unableToAct neglectsDuties failsObligations : Bool) : Bool :=
  interestedPerson && (unableToAct || neglectsDuties || failsObligations)

def article791IncumbentContinuesDuringProceedings (courtDesignatesProvisionalLiquidator : Bool) :
    Bool :=
  !courtDesignatesProvisionalLiquidator

def article792MayApplyForPreservation
    (interestedPerson noDesignation delayInAcceptingOrDeclining mustReplace : Bool) : Bool :=
  interestedPerson && (noDesignation || delayInAcceptingOrDeclining || mustReplace)

inductive SuccessionPreservationCost where
  | inventory
  | seals
  | other
  deriving DecidableEq, Repr

def article792ExpresslyChargesCostToSuccession (cost : SuccessionPreservationCost) : Bool :=
  cost != .other

def article793ActsValidAndOpposable (goodFaithBeliefOfHoldingOffice : Bool) : Bool :=
  goodFaithBeliefOfHoldingOffice

def article794InventoryDutyMet (inventoryMadeAccordingToAdministrationTitle : Bool) : Bool :=
  inventoryMadeAccordingToAdministrationTitle

def article795InventoryClosurePublicationRequirementsMet
    (noticeIdentifiesDeceased indicatesWhereInterestedPersonsMayConsult registeredInRdprm
      publishedInNewspaperCirculatedAtLastKnownAddress : Bool) : Bool :=
  noticeIdentifiesDeceased && indicatesWhereInterestedPersonsMayConsult &&
    registeredInRdprm && publishedInNewspaperCirculatedAtLastKnownAddress

end QuebecLaw.Successions
