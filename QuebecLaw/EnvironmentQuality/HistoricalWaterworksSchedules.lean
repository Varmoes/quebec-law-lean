namespace QuebecLaw.EnvironmentQuality.HistoricalWaterworksSchedules

inductive ServiceKind where
  | waterworks
  | sewer
  deriving DecidableEq, Repr

/-- Forms 1 and 2. Select the notice under §33 within verified historical scope. -/
def suspensionForm (historicalVersionApplies nonpayment : Bool) : Option Nat :=
  if historicalVersionApplies then some (if nonpayment then 1 else 2) else none

/-- Forms 1 and 2. A timely written objection with copy to the operator
keeps service in place while the Minister's decision remains pending. -/
def suspensionObjectionMaintainsService
    (historicalVersionApplies timelyWrittenObjection copyToOperator decisionPending : Prop) : Prop :=
  historicalVersionApplies ∧ timelyWrittenObjection ∧ copyToOperator ∧ decisionPending

/-- Form 3. Selected categories of disclosure on a rate proposal. -/
def rateProposalContainsRequiredCategories
    (historicalVersionApplies operatorDetails permitNumber municipalityAndSubscriberData
      existingAndProposedRates : Prop) : Prop :=
  historicalVersionApplies ∧ operatorDetails ∧ permitNumber ∧ municipalityAndSubscriberData ∧
    existingAndProposedRates

inductive RateNoticeMethod where
  | public
  | individualRegistered
  deriving DecidableEq, Repr

/-- Forms 4 and 5. Delivery method selects the form under §42. -/
def rateNoticeForm (historicalVersionApplies : Bool) (method : RateNoticeMethod) : Option Nat :=
  if historicalVersionApplies then
    some (match method with | .public => 4 | .individualRegistered => 5)
  else none

/-- Forms 4 and 5. The ten-day period starts on publication or mailing as
applicable. Calendar and recipient classification are supplied separately. -/
def rateNoticeObjectionTimely
    (historicalVersionApplies writtenToMinister : Prop) (daysAfterApplicableEvent : Nat) : Prop :=
  historicalVersionApplies ∧ writtenToMinister ∧ daysAfterApplicableEvent ≤ 10

/-- Forms 6 and 7. Operating permit application form by service kind. -/
def permitApplicationForm (historicalVersionApplies : Bool) (kind : ServiceKind) : Option Nat :=
  if historicalVersionApplies then some (match kind with | .waterworks => 6 | .sewer => 7)
  else none

/-- Forms 8 and 9. Issued operating permit form by service kind. -/
def issuedPermitForm (historicalVersionApplies : Bool) (kind : ServiceKind) : Option Nat :=
  if historicalVersionApplies then some (match kind with | .waterworks => 8 | .sewer => 9)
  else none

/-- Forms 8 and 9. An issued permit identifies the authorized service and
municipalities and remains subject to applicable laws and regulations. -/
def permitUseWithinStatedScope
    (historicalVersionApplies coveredMunicipality applicableLawRespected : Prop)
    (authorized actual : ServiceKind) : Prop :=
  historicalVersionApplies ∧ coveredMunicipality ∧ applicableLawRespected ∧ authorized = actual

/-- Form 10. Selected contents of the transfer application. -/
def transferApplicationContainsRequiredCategories
    (historicalVersionApplies permitIdentified salesContractAttached
      transferorDeclaration partialTransaction particularsAttached : Prop) : Prop :=
  historicalVersionApplies ∧ permitIdentified ∧ salesContractAttached ∧ transferorDeclaration ∧
    (partialTransaction → particularsAttached)

/-- Forms 11 and 12. Municipal operators serving outside their territory
within §55 use the municipal version of the annual report. -/
def annualReportForm (historicalVersionApplies municipalSection55Operator : Bool) : Option Nat :=
  if historicalVersionApplies then some (if municipalSection55Operator then 12 else 11)
  else none

/-- Forms 11 and 12. The form instructions require keeping a copy and filing
separate reports for each service where applicable. -/
def reportRecordkeepingComplies
    (historicalVersionApplies copyRetained separateFilingApplies separateReportsFiled : Prop) : Prop :=
  historicalVersionApplies ∧ copyRetained ∧ (separateFilingApplies → separateReportsFiled)

end QuebecLaw.EnvironmentQuality.HistoricalWaterworksSchedules
