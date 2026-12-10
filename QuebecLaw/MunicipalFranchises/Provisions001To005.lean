namespace QuebecLaw.MunicipalFranchises.Provisions001To005

/-- The later bilingual title inventory marks the Act repealed. The verified archived
    version must govern the transaction under examination. -/
structure ArchivedContext where
  applicableVersionVerified : Prop

/-- These inputs classify a grant under the activity and territorial descriptions of s. 1. -/
inductive CoveredFranchise
  | constructMaintainAndOperateTramway
  | operateTramwayOnExistingTracks
  | qualifyingGasOrElectricUtility

/-- Section 1. The term comparison uses the actual contractual dates. -/
def mustSubmitForVoterApproval (context : ArchivedContext)
    (_franchise : CoveredFranchise)
    (municipalityActsUnderCharterOrGeneralAct termExceedsTenYears : Prop) : Prop :=
  context.applicableVersionVerified ∧ municipalityActsUnderCharterOrGeneralAct ∧
    termExceedsTenYears

/-- Section 2. A late or missing submission voids a covered by-law or resolution. -/
def voidForUntimelySubmission (context : ArchivedContext)
    (bylawOrResolutionRequiresSubmission submittedWithinThreeMonthsOfPassage : Prop) : Prop :=
  context.applicableVersionVerified ∧ bylawOrResolutionRequiresSubmission ∧
    ¬ submittedWithinThreeMonthsOfPassage

/-- Section 4. Corporation status and exclusive Québec incorporation are necessary. -/
def granteeMeetsIncorporationRequirement (context : ArchivedContext)
    (isCorporation constitutedExclusivelyUnderQuebecAct : Prop) : Prop :=
  context.applicableVersionVerified ∧ isCorporation ∧ constitutedExclusivelyUnderQuebecAct

end QuebecLaw.MunicipalFranchises.Provisions001To005
