import QuebecLaw.Prescription.Suspension

namespace QuebecLaw.Prescription

example : article2904SuspendsPrescription true true = true := rfl
example : article2904SuspendsPrescription true false = false := rfl
example : article2904SuspendsPrescription false true = false := rfl

example : article2905SuspendsPrescription .unbornChild .other = true := rfl
example : article2905SuspendsPrescription .minor .againstRepresentative = true := rfl
example : article2905SuspendsPrescription .minor .other = false := rfl
example : article2905SuspendsPrescription .adultUnderTutorship .againstPersonEntrustedWithCustody =
    true := rfl
example : article2905SuspendsPrescription .adultUnderProtectionMandate
    .bodilyInjuryFromPotentialCriminalOffence = true := rfl
example : article2905SuspendsPrescription .other .bodilyInjuryFromPotentialCriminalOffence =
    false := rfl

example : (Article2906SpousalStatus.married true).suspendsBetweenSpouses = true := rfl
example : (Article2906SpousalStatus.married false).suspendsBetweenSpouses = false := rfl
example : (Article2906SpousalStatus.civilUnion false).suspendsBetweenSpouses = false := rfl
example : Article2906SpousalStatus.parentalUnion.suspendsBetweenSpouses = true := rfl
example : article2907SuspendsForHeirsClaimAgainstSuccession true true = true := rfl
example : article2907SuspendsForHeirsClaimAgainstSuccession true false = false := rfl

example : article2908SuspendsForMember true true [] = true := rfl
example : article2908SuspendsForMember false true [] = false := rfl
example : article2908SuspendsForMember true false [] = false := rfl
example : article2908SuspendsForMember true true [.judgment .dismissesAuthorizationApplication true] =
    true := rfl
example : article2908SuspendsForMember true true [.judgment .dismissesAuthorizationApplication false] =
    false := rfl
example : article2908SuspendsForMember true true
    [.judgment .authorizationJudgmentDescribesGroupExcludingMember true] = true := rfl
example : article2908SuspendsForMember true true
    [.judgment .judgmentDuringProceedingsExcludesMember false] = false := rfl
example : article2908SuspendsForMember true true
    [.memberRequestedExclusion, .judgment .setsAsideJudgmentGrantingAuthorization true] =
    false := rfl

example : article2909SuspensionPropagation .solidary true true true =
    some .affectedHeirPortionOnly := rfl
example : article2909SuspensionPropagation .solidary true true false =
    some .acrossRelevantCreditorsOrDebtors := rfl
example : article2909SuspensionPropagation .indivisible true false false =
    some .acrossRelevantCreditorsOrDebtors := rfl
example : article2909SuspensionPropagation .solidary false false true = some .noExtension := rfl
example : article2909SuspensionPropagation .other true false true = none := rfl

end QuebecLaw.Prescription
