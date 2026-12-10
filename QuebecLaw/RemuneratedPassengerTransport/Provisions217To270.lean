namespace QuebecLaw.RemuneratedPassengerTransport.Provisions217To270

/-- T-11.2, s. 214. The Société notifies the authority that authorized the driver. -/
def societeMustNotify
    (authorizationByCityOrDelegate licenceSuspendedOrCancelled restrictedLicenceIssued : Prop) :
    Prop :=
  authorizationByCityOrDelegate ∧ licenceSuspendedOrCancelled ∧ ¬ restrictedLicenceIssued

/-- T-11.2, s. 214. Upon receipt of the statutory notice the authority acts on authorization. -/
def authorizationMustBeSuspendedOrCancelled (statutoryNoticeReceived : Prop) : Prop :=
  statutoryNoticeReceived

/-- T-11.2, s. 215. Municipal or delegated penal proceedings, subject to the territorial
    condition and the exception for transportation system operators. -/
def localPenalProceedingAvailable
    (cityOrApplicableDelegate offenceUnderAct withinJurisdiction perpetratorIsSystemOperator :
      Prop) : Prop :=
  cityOrApplicableDelegate ∧ offenceUnderAct ∧ withinJurisdiction ∧
    ¬ perpetratorIsSystemOperator

/-- T-11.2, s. 215. Availability and retention of a monetary administrative penalty. -/
def localAdministrativePenaltyAvailable
    (cityOrApplicableDelegate penaltySocieteMayImpose : Prop) : Prop :=
  cityOrApplicableDelegate ∧ penaltySocieteMayImpose

/-- T-11.2, s. 216. Retention of collections subject to the section 215 costs rule
    and the insurance remittance requirement. -/
def mayRetainCollectedAmount
    (collectedUnderApplicableSection212Power costsRuleAllowsRetention
      insuranceContribution : Prop) : Prop :=
  collectedUnderApplicableSection212Power ∧ costsRuleAllowsRetention ∧ ¬ insuranceContribution

/-- T-11.2, s. 216. Insurance contributions collected under the applicable powers are remitted. -/
def mustRemitInsuranceContribution
    (collectedUnderApplicableSection212Power insuranceContribution : Prop) : Prop :=
  collectedUnderApplicableSection212Power ∧ insuranceContribution

end QuebecLaw.RemuneratedPassengerTransport.Provisions217To270
