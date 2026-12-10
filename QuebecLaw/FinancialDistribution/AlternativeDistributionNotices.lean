namespace QuebecLaw.FinancialDistribution.AlternativeDistributionNotices

structure RescissionForm where
  insurerNameAndAddress : Prop
  sendingDate : Prop
  contractNumberIfIndicated : Prop
  signatureDateAndPlace : Prop
  clientNameAndSignature : Prop

def RescissionForm.hasRequiredFields (form : RescissionForm) : Prop :=
  form.insurerNameAndAddress ∧ form.sendingDate ∧ form.contractNumberIfIndicated ∧
    form.signatureDateAndPlace ∧ form.clientNameAndSignature

def firmNoticeCoversCoreRights (form : RescissionForm)
    (explainsReceiptBasedTenDayPeriod explainsExpiryException
      explainsAcknowledgedDelivery : Prop) : Prop :=
  form.hasRequiredFields ∧ explainsReceiptBasedTenDayPeriod ∧
    explainsExpiryException ∧ explainsAcknowledgedDelivery

def freeChoiceNoticeCoversCoreRights (form : RescissionForm)
    (describesRequiredCoverage explainsEquivalentCoverageOptions
      explainsContinuingCoverageAndFreeChoice explainsNoAdverseCreditTreatment : Prop) : Prop :=
  form.hasRequiredFields ∧ describesRequiredCoverage ∧ explainsEquivalentCoverageOptions ∧
    explainsContinuingCoverageAndFreeChoice ∧ explainsNoAdverseCreditTreatment

def distributorNoticeCoversCoreRights (form : RescissionForm)
    (explainsSignatureBasedTenDayPeriodAndExtension explainsAcknowledgedDelivery
      explainsFirstContractRemainsInForce : Prop) : Prop :=
  form.hasRequiredFields ∧ explainsSignatureBasedTenDayPeriodAndExtension ∧
    explainsAcknowledgedDelivery ∧ explainsFirstContractRemainsInForce

end QuebecLaw.FinancialDistribution.AlternativeDistributionNotices
