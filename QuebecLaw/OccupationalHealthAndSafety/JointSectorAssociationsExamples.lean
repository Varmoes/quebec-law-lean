import QuebecLaw.OccupationalHealthAndSafety.JointSectorAssociations

namespace QuebecLaw.OccupationalHealthAndSafety

example : jointSectorAssociationAgreementEffective (.employerAndWorkerRepresentatives false)
    true true true true = false := rfl
example : jointSectorAssociationAgreementEffective .employersAndUnionAssociations
    true true true false = false := rfl
example : sectorAssociationMayAgreeToExchangeTrainingAndServices true true = true := rfl
example : sectorAssociationActivityProgramMeetsSection98_2 true true false = false := rfl
example : jointConstructionAssociationAgreementEffective true true false true = false := rfl
example : jointConstructionBoardHasEqualRepresentation 3 3 = true := by decide
example : commissionMustEstablishConstructionAssociationTermsAndComposition true = true := rfl
example : sectorAssociationIsLegalPerson = true := rfl
example : commissionMustGrantAnnualSectorAssociationSubsidy true false = false := rfl
example : commissionMayTakeSectorAssociationNoncomplianceMeasure
    (.reduceSection100Subsidy true) true = true := rfl
example : SectorAssociationEnumeratedActivity.listedInSection101
    .cooperateOnInjuryPreventionWorkingCommittees = true := rfl
example : sectorAssociationReportingMeetsSection102 true false true = false := rfl
example : sectorAssociationHoldsExcludedPower .levyAssessments = false := rfl
example : commissionMaySubsidizeUnionOrEmployersAssociation
    .annualMemberHealthAndSafetyTrainingAndInformation true = true := rfl
example : commissionMaySubsidizeUnionOrEmployersAssociation
    .participatingInCommissionWork false = false := rfl
example : commissionMayAskUnionOrEmployerAssociationHowSubsidyWasUsed true true = true := rfl

end QuebecLaw.OccupationalHealthAndSafety
