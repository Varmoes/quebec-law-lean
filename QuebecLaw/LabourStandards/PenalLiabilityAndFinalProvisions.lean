namespace QuebecLaw.LabourStandards

inductive SecondaryOffenceConduct where
  | attempt
  | aid
  | incite
  | other
  deriving DecidableEq

def section141UnderlyingPenaltyApplies (conduct : SecondaryOffenceConduct)
    (offenceWithinSections139Through140_1 offenceUnderActOrRegulation : Bool) : Bool :=
  match conduct with
  | .attempt => offenceWithinSections139Through140_1
  | .aid | .incite => offenceUnderActOrRegulation
  | .other => false

/-- The number of weeks counts every whole or partial week of failure or delay. -/
def section141_1CollectiveNoticeFine
    (requiredNoticeMissingOrInsufficient naturalPersonEmployer : Bool)
    (wholeOrPartialWeeksOfFailureOrDelay : Nat) : Option Nat :=
  if !requiredNoticeMissingOrInsufficient then none
  else if naturalPersonEmployer then some (500 * wholeOrPartialWeeksOfFailureOrDelay)
  else some 2000

def section141_1CollectedFineCreditedToLabourMarketDevelopmentFund
    (fineCollectedUnderSection141_1 : Bool) : Bool :=
  fineCollectedUnderSection141_1

inductive LabourStandardsRecidivism where
  | firstOffence
  | firstRepeat
  | furtherRepeat
  deriving DecidableEq

def section141_2FineMultiplier : LabourStandardsRecidivism → Nat
  | .firstOffence => 1
  | .firstRepeat => 2
  | .furtherRepeat => 3

def section141_2AdjustedFineBounds (recidivism : LabourStandardsRecidivism)
    (minimum maximum : Nat) : Nat × Nat :=
  let multiplier := section141_2FineMultiplier recidivism
  (multiplier * minimum, multiplier * maximum)

inductive EntityOffenceActor where
  | legalPerson
  | representativeMandataryOrEmployeeOfLegalPersonPartnershipOrUnincorporatedAssociation
  | other
  deriving DecidableEq

def section142DirectorOrOfficerPresumedLiable (actor : EntityOffenceActor)
    (offenceUnderActOrRegulation directorOrOfficerOfRelevantEntity
      provedDueDiligenceAndAllNecessaryPrecautions : Bool) : Bool :=
  decide (actor ≠ .other) && offenceUnderActOrRegulation && directorOrOfficerOfRelevantEntity &&
    !provedDueDiligenceAndAllNecessaryPrecautions

def section142PartnerPresumedDirector
    (partner specialPartner contraryEvidenceDesignatesManager : Bool) : Bool :=
  partner && !specialPartner && !contraryEvidenceDesignatesManager

/-- Date comparisons use the anniversaries computed under the governing calendar rules. -/
def section144ProceedingsWithinLimitation
    (broughtByOneYearAnniversaryOfProsecutorsKnowledge
      broughtByFiveYearAnniversaryOfCommissionOfOffence : Bool) : Bool :=
  broughtByOneYearAnniversaryOfProsecutorsKnowledge &&
    broughtByFiveYearAnniversaryOfCommissionOfOffence

def section145_1CommissionMayInstitutePenalProceedings (offenceUnderAct : Bool) : Bool :=
  offenceUnderAct

def section146EvidenceBarred
    (offeredToShowProceedingUnderActFollowedInformantComplaint
      offeredToDiscoverInformantIdentity : Bool) : Bool :=
  offeredToShowProceedingUnderActFollowedInformantComplaint || offeredToDiscoverInformantIdentity

def section147CommissionMayDesignate (commissionStaffMember : Bool) : Bool :=
  commissionStaffMember

inductive MinimumWageReferenceTarget where
  | thisAct
  | equivalentProvisionOfThisAct
  deriving DecidableEq

def section149DeemedReference
    (documentRefersToMinimumWageAct equivalentProvisionApplies : Bool) :
    Option MinimumWageReferenceTarget :=
  if !documentRefersToMinimumWageAct then none
  else if equivalentProvisionApplies then some .equivalentProvisionOfThisAct
  else some .thisAct

end QuebecLaw.LabourStandards
