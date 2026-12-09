namespace QuebecLaw.LabourCode

structure LabourCodeFineRange where
  minimumDollars : Nat
  maximumDollars : Nat
  deriving DecidableEq, Repr

inductive LabourCodeDutySource where
  | code | governmentRegulation | tribunalRegulationUnderCode | tribunalDecisionUnderCode | other
  deriving DecidableEq, Repr

/-- C-27, s. 144. The offence trigger covers obligations and prohibitions. -/
def section144Offence (source : LabourCodeDutySource) (failedToComply : Bool) : Bool :=
  failedToComply && source != .other

inductive Section144OffenderClass where
  | employee
  | associationOfficerOrEmployeeOrCoveredRepresentative
  | employerAssociationOrAffiliatedOrganization
  deriving DecidableEq, Repr

def section144Fine : Section144OffenderClass → LabourCodeFineRange
  | .employee => ⟨500, 2500⟩
  | .associationOfficerOrEmployeeOrCoveredRepresentative => ⟨1000, 5000⟩
  | .employerAssociationOrAffiliatedOrganization => ⟨1500, 7500⟩

/-- C-27, s. 145. Parties by aid or counsel incur liability in the same manner
as the person committing the offence. The second route concerns a director,
officer or manager of an offending legal person or association. -/
def section145PartyLiability
    (offenceCommitted aidedOrCounselled offenderLegalPersonOrAssociation
      directorOfficerOrManagerOfOffender approvedOrAcquiesced : Bool) : Bool :=
  offenceCommitted &&
    (aidedOrCounselled ||
      (offenderLegalPersonOrAssociation && directorOfficerOrManagerOfOffender && approvedOrAcquiesced))

/-- C-27, s. 146. Assess each offence committed in carrying out the common intention. -/
def section146CommonIntentionLiability
    (personSharedCommonIntention offenceByParticipantInFurtherance : Bool) : Bool :=
  personSharedCommonIntention && offenceByParticipantInFurtherance

inductive ReinstatementOrderBasis where
  | section15 | applicationOfSection110_1 | other
  deriving DecidableEq, Repr

/-- C-27, s. 146.1. Each day of noncompliance attracts a $5,000 base fine. -/
def section146_1Offence
    (employer failedToComplyWithReinstatementOrApplicableIndemnity : Bool)
    (basis : ReinstatementOrderBasis) : Bool :=
  employer && failedToComplyWithReinstatementOrApplicableIndemnity && basis != .other

def section146_1BaseFine (daysOfFailure : Nat) : LabourCodeFineRange :=
  ⟨5000 * daysOfFailure, 5000 * daysOfFailure⟩

inductive Section146_2InstrumentBasis where
  | section111_0_18 | section111_10_1 | section111_10_3 | section111_10_5
  | section111_10_7 | section111_15_3 | section111_22_7 | section111_22_8
  | section111_22_9 | other
  deriving DecidableEq, Repr

/-- C-27, s. 146.2. The duty to take appropriate steps applies to associations. -/
def section146_2Offence (basis : Section146_2InstrumentBasis)
    (employeeAssociation employer contravenedInstrument
      associationFailedToTakeAppropriateMeans : Bool) : Bool :=
  basis != .other &&
    (((employeeAssociation || employer) && contravenedInstrument) ||
      (employeeAssociation && associationFailedToTakeAppropriateMeans))

def section146_2BaseFine (daysOrPartsOfDaysContinuing : Nat) : LabourCodeFineRange :=
  ⟨1000 * daysOrPartsOfDaysContinuing, 10000 * daysOrPartsOfDaysContinuing⟩

/-- C-27, s. 147. The qualifying association category follows the French
wording « association accréditée ». -/
def section147Fine
    (certifiedAssociationUnionFederationOrConfederation contravened47_0_4 : Bool) :
    Option LabourCodeFineRange :=
  if certifiedAssociationUnionFederationOrConfederation && contravened47_0_4 then
    some ⟨5000, 50000⟩
  else none

inductive Section148OffenceGroup where
  | sections20_1_1Through20_3_4Or47_1Or47_1_1
  | sections47_0_1Through47_0_4
  deriving DecidableEq, Repr

/-- C-27, s. 148. Check the standing requirement for a proceeding under article 10 of C-25.1. -/
def section148Article10Standing (group : Section148OffenceGroup)
    (employeeIncludedInCertifiedAssociationsBargainingUnit memberOfCertifiedAssociation : Bool) :
    Bool :=
  match group with
  | .sections20_1_1Through20_3_4Or47_1Or47_1_1 =>
    employeeIncludedInCertifiedAssociationsBargainingUnit && memberOfCertifiedAssociation
  | .sections47_0_1Through47_0_4 => employeeIncludedInCertifiedAssociationsBargainingUnit

/-- C-27, s. 149. The count is of prior offences that qualify for recidivism. -/
def section149FineMultiplier : Nat → Nat
  | 0 => 1
  | 1 => 2
  | _ => 3

def section149AdjustedFine (fine : LabourCodeFineRange) (qualifyingPriorOffences : Nat) :
    LabourCodeFineRange :=
  let multiplier := section149FineMultiplier qualifyingPriorOffences
  ⟨fine.minimumDollars * multiplier, fine.maximumDollars * multiplier⟩

end QuebecLaw.LabourCode
