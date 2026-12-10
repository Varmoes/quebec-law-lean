namespace QuebecLaw.ConsumerProtection.CreditInsuranceAndLoanTerms

def applicationServedTimely (servedBeforeSection106Deadline : Bool) : Bool :=
  servedBeforeSection106Deadline

inductive ApplicationFactor
  | totalConsumerOutlay | sumsPaid | goodsValueAtDefault | balanceDue | abilityToPay
  | reasonForDefault

def priorityHearingFactors : List ApplicationFactor :=
  [.totalConsumerOutlay, .sumsPaid, .goodsValueAtDefault, .balanceDue, .abilityToPay,
   .reasonForDefault]

def consumerObligationExtinguished (section107ReturnAuthorized goodsReturned : Bool) : Bool :=
  section107ReturnAuthorized && goodsReturned

def paymentsNeedNotBeReturned (section107ReturnAuthorized goodsReturned : Bool) : Bool :=
  section107ReturnAuthorized && goodsReturned

def specifiedInsurerConditionProhibited (makingCreditContract conditionedOnSpecifiedInsurer :
    Bool) : Bool :=
  makingCreditContract && conditionedOnSpecifiedInsurer

def choiceDisclosureRequired (creditConditionalOnInsurance : Bool) : Bool :=
  creditConditionalOnInsurance

def refusalOfConsumersInsuranceProhibited (creditConditionalOnInsurance refusedSelectedOrHeldPolicy
    reasonableGrounds : Bool) : Bool :=
  creditConditionalOnInsurance && refusedSelectedOrHeldPolicy && !reasonableGrounds

def groupInsuranceConfirmationRequired (enteringCreditContract solicitedCoveredGroupInsurance :
    Bool) : Bool :=
  enteringCreditContract && solicitedCoveredGroupInsurance

def individualInsuranceDeliveryComplies (daysFromInsurerAcceptance : Nat)
    (policyProvided writtenApplicationExists copyProvided : Bool) : Bool :=
  daysFromInsurerAcceptance ≤ 30 && policyProvided && (!writtenApplicationExists || copyProvided)

inductive AmendmentChoice
  | payment | term

def insuranceAmendmentRequired (creditedInsuranceResolvedOrResiliated premiumRefundReceived :
    Bool) : Bool :=
  creditedInsuranceResolvedOrResiliated && premiumRefundReceived

def amendmentChoiceComplies (loanOrContractInvolvingCredit consumerConsulted : Bool)
    (consumerChoice : Option AmendmentChoice) (appliedChoice : AmendmentChoice) : Bool :=
  !loanOrContractInvolvingCredit ||
    (consumerConsulted &&
      (match consumerChoice, appliedChoice with
       | none, _ | some .payment, .payment | some .term, .term => true
       | _, _ => false))

def insuranceAmendmentComplies (daysAfterRefund : Nat)
    (premiumsRemoved onlyDirectlyAffectedTerms changedInstrumentImmediatelyProvided
    section98InformationProvided : Bool) : Bool :=
  daysAfterRefund ≤ 10 && premiumsRemoved && onlyDirectlyAffectedTerms &&
    changedInstrumentImmediatelyProvided && section98InformationProvided

structure LoanDisclosures where
  prescribedForm : Bool
  capitalAndAdvances : Bool
  chargesAndTotalObligation : Bool
  term : Bool
  rateAndCapitalization : Bool
  accrualDate : Bool
  paymentSchedule : Bool
  optionalContractsIfApplicable : Bool
  penaltyFreePrepayment : Bool
  securityIfApplicable : Bool
  insuranceChoiceIfApplicable : Bool
  permitIfApplicable : Bool

def loanDisclosuresComply (terms : LoanDisclosures) : Bool :=
  terms.prescribedForm && terms.capitalAndAdvances && terms.chargesAndTotalObligation &&
    terms.term && terms.rateAndCapitalization && terms.accrualDate && terms.paymentSchedule &&
    terms.optionalContractsIfApplicable && terms.penaltyFreePrepayment &&
    terms.securityIfApplicable && terms.insuranceChoiceIfApplicable && terms.permitIfApplicable

def variableRateDisclosuresComply (initialRateDisclosure indexDefined mechanicsExplained
    illustrativeNotice thresholdDisclosed automaticPaymentAdjustment : Bool) : Bool :=
  initialRateDisclosure && indexDefined && mechanicsExplained && illustrativeNotice &&
    (thresholdDisclosed || automaticPaymentAdjustment)

def consumerSaleDeemedLoan (redemptionOrLeaseBack : Bool)
    (totalConsumerAmount merchantAcquisitionAmount : Nat) : Bool :=
  redemptionOrLeaseBack && totalConsumerAmount > merchantAcquisitionAmount

def renewalNoticeRequired (loanSecuredByImmovableHypothec forfeitureOrHypothecaryRightExercised :
    Bool) : Bool :=
  loanSecuredByImmovableHypothec && !forfeitureOrHypothecaryRightExercised

def renewalNoticeComplies (daysBeforeTermEnds : Nat) (written statesIntention intendsRenewal
    includesRequiredSection115Disclosures : Bool) : Bool :=
  daysBeforeTermEnds ≥ 21 && written && statesIntention &&
    (!intendsRenewal || includesRequiredSection115Disclosures)

def lateRenewalContinuationDays : Nat := 21

end QuebecLaw.ConsumerProtection.CreditInsuranceAndLoanTerms
