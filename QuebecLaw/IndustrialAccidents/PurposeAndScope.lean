namespace QuebecLaw.IndustrialAccidents.PurposeAndScope

/-- Section 1. Heads of compensation and the separate qualified return-to-work right. -/
inductive CompensationComponent where
  | consolidationCare | physicalRehabilitation | socialRehabilitation | vocationalRehabilitation
  | incomeReplacement | bodilyInjury | deathBenefits
  deriving DecidableEq

def compensationComponents (deathBenefitsApplicable : Bool) : List CompensationComponent :=
  [.consolidationCare, .physicalRehabilitation, .socialRehabilitation, .vocationalRehabilitation,
    .incomeReplacement, .bodilyInjury] ++ (if deathBenefitsApplicable then [.deathBenefits] else [])

def hasReturnToWorkRight (hasEmploymentInjury chapterVIIConditionsMet : Bool) : Bool :=
  hasEmploymentInjury && chapterVIIConditionsMet

/-- Section 2. The two domestic worker alternatives concern the same individual
and one-year period. The weekly alternative requires proof. -/
def domesticWorkerHoursQualify (requiredAnnualHours : Nat)
    (provenSevenConsecutiveWeeksAtThirtyHoursOrMore : Bool) : Bool :=
  420 ≤ requiredAnnualHours || provenSevenConsecutiveWeeksAtThirtyHoursOrMore

def occupationalDisease (contractedOutOfOrInCourseOfWork characteristicOfWork
    directlyRelatedToPeculiarRisks : Bool) : Bool :=
  contractedOutOfOrInCourseOfWork && (characteristicOfWork || directlyRelatedToPeculiarRisks)

def consolidation (injuryHealedOrStabilized improvementForeseeable : Bool) : Bool :=
  injuryHealedOrStabilized && !improvementForeseeable

/-- Section 2.1. The executive exclusion does not itself bar qualifying work for
another person. The underlying worker test still applies. -/
def executiveExclusionDisplaced (executiveOfficer personallyWorksForAnotherPerson : Bool) :
    Bool :=
  executiveOfficer && personallyWorksForAnotherPerson

/-- Section 3. The Act binds these public entities. -/
inductive PublicEntity where
  | government | department | stateMandatary | otherPublicEntity

def boundUnderSection3 : PublicEntity → Bool
  | .otherPublicEntity => false
  | _ => true

/-- Section 4. Qualifying instruments may provide more favourable terms. -/
def mayProvideAlternativeWorkerTerms (qualifyingInstrument workerReceivesMoreFavourableTerms :
    Bool) : Bool :=
  qualifyingInstrument && workerReceivesMoreFavourableTerms

/-- Section 5. The lending employer continues as employer, and the borrowing
party may independently be deemed an employer for section 316. -/
def lenderRemainsEmployer (lendsServicesOfOwnEmployee : Bool) : Bool :=
  lendsServicesOfOwnEmployee

def borrowingEmployerForSection316 (usesBorrowedWorkerForEstablishment : Bool) : Bool :=
  usesBorrowedWorkerForEstablishment

/-- Section 6. The fallback uses N-1.1, r. 3, section 3 and N-1.1, section 52. -/
def useGeneralMinimumWageAndNormalWeek (hasPaidEmployment regulatoryMinimumFixed : Bool) :
    Bool :=
  !hasPaidEmployment || !regulatoryMinimumFixed

/-- Section 6.1. Excluded enterprise publicity rule for executive status at a given date. -/
def legalPublicitySection40Paragraph2AppliesToExecutiveStatus : Bool := false

/-- Sections 7 and 8. Employment, assignment and domicile facts are supplied
at the statutory times. The five-year ceiling includes its endpoint. -/
def coveredInQuebec (injuryOccurredInQuebec employerEstablishedInQuebecAtInjury : Bool) :
    Bool :=
  injuryOccurredInQuebec && employerEstablishedInQuebecAtInjury

def coveredOutsideQuebec (employerEstablishedInQuebecAtInjury domiciledInQuebecAtInjury
    domiciledInQuebecAtAssignment outsideWorkNoMoreThanFiveYearsAtInjury : Bool) : Bool :=
  employerEstablishedInQuebecAtInjury && (domiciledInQuebecAtInjury ||
    (domiciledInQuebecAtAssignment && outsideWorkNoMoreThanFiveYearsAtInjury))

/-- Section 8.1. A section 170 agreement may displace the ordinary territorial rule. -/
def territorialAgreementControls (qualifyingAgreement exceptionCoversFacts : Bool) : Bool :=
  qualifyingAgreement && exceptionCoversFacts

/-- Sections 8.2–8.4. Distinguish the nature of the activity, the relationship
to the dwelling and the status of the employer. -/
def domesticActivityExcludedFromSections9And13 (ofDomesticWorkerNature : Bool) : Bool :=
  ofDomesticWorkerNature

def dwellingTreatedAsEstablishment (domesticWorker dwellingOfPersonBenefitting : Bool) : Bool :=
  domesticWorker && dwellingOfPersonBenefitting

def domesticEmployerExemptFromSections34And316 (employerOfDomesticWorker : Bool) : Bool :=
  employerOfDomesticWorker

end QuebecLaw.IndustrialAccidents.PurposeAndScope
