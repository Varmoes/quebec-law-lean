namespace QuebecLaw.Property

inductive AdministratorOfficeEvent where
  | death
  | resignation
  | replacement
  | bankruptcy
  | adultTutorshipInstituted
  | protectionMandateHomologated

def article1355AdministratorEventEndsDuties (_event : AdministratorOfficeEvent) : Bool :=
  true

inductive AdministrationBeneficiaryEvent where
  | bankruptcy
  | adultTutorshipInstituted
  | protectionMandateHomologated

def article1355BeneficiaryEventEndsDuties (_event : AdministrationBeneficiaryEvent)
    (affectsAdministeredProperty : Bool) : Bool :=
  affectsAdministeredProperty

inductive AdministrationTerminationEvent where
  | beneficiaryRightExtinguished
  | prescribedTermExpired
  | stipulatedConditionFulfilled
  | objectAchieved
  | originatingCauseDisappeared

def article1356EventTerminatesAdministration (_event : AdministrationTerminationEvent) : Bool :=
  true

inductive ResignationNoticeRoute where
  | ordinary (beneficiaryNotified applicableCoadministratorsOrAppointingPersonNotified : Bool)
  | revenueMinister (ordinaryRecipientsAbsentOrCannotBeNotified ministerNotified : Bool)

def article1357NoticeRequirements (writtenNotice privateOrSocialTrust supervisorNotified : Bool)
    (route : ResignationNoticeRoute) : Bool :=
  writtenNotice && (!privateOrSocialTrust || supervisorNotified) &&
    match route with
    | .ordinary beneficiary otherRecipients => beneficiary && otherRecipients
    | .revenueMinister noOrdinaryRecipients minister => noOrdinaryRecipients && minister

def article1357MinisterProvisionalAdministrationAndReplacement
    (properFallbackNoticeReceived interventionNecessary : Bool) : Bool :=
  properFallbackNoticeReceived && interventionNecessary

def article1358ResignationEffectiveDay (receiptDay : Nat) (specifiedDay : Option Nat) : Nat :=
  match specifiedDay with
  | none => receiptDay
  | some day => max receiptDay day

def article1359ReparationOwed
    (injuryCausedByResignation seriousReason inopportuneMoment failedDuty : Bool) : Bool :=
  injuryCausedByResignation && ((!seriousReason && inopportuneMoment) || failedDuty)

def article1360EntrustingBeneficiaryMayReplaceOrTerminate
    (beneficiaryEntrustedAdministration : Bool) : Bool :=
  beneficiaryEntrustedAdministration

def article1360InterestedPersonMayApplyForReplacement
    (interestedPerson administratorUnableToPerform administratorFailsObligations : Bool) : Bool :=
  interestedPerson && (administratorUnableToPerform || administratorFailsObligations)

inductive AdministratorSuccessionRepresentative where
  | liquidatorOnDeath
  | tutorOnAdultTutorship
  | mandataryOnHomologation

def article1361RepresentativeMustNotify (_representative : AdministratorSuccessionRepresentative)
    (awareOfAdministration : Bool) : Bool :=
  awareOfAdministration

inductive RepresentativeNoticeRecipients where
  | beneficiaryAndApplicableCoadministrators (beneficiaryNotified applicableCoadministratorsNotified : Bool)
  | privateOrSocialTrustSupervisor (supervisorNotified : Bool)

def article1361NoticeRouteCompleted : RepresentativeNoticeRecipients → Bool
  | .beneficiaryAndApplicableCoadministrators beneficiary coadministrators =>
    beneficiary && coadministrators
  | .privateOrSocialTrustSupervisor supervisor => supervisor

def article1361RepresentativeMustPreventLoss (matterAlreadyBegun immediatelyNecessary : Bool) :
    Bool :=
  matterAlreadyBegun && immediatelyNecessary

def article1361RepresentativeAccountAndDeliveryRequired
    (_representative : AdministratorSuccessionRepresentative) : Bool :=
  true

def article1362ObligationBindsAfterTermination
    (administrationTerminated administratorUnaware goodFaithThirdPerson
      necessaryConsequence requiredToPreventLoss thirdPersonUnaware : Bool) : Bool :=
  administrationTerminated &&
    ((administratorUnaware && goodFaithThirdPerson) ||
      necessaryConsequence || requiredToPreventLoss || thirdPersonUnaware)

def article1363FinalAccountRequirements (administratorsOfficeEnded beneficiaryReceived
    applicableReplacementOrCoadministratorsReceived sufficientDetailToVerify : Bool) : Bool :=
  administratorsOfficeEnded && beneficiaryReceived &&
    applicableReplacementOrCoadministratorsReceived && sufficientDetailToVerify

def article1363JointAccountRequired (severalOfficesEndedSimultaneously dutiesDivided : Bool) :
    Bool :=
  severalOfficesEndedSimultaneously && !dutiesDivided

def article1363MayConsultBooksAndVouchers (interestedPerson : Bool) : Bool :=
  interestedPerson

def article1363AccountClosed (beneficiaryAccepted : Bool) : Bool :=
  beneficiaryAccepted

inductive AdministrationAccountingRoute where
  | byAgreement
  | judicial
  deriving DecidableEq

def article1364AccountingRoute (allBeneficiariesAgree : Bool) : AdministrationAccountingRoute :=
  if allBeneficiariesAgree then .byAgreement else .judicial

def article1365DeliveryPlace {Place : Type} (agreedPlace : Option Place) (currentPlace : Place) :
    Place :=
  agreedPlace.getD currentPlace

def article1366ReceiptMustBeHandedOver (receivedInPerformanceOfDuties _wasDue : Bool) : Bool :=
  receivedInPerformanceOfDuties

def article1366ProfitMustBeAccountedFor
    (personalProfitOrBenefit fromAdministrationInformation useUnauthorized : Bool) : Bool :=
  personalProfitOrBenefit && fromAdministrationInformation && useUnauthorized

inductive AdministrationUseIndemnity where
  | appropriateRent
  | interestOnMoney
  deriving DecidableEq

def article1366IndemnityForUnauthorizedUse (unauthorizedUse moneyUsed : Bool) :
    Option AdministrationUseIndemnity :=
  if unauthorizedUse then
    if moneyUsed then some .interestOnMoney else some .appropriateRent
  else none

inductive FinalAccountingExpense where
  | ordinaryAdministration
  | renderingAccount
  | handingOver

def article1367ExpenseBorneByBeneficiaryOrTrust (_expense : FinalAccountingExpense) : Bool :=
  true

def article1367EarnedRemunerationPayable (administratorResignedOrWasReplaced : Bool) : Bool :=
  administratorResignedOrWasReplaced

def article1368AdministratorInterestStart (accountCloseDay demandToProduceDay : Option Nat) :
    Option Nat :=
  match accountCloseDay, demandToProduceDay with
  | some closed, some demand => some (min closed demand)
  | some closed, none => some closed
  | none, some demand => some demand
  | none, none => none

def article1368BeneficiaryOrTrustInterestStart (demandDay : Option Nat) : Option Nat :=
  demandDay

/-- A debt owed by reason of administration may reduce remittance to zero.
The excess, if any, is outside this calculation. -/
def article1369NetRemittance (grossRemittance amountOwedByReasonOfAdministration : Nat) : Nat :=
  grossRemittance - amountOwedByReasonOfAdministration

def article1369MayRetain (amountOwedToAdministratorUnpaid : Bool) : Bool :=
  amountOwedToAdministratorUnpaid

def article1370BeneficiaryObligationSolidary (beneficiaryCount : Nat) : Bool :=
  decide (1 < beneficiaryCount)

end QuebecLaw.Property
