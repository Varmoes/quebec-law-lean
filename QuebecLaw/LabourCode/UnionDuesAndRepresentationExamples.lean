import QuebecLaw.LabourCode.UnionDuesAndRepresentation

namespace QuebecLaw.LabourCode

example : section47DuesWithheld false true 8 2 = 10 := rfl
example : section47RemittanceCompliant true false = false := rfl
example : section47_0_1OnlyOptionalDuesAllowed true (.qualifyingLegalChallengeOrContribution false true) =
    false := rfl
example : section47_0_1OnlyOptionalDuesAllowed true (.advertisingOrSocialMovement false true false) =
    true := rfl
example : section47_0_2PresentationCompliant ⟨true, true, true, false⟩ = false := rfl
example : section47_0_2VoterInformationRequired true = true := rfl
example : section47_0_3OptionalDuesAuthorized true 30 12 6 10 = true := rfl
example : section47_0_3OptionalDuesAuthorized true 30 12 5 10 = false := rfl
example : section47_0_3EffectFromPresentationForAllUnitEmployees true 5 = some 5 := rfl
example : section47_0_4PrincipalDuesExpenditureProhibited true true
    (.qualifyingLegalChallengeOrContribution false false) = true := rfl
example : section47_0_5OnlyChapterIXApplies true = true := rfl
example : section47_1AssociationAssurance 25000000 = .reviewWithGAAP := rfl
example : section47_1AssociationAssurance 50000000 = .reviewWithGAAP := rfl
example : section47_1AssociationAssurance 50000001 = .auditWithGAAP := rfl
example : section47_1AffiliateAssurance = .auditWithGAAP := rfl
example : section47_1AssociationStatementsCompliance true true false true = false := rfl
example : section47_1AffiliateStatementsCompliance true true true = true := rfl
example : section47_1_1ExpenseMustBeIndividuallyListed (.certifiedAssociation 50000000) true 500000 =
    false := rfl
example : section47_1_1ExpenseMustBeIndividuallyListed (.certifiedAssociation 50000001) true 1000001 =
    true := rfl
example : section47_1_1ExpenseMustBeIndividuallyListed .affiliate true 2500001 = true := rfl
example : section47_1_1AssociationReportCompliant ⟨true, true, true, false, true, true, true, true, true⟩ =
    false := rfl
example : section47_1_1AffiliateReportCompliant true true false = false := rfl
example : section47_1_2OnlyChapterIXApplies true = true := rfl
example : section47_1_3AssociationMustPublish true 5 10 = false := rfl
example : section47_1_3AffiliateMustDecideAnnually true = true := rfl
example : section47_2DutyBreached true false false false false true = true := rfl
example : section47_3TribunalComplaintAndWrittenReferralRequestRequired true true true = true := rfl
example : section47_5ComplaintTimely false = false := rfl
example : section47_5ReferralAvailable true = true := rfl
example : section47_5GrievanceAndCostsRulesApply true = true := rfl
example : section47_5OtherOrderAvailable true = true := rfl
example : section47_6EmployerObjectionBarApplies true true = true := rfl

end QuebecLaw.LabourCode
