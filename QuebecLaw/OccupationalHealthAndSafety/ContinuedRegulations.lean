namespace QuebecLaw.OccupationalHealthAndSafety

/-- The same conditions govern continuation and treatment as a regulation under S-2.1. -/
structure LegacyRegulationFacts where
  consistentWithOccupationalHealthAndSafetyAct : Prop
  amendedReplacedOrRepealedByRegulationUnderAct : Prop

def LegacyRegulationFacts.continuesUnderAct (facts : LegacyRegulationFacts) : Prop :=
  facts.consistentWithOccupationalHealthAndSafetyAct ∧
    ¬ facts.amendedReplacedOrRepealedByRegulationUnderAct

def section286_regulationContinuesUnderAct (adoptedUnderIndustrialAndCommercialEstablishmentsAct :
    Prop) (facts : LegacyRegulationFacts) : Prop :=
  adoptedUnderIndustrialAndCommercialEstablishmentsAct ∧ facts.continuesUnderAct

inductive MiningLegacyRegulationAuthority where
  | section289 | section296ParagraphM | section296ParagraphO

def section294_miningRegulationContinuesUnderAct (_authority : MiningLegacyRegulationAuthority)
    (facts : LegacyRegulationFacts) : Prop :=
  facts.continuesUnderAct

inductive PublicHealthLegacyRegulationAuthority where
  | section69FirstParagraphO | section69FirstParagraphP
  | section69FirstParagraphQ | section69FirstParagraphR

def section300_publicHealthRegulationContinuesUnderAct
    (_authority : PublicHealthLegacyRegulationAuthority) (facts : LegacyRegulationFacts) : Prop :=
  facts.continuesUnderAct

end QuebecLaw.OccupationalHealthAndSafety
