namespace QuebecLaw.OccupationalHealthAndSafety

inductive LegacyWorkerSafetyRegulation where
  | environmentQualityActWorkerHealthSafetyOrPhysicalWellBeing
  | orderInCouncil479ChapterXI
  | other

/-- Section 310. Applies to the extent of consistency with the Act and until amendment,
    replacement or repeal under this Act. A surviving rule is treated as made under this Act. -/
def legacyWorkerSafetyRegulationContinuesUnderAct
    (source : LegacyWorkerSafetyRegulation) (consistentWithAct
      amendedReplacedOrRepealedByRegulationUnderAct : Bool) : Bool :=
  consistentWithAct && !amendedReplacedOrRepealedByRegulationUnderAct && match source with
    | .other => false
    | _ => true

inductive LegacyWorkerSafetyCommitteeSource where
  | industrialAndCommercialEstablishmentsAct
  | collectiveAgreement
  | other

/-- Section 327. The commencement gate refers to 22 October 1983. The classification
    covers a qualifying joint committee or equivalent. -/
def legacyWorkerSafetyCommitteeBecomesStatutory
    (source : LegacyWorkerSafetyCommitteeSource) (workersEmployedInEstablishment : Nat)
    (onOrAfterOctober22_1983 committeeJointOrEquivalent establishmentInPrescribedCategory
      applicationMadeUnderSection69 : Bool) : Bool :=
  onOrAfterOctober22_1983 && committeeJointOrEquivalent && establishmentInPrescribedCategory &&
    applicationMadeUnderSection69 && decide (20 < workersEmployedInEstablishment) &&
    match source with
    | .other => false
    | _ => true

/-- The converted committee also acquires the rights and obligations of a committee
    established under the Act. This predicate checks an additional collective term. -/
def additionalCollectiveCommitteeTermPreserved
    (convertedCommittee rightPowerOrObligationFromAgreement
      moreAdvantageousToWorkerHealthSafetyAndPhysicalWellBeing : Bool) : Bool :=
  convertedCommittee && rightPowerOrObligationFromAgreement &&
    moreAdvantageousToWorkerHealthSafetyAndPhysicalWellBeing

end QuebecLaw.OccupationalHealthAndSafety
