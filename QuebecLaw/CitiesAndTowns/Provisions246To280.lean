namespace QuebecLaw.CitiesAndTowns.Provisions246To280

inductive OfficeAppointer114_4 where
  | mayor | designatedCouncillor | montrealBoroughMayor

def OfficeStaffAppointment114_4 (appointer : OfficeAppointer114_4) (population : Nat)
    (chiefOfStaffOrNecessaryStaff mayorAlreadyExercisedPower : Prop) : Prop :=
  chiefOfStaffOrNecessaryStaff ∧
    match appointer with
    | .mayor => 50000 ≤ population
    | .designatedCouncillor => 50000 ≤ population ∧ mayorAlreadyExercisedPower
    | .montrealBoroughMayor => True

def AuthorizedPartyMayDesignate114_5 (authorizedPartyOtherThanMayors noOtherEligiblePartyMeetsThreshold
    greatestValidVoteCountAmongNonMayoralParties : Prop) (partyVotes totalValidVotes : Nat) : Prop :=
  authorizedPartyOtherThanMayors ∧ 0 < totalValidVotes ∧ partyVotes ≤ totalValidVotes ∧
    (totalValidVotes ≤ 5 * partyVotes ∨
      noOtherEligiblePartyMeetsThreshold ∧ greatestValidVoteCountAmongNonMayoralParties)

def DesignationRemains114_5 (currentTerm continuesInDesignatingParty revokedOrTransferred : Prop) :
    Prop :=
  currentTerm ∧ continuesInDesignatingParty ∧ ¬ revokedOrTransferred

def StaffConditions114_6 (determinedByExecutiveCommittee : Prop) : Prop :=
  determinedByExecutiveCommittee

def RetainsClassification114_7 (ceasedMunicipalOfficeOrEmploymentOnJoining
    remainsInOfficeStaffAppointment : Prop) : Prop :=
  ceasedMunicipalOfficeOrEmploymentOnJoining ∧ remainsInOfficeStaffAppointment

def Assessment114_8 (formerOfficerOrEmployeeUnder114_7 consideredRetainedClassification
    consideredPostAppointmentExperienceAndEducation : Prop) : Prop :=
  formerOfficerOrEmployeeUnder114_7 ∧ consideredRetainedClassification ∧
    consideredPostAppointmentExperienceAndEducation

def PriorityRehireRequest114_9 (formerOfficerOrEmployeeUnder114_7 ceasedOfficeStaffMembership
    applicationWritten : Prop) (daysAfterCessation : Nat) : Prop :=
  formerOfficerOrEmployeeUnder114_7 ∧ ceasedOfficeStaffMembership ∧ applicationWritten ∧
    daysAfterCessation ≤ 60

def DeemedOfficerOrEmployee114_10 (memberOfMayorOrDesignatedCouncillorOfficeStaff
    forDivisionXIII_1 : Prop) : Prop :=
  memberOfMayorOrDesignatedCouncillorOfficeStaff ∧ forDivisionXIII_1

def AppropriationRequired114_11 (appointmentPowerExercisedBeforeRelevantBudgetAdoption : Prop) :
    Prop :=
  appointmentPowerExercisedBeforeRelevantBudgetAdoption

def AppropriationWithinCeiling114_11 (appropriationCents : Nat)
    (ministerialAmountCents ministerialPercentageDerivedCents : Option Nat) : Prop :=
  match ministerialAmountCents, ministerialPercentageDerivedCents with
  | some amount, some percentage => appropriationCents ≤ max amount percentage
  | some amount, none => appropriationCents ≤ amount
  | none, some percentage => appropriationCents ≤ percentage
  | none, none => False

/-- Numerator and denominator of the mayor's default share. -/
def MayoralDefaultShare114_12 (exercisingDesignatedCouncillors : Nat) : Nat × Nat :=
  match exercisingDesignatedCouncillors with
  | 0 => (1, 1)
  | 1 => (2, 3)
  | _ => (1, 2)

def DefaultApportionmentApplies114_12 (exercisingDesignatedCouncillors : Nat)
    (ministerSetAnotherMethod : Prop) : Prop :=
  exercisingDesignatedCouncillors = 0 ∨ ¬ ministerSetAnotherMethod

def ContractDisqualification116 (directOrIndirectMunicipalContract statutoryException
    volunteerFirefighterOrFirstResponder : Prop) : Prop :=
  directOrIndirectMunicipalContract ∧ ¬ statutoryException ∧ ¬ volunteerFirefighterOrFirstResponder

def ConvictionDisqualification116 (qualifyingConvictionGround connectedToOfficeOrEmployment
    disqualificationPeriodRuns qualifyingPardon : Prop) : Prop :=
  qualifyingConvictionGround ∧ connectedToOfficeOrEmployment ∧ disqualificationPeriodRuns ∧
    ¬ qualifyingPardon

def GoodsContractException116_0_1 (goodsAcquisitionOrLease officerOrEmployeeHasInterest
    soleLocalSupplierAndCloserThanEveryNeighbouringSupplier
    noLocalSupplierAndNeighbouringSupplierClosestOverall
    businessTypePrescribed contractManagementBylawAllowsAndPrescribesPublication
    anyConstructionMaterialsComply : Prop) : Prop :=
  goodsAcquisitionOrLease ∧ officerOrEmployeeHasInterest ∧
    (soleLocalSupplierAndCloserThanEveryNeighbouringSupplier ∨
      noLocalSupplierAndNeighbouringSupplierClosestOverall) ∧
    businessTypePrescribed ∧ contractManagementBylawAllowsAndPrescribesPublication ∧
    anyConstructionMaterialsComply

def ConstructionMaterialsLimit116_0_1 (solelyForRepairOrMaintenance : Prop)
    (totalAcquiredCentsPerProject : Nat) : Prop :=
  solelyForRepairOrMaintenance ∧ totalAcquiredCentsPerProject ≤ 500000

def MinisterMayAppoint116_1 (requiredAppointmentOrDesignation overdue : Prop) : Prop :=
  requiredAppointmentOrDesignation ∧ overdue

def CompetentActorMayAppointLate116_1 (competentActor ministerPermits : Prop) : Prop :=
  competentActor ∧ ministerPermits

def MinisterMayFixPay116_1 (ministerMakesAppointmentOrDesignation
    payUnsetOrMinisterConsidersItInappropriate : Prop) : Prop :=
  ministerMakesAppointmentOrDesignation ∧ payUnsetOrMinisterConsidersItInappropriate

end QuebecLaw.CitiesAndTowns.Provisions246To280
