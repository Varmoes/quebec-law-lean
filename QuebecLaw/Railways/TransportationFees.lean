namespace QuebecLaw.Railways.TransportationFees

/-- C-14.1, r. 1, section 1. These inputs concern the completeness of
    prescribed filings. They supply verified findings about the documents. -/
structure CertificateApplication where
  identityAndAddresses : Prop
  applicantIsLegalPerson : Prop
  corporateDocumentsAndControlInformation : Prop
  requiredRailwayDescription : Prop
  requiredLocationPlan : Prop
  carrierDoesNotOwnAllRelevantRailway : Prop
  requiredOwnerDeclaration : Prop
  latestRailwayConditionReport : Prop
  proposedServicesDescription : Prop

def certificateApplicationComplete (editionApplies : Prop)
    (application : CertificateApplication) : Prop :=
  editionApplies ∧ application.identityAndAddresses ∧
    (application.applicantIsLegalPerson → application.corporateDocumentsAndControlInformation) ∧
    application.requiredRailwayDescription ∧ application.requiredLocationPlan ∧
    (application.carrierDoesNotOwnAllRelevantRailway → application.requiredOwnerDeclaration) ∧
    application.latestRailwayConditionReport ∧ application.proposedServicesDescription

/-- Sections 2 and 6. The higher threshold governs if both categories apply. -/
def coverageThreshold (transportsHazardousSubstances offersPublicPassengerService : Bool) : Nat :=
  if offersPublicPassengerService then 20000000
  else if transportsHazardousSubstances then 10000000
  else 5000000

/-- Section 2. The deductible ceiling is separate from the coverage minimum. -/
def liabilityInsuranceAmountsComply (editionApplies : Prop)
    (transportsHazardousSubstances offersPublicPassengerService : Bool)
    (coverage deductible : Nat) : Prop :=
  editionApplies ∧
    coverageThreshold transportsHazardousSubstances offersPublicPassengerService ≤ coverage ∧
    deductible ≤ 500000

/-- Section 3. A suretyship may supply solvency proof for up to two calendar years. -/
def suretyshipSolvencyProofTermAllowed (editionApplies coversAtMostTwoCalendarYears : Prop) :
    Prop :=
  editionApplies ∧ coversAtMostTwoCalendarYears

/-- Section 4. The Québec registrar’s permit qualifies the trust company alternative. -/
def suretyProviderEligible (editionApplies charteredBank
    trustCompanyWithQuebecRegistrarPermit : Prop) : Prop :=
  editionApplies ∧ (charteredBank ∨ trustCompanyWithQuebecRegistrarPermit)

/-- Section 5. The advance written termination notice is a contractual undertaking. -/
def suretyContractRequirements (editionApplies validForWholeExemption
    promisesWrittenNoticeToCommission : Prop) (advanceNoticeDays : Nat) : Prop :=
  editionApplies ∧ validForWholeExemption ∧ promisesWrittenNoticeToCommission ∧
    30 ≤ advanceNoticeDays

/-- Section 6. The guarantee applies per event to covered final judgments. -/
def suretyGuaranteeRequirements (editionApplies coversFinalJudgmentsForRailDamageDuringTerm : Prop)
    (transportsHazardousSubstances offersPublicPassengerService : Bool)
    (perEventLimit : Nat) : Prop :=
  editionApplies ∧ coversFinalJudgmentsForRailDamageDuringTerm ∧
    (if transportsHazardousSubstances || offersPublicPassengerService then
      coverageThreshold transportsHazardousSubstances offersPublicPassengerService ≤ perEventLimit
    else perEventLimit = 5000000)

/-- Section 7. Both documents are filed with the Commission. -/
def suretyFilingRequirements (editionApplies suretyAttestationFiled
    suretyContractCopyFiled : Prop) : Prop :=
  editionApplies ∧ suretyAttestationFiled ∧ suretyContractCopyFiled

/-- Section 8. The tariff fully describes the service requested by the shipper. -/
def shipperRequestedTariffDescriptionComplies (editionApplies
    completeRequestedServiceDescription : Prop) : Prop :=
  editionApplies ∧ completeRequestedServiceDescription

/-- Section 9. Include renewal terms where applicable. -/
def tariffConditionsComply (editionApplies allApplicableConditions validityPeriodSpecified
    renewalApplicable renewalTermsProvided : Prop) : Prop :=
  editionApplies ∧ allApplicableConditions ∧ validityPeriodSpecified ∧
    (renewalApplicable → renewalTermsProvided)

/-- C-14.1, r. 1, section 10, April 1, 2026 indexed edition. -/
def certificateIssueFee (editionApplies : Prop) (dollars : Nat) : Prop :=
  editionApplies ∧ dollars = 6511

/-- C-14.1, r. 1, section 11, April 1, 2026 indexed edition.
    Rounding, if needed, remains outside this whole-hour calculation. -/
def wholeHourMediationFee (editionApplies : Prop) (wholeHours dollars : Nat) : Prop :=
  editionApplies ∧ dollars = 132 * wholeHours

/-- Section 11.1. The supplied rate is expressed in a caller-chosen fixed-point
    unit. The statutory rule floors that rate at zero before fee rounding. -/
def nonnegativeAdjustmentRate (statutoryRate : Int) : Int := max 0 statutoryRate

def annualIndexationRequirements (editionApplies adjustedOnApril1 usedSection83_3RateWithZeroFloor
    adaptedRoundingRulesApplied resultPublishedInGazette : Prop) : Prop :=
  editionApplies ∧ adjustedOnApril1 ∧ usedSection83_3RateWithZeroFloor ∧
    adaptedRoundingRulesApplied ∧ resultPublishedInGazette

end QuebecLaw.Railways.TransportationFees
