namespace QuebecLaw.DisclosureReprisals

inductive WrongdoingTiming where
  | committed
  | aboutToBeCommitted
  | other
  deriving DecidableEq

inductive DisclosureChannel where
  | compliesWithDisclosureActSection6OrSection7Paragraph1
  | toPublicBodyWhereSenderExercisesFunction
      (informationCouldShowWrongdoingInRelationToThatPublicBody : Bool)
      (timing : WrongdoingTiming)
  | toPersonPartnershipEntityOrGroupWhereSenderExercisesFunction
      (informationCouldShowWrongdoingInRelationToPublicBody concernsThatRecipient : Bool)
      (timing : WrongdoingTiming)
  | other

def section1ProtectedDisclosure : DisclosureChannel → Bool
  | .compliesWithDisclosureActSection6OrSection7Paragraph1 => true
  | .toPublicBodyWhereSenderExercisesFunction couldShowWrongdoing timing =>
      couldShowWrongdoing && decide (timing ≠ .other)
  | .toPersonPartnershipEntityOrGroupWhereSenderExercisesFunction couldShowWrongdoing concernsRecipient
      timing =>
      couldShowWrongdoing && concernsRecipient && decide (timing ≠ .other)
  | .other => false

def section1PublicBody (withinDisclosureActSection2Definition : Bool) : Bool :=
  withinDisclosureActSection2Definition

def section1Wrongdoing (withinDisclosureActSection4Definition : Bool) : Bool :=
  withinDisclosureActSection4Definition

def section2StateBound : Bool := true

inductive ReprisalGround where
  | madeDisclosure
  | cooperatedInAuditOrInvestigationUnderEitherAct
  | exercisedRightUnderThisAct
  | advisedEncouragedOrInformedAnotherAboutDisclosureOrExerciseOfRight
  | relationshipWithPersonWhoDisclosedOrExercisedRight
  | other
  deriving DecidableEq

def section3ReprisalProhibited (reprisalTakenBecauseOfGround : Bool) (ground : ReprisalGround) :
    Bool :=
  reprisalTakenBecauseOfGround && decide (ground ≠ .other)

inductive ThreatDeterrenceTarget where
  | makingDisclosure
  | auditOrInvestigationCooperationUnderEitherAct
  | exercisingRightUnderThisAct
  | other
  deriving DecidableEq

def section3ReprisalThreatProhibited (threatMadeToDeterTarget : Bool)
    (target : ThreatDeterrenceTarget) : Bool :=
  threatMadeToDeterTarget && decide (target ≠ .other)

inductive ReprisalMeasure where
  | transfer
  | suspension
  | demotion
  | dismissal
  | endingTraining
  | otherDiscipline
  | adverseEmploymentEmploymentConditionsOrTrainingMeasure
  | otherSanction
  | childcareRightsDeprivationOrDifferentialTreatment
  | childSuspensionOrExpulsion
  | other

def section4ParentStatus (parent deFactoCustodian parentalAuthorityHolderObjects : Bool) :
    Bool :=
  parent || (deFactoCustodian && !parentalAuthorityHolderObjects)

def section4Training (withinTraineeProtectionActSection1Definition : Bool) : Bool :=
  withinTraineeProtectionActSection1Definition

/-- Only the expressly listed measures are classified here. -/
def section4ListedReprisalMeasure (isParentUnderAct childServedByDisclosureActSection2Paragraph9Body :
    Bool) (measure : ReprisalMeasure) : Bool :=
  match measure with
  | .childcareRightsDeprivationOrDifferentialTreatment | .childSuspensionOrExpulsion =>
      isParentUnderAct && childServedByDisclosureActSection2Paragraph9Body
  | .other => false
  | _ => true

def section5PublicProtectorComplaintAvailable
    (believesVictimOfProhibitedReprisalOrThreat : Bool) (daysAfterAwareness : Nat) : Bool :=
  believesVictimOfProhibitedReprisalOrThreat && decide (daysAfterAwareness ≤ 90)

inductive ComplainantRepresentative where
  | person
  | body
  | association

def section5RepresentativeMayFile (_representative : ComplainantRepresentative)
    (onComplainantsBehalf consentInWriting : Bool) : Bool :=
  onComplainantsBehalf && consentInWriting

def section5LateFilingReliefPermitted (reasonableGrounds : Bool) : Bool :=
  reasonableGrounds

def section6RefusalToProcessPermitted (frivolous vexatious madeInBadFaith : Bool) : Bool :=
  frivolous || vexatious || madeInBadFaith

def section7RefusalNotificationComplies
    (refusedProcessing relatedToEmploymentOrTraining notifiedComplainantOfDecisionAndGrounds
      statesTribunalFilingAvailableWithinNinetyDaysOfReceipt : Bool) : Bool :=
  !refusedProcessing || (notifiedComplainantOfDecisionAndGrounds &&
    (!relatedToEmploymentOrTraining || statesTribunalFilingAvailableWithinNinetyDaysOfReceipt))

def section7TribunalFilingTimelyAfterRefusal (refusedEmploymentOrTrainingComplaint : Bool)
    (daysAfterReceiptOfDecision : Nat) : Bool :=
  refusedEmploymentOrTrainingComplaint && decide (daysAfterReceiptOfDecision ≤ 90)

def section8PublicProtectorMayAppointMediator
    (partiesAgree appointmentToAttemptSettlementToPartiesSatisfaction : Bool) : Bool :=
  partiesAgree && appointmentToAttemptSettlementToPartiesSatisfaction

end QuebecLaw.DisclosureReprisals
