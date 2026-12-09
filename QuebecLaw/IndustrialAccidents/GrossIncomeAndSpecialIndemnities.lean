namespace QuebecLaw.IndustrialAccidents

inductive HigherIncomeProofComponent where
  | bonus
  | premium
  | gratuity
  | commission
  | overtimeSupplement
  | leaveValueNotAlreadyIncludedInWages
  | profitSharing
  | employerVehicleOrDwellingUseLostBecauseOfInjury
  | parentalInsuranceOrEmploymentInsuranceBenefits

def section67HigherIncomeComponentRecognized (_component : HigherIncomeProofComponent) : Bool :=
  true

def section67ContractAndTipIncome (contractGross tipsReportableOrAttributable : Nat)
    (coveredByTaxationActTipProvision : Bool) : Nat :=
  contractGross + (if coveredByTaxationActTipProvision then tipsReportableOrAttributable else 0)

def section67Or68Or72ChooseIncome (ordinaryIncome : Nat) (higherIncomeProved : Option Nat) : Nat :=
  max ordinaryIncome (higherIncomeProved.getD ordinaryIncome)

def section67AlternativeProofSourceQualifies
    (employmentWithInjuryEmployer sameTypeOfEmploymentWithDifferentEmployers
      withinPrecedingTwelveMonths : Bool) : Bool :=
  (employmentWithInjuryEmployer || sameTypeOfEmploymentWithDifferentEmployers) &&
    withinPrecedingTwelveMonths

inductive ComparableWorkerBasis where
  | seasonal
  | onCall
  | independentOperatorUnderSection9

def comparableWorkerIncomeBasisQualifies (_basis : ComparableWorkerBasis)
    (sameClass similarEmployment sameRegion : Bool) : Bool :=
  sameClass && similarEmployment && sameRegion

def section68AlternativeProofSourceQualifies
    (employmentActuallyHeld withinTwelveMonthsBeforeDisability : Bool) : Bool :=
  employmentActuallyHeld && withinTwelveMonthsBeforeDisability

def section69FormerEmploymentIncome (section67Income revalorizedIncome : Nat)
    (applicableJanuaryFirstRevalorizationOccurred : Bool) : Nat :=
  if applicableJanuaryFirstRevalorizationOccurred then revalorizedIncome else section67Income

def section70RecurrenceIncome (currentEmploymentIncome priorIndemnityGrossIncome
    revalorizedPriorGrossIncome : Nat) (moreThanOneYearSinceDisabilityBegan : Bool) : Nat :=
  max currentEmploymentIncome
    (if moreThanOneYearSinceDisabilityBegan then revalorizedPriorGrossIncome
     else priorIndemnityGrossIncome)

inductive UnableEmploymentIncome where
  | oneAffectedJob (actualGross : Nat)
  | multipleAffectedJobs (firstFullTimeGross secondFullTimeGross : Nat) (otherFullTimeGross : List Nat)

def section71MultipleJobsIncome : UnableEmploymentIncome → Nat
  | .oneAffectedJob actualGross => actualGross
  | .multipleAffectedJobs first second others => others.foldl max (max first second)

def section71MinimumEmploymentIncomeApplies : UnableEmploymentIncome → Bool
  | .oneAffectedJob _ => false
  | .multipleAffectedJobs _ _ _ => true

def section72AlternativeProofSourceQualifies
    (occupationUnderSection9 withinTwelveMonthsBeforeDisability : Bool) : Bool :=
  occupationUnderSection9 && withinTwelveMonthsBeforeDisability

def section73SubsequentInjuryIncome (revalorizedInitialGross newEmploymentGross : Nat) : Nat :=
  max revalorizedInitialGross newEmploymentGross

def section73FormerIndemnityCeases (employmentInjuryWhileReceivingReplacementIndemnity : Bool) :
    Bool :=
  employmentInjuryWhileReceivingReplacementIndemnity

def section73NewIndemnityWithinCeiling (newIndemnity indemnityUsingApplicableMaximumEarnings : Nat) :
    Bool :=
  decide (newIndemnity ≤ indemnityUsingApplicableMaximumEarnings)

def section74RegisteredPersonGrossIncome (registeredAmount : Nat) : Nat :=
  registeredAmount

def section75EquitableBasisPermitted (moreEquitableBecauseOfParticularTypeOfWork : Bool)
    (alternativeGross ordinarySections67Through74Gross : Nat) : Bool :=
  moreEquitableBecauseOfParticularTypeOfWork &&
    decide (ordinarySections67Through74Gross ≤ alternativeGross)

def section76HigherBasisAvailable
    (injuryCausedInabilityToCarryOnEmploymentForMoreThanTwoYears
      provesMoreRemunerativeEmploymentPossibleAtInjuryButForSpecialCircumstances : Bool) : Bool :=
  injuryCausedInabilityToCarryOnEmploymentForMoreThanTwoYears &&
    provesMoreRemunerativeEmploymentPossibleAtInjuryButForSpecialCircumstances

def section76HigherBasisAppliesFromDisabilityStart (higherBasisEstablished : Bool) : Bool :=
  higherBasisEstablished

inductive SpecialIncomeReplacementCapacity where
  | underSection10
  | underSection11
  | underSection12
  | underSection12_0_1
  | underSection12_1
  | underSection13
  | fullTimeStudent

def section77SpecialSubdivisionApplies (_capacity : SpecialIncomeReplacementCapacity)
    (injuryWhileActingInCapacityOrStudyingFullTime : Bool) : Bool :=
  injuryWhileActingInCapacityOrStudyingFullTime

def section77OtherDivisionOneRuleAppliesWithAdaptations (consistentWithSpecialSubdivision : Bool) :
    Bool :=
  consistentWithSpecialSubdivision

inductive Section78QualifyingCapacity where
  | section11
  | section12
  | section12_0_1
  | section12_1
  | section13

inductive Section78InabilityBasis where
  | remuneratedOrRegisteredWork (injuryPreventsWorkHeldAtAppearance : Bool)
  | usualEmployment (noPaidOrRegisteredWork injuryPreventsUsualEmployment : Bool)
  | potentialUsualEmployment
      (noPaidRegisteredOrUsualWork injuryPreventsPotentialUsualWorkGivenPreinjuryProfile : Bool)

def section78SpecialIncomeReplacementAvailable (_capacity : Section78QualifyingCapacity)
    (injuryWhileActingInCapacity : Bool) (basis : Section78InabilityBasis) : Bool :=
  injuryWhileActingInCapacity &&
    match basis with
    | .remuneratedOrRegisteredWork prevented => prevented
    | .usualEmployment eligible prevented | .potentialUsualEmployment eligible prevented =>
      eligible && prevented

def section79StudentIncomeReplacementAvailable
    (injuryAsSection10OrFullTimeStudent unableDueToInjuryToDoHeldOrExpectedPaidEmployment
      unableToPursueStudies unableToCarryOnWorkConnectedWithCompletionOfStudies : Bool) :
    Bool :=
  injuryAsSection10OrFullTimeStudent &&
    (unableDueToInjuryToDoHeldOrExpectedPaidEmployment || unableToPursueStudies ||
      unableToCarryOnWorkConnectedWithCompletionOfStudies)

inductive Section80OrdinaryIncomeReplacementBasis where
  | weeklyIndemnity (amount : Nat)
  | annualGrossIncomeBasis (amount : Nat)
  deriving DecidableEq

def section80OrdinaryBasis (age hourlyGeneralMinimumWage annualGrossAtMinimumWage : Nat) :
    Section80OrdinaryIncomeReplacementBasis :=
  if age < 18 then .weeklyIndemnity (17 * hourlyGeneralMinimumWage)
  else .annualGrossIncomeBasis annualGrossAtMinimumWage

def section80HigherProvenEmploymentIncomeOverride
    (precedingTwelveMonthsIncomeEntailsHigherIndemnity
      preinjuryContractEstablishesHigherAnnualEmploymentIncome : Bool) : Bool :=
  precedingTwelveMonthsIncomeEntailsHigherIndemnity ||
    preinjuryContractEstablishesHigherAnnualEmploymentIncome

def section80MinimumEmploymentIncomeApplies (higherProvenIncomeOverrideApplies : Bool) : Bool :=
  !higherProvenIncomeOverrideApplies

def section80StudentReviewReplacesSection76
    (probablyHigherGrossIncomeAfterStudiesProved : Bool) (age : Nat) : Bool :=
  probablyHigherGrossIncomeAfterStudiesProved && decide (21 ≤ age)

inductive Section81QualifyingCapacity where
  | section11Paragraph1
  | section11Paragraph2
  | section11Paragraph2_1
  | section11Paragraph4
  | section12
  | section12_0_1

def section81MinimumWageBasisApplies (_capacity : Section81QualifyingCapacity)
    (hasPaidEmployment registeredWithCommissionAtInjuryAppearance : Bool) : Bool :=
  !hasPaidEmployment && !registeredWithCommissionAtInjuryAppearance

inductive Section81_1Section65MinimumBasisContext where
  | section12_1PersonsReplacementIndemnityDuringConfinement
  | spouseOrOtherDependantsIndemnityOnSection12_1PersonsDeath

def section81_1MinimumEmploymentIncomeApplies : Section81_1Section65MinimumBasisContext → Bool
  | .section12_1PersonsReplacementIndemnityDuringConfinement => false
  | .spouseOrOtherDependantsIndemnityOnSection12_1PersonsDeath => true

def section82VolunteerUnderEighteenUsesSection80 (ageAtInjuryAppearance : Nat) : Bool :=
  decide (ageAtInjuryAppearance < 18)

def section82VolunteerMinimumWageAnnualBasisAvailable
    (noPaidEmploymentWithAnyEmployer notRegisteredWithCommission : Bool) : Bool :=
  noPaidEmploymentWithAnyEmployer && notRegisteredWithCommission

end QuebecLaw.IndustrialAccidents
