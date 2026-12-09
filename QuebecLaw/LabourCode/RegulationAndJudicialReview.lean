namespace QuebecLaw.LabourCode

inductive LabourRegulationSubject where
  | specifiedPermits
  | seasonalIndustryCertification
  | collectiveAgreementFilingCopiesAndProcedure
  | multiEmployerOrMultiAssociationAgreementFiling
  | awardFilingAndArbitrationStageReporting
  | other
  deriving DecidableEq, Repr

/-- Section 138 gives these examples within the general power to give effect to the Code. -/
def section138SubjectExpresslyListed (subject : LabourRegulationSubject) : Bool :=
  subject != .other

def section138GeneralRegulationPower (governmentDeemsProperToGiveEffectToCode : Bool) : Bool :=
  governmentDeemsProperToGiveEffectToCode

inductive LabourReviewMeasure where
  | judicialReviewApplication
  | injunction
  | other
  deriving DecidableEq, Repr

def section139BarApplies (measure : LabourReviewMeasure)
    (againstArbitratorInOfficialCapacity jurisdictionQuestion : Bool) : Bool :=
  measure != .other && againstArbitratorInOfficialCapacity && !jurisdictionQuestion

/-- The model takes the surviving section 139 ground. Section 139.1 is recorded as inoperative. -/
def section140AppellateJudgeMaySummarilyAnnul
    (applicationMade decisionOrderOrInjunction contraryToSection139 : Bool) : Bool :=
  applicationMade && decisionOrderOrInjunction && contraryToSection139

end QuebecLaw.LabourCode
