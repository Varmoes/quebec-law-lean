import QuebecLaw.PublicationOfRights.AdvanceRegistration

namespace QuebecLaw.PublicationOfRights

example : article2957PublicationInterruptsPrescription = false := rfl

example : article2958LaterRightInopposableToSeizingCreditor true true (some 21) 22 =
    true := by decide
example : article2958LaterRightInopposableToSeizingCreditor true true (some 21) 21 =
    false := by decide
example : article2958LaterRightInopposableToSeizingCreditor true false (some 21) 22 =
    false := rfl

example : article2959PreservedRank true .dueHypothecInterest 3 = some .rankOfCapital :=
  by decide
example : article2959PreservedRank true .annuityPeriodicPaymentOrArrears 0 =
    some .rankOfPrestation := by decide
example : article2959PreservedRank true .dueHypothecInterest 4 = none := by decide

example : article2960SurplusHypothecRankTime (some 5) (some 7) = some 5 := rfl
example : article2960SurplusHypothecRankTime none (some 7) = some 7 := rfl
example : article2960SurplusHypothecRankTime none none = none := rfl

example : article2961SubstitutionEffectiveOnReplacement true true true = true := rfl
example : article2961SubstitutionEffectiveOnReplacement true false true = false := rfl
example : article2961PriorThirdPersonRightProtected true 10 11 = true := by decide
example : article2961PriorThirdPersonRightProtected true 11 10 = false := by decide

private def universalityRegistration : Article2961_1RegistrationFacts :=
  ⟨true, true, true, .reservationOfOwnership⟩

example : universalityRegistration.preservesRights true .inOriginalUniversality = true := rfl
example : universalityRegistration.preservesRights true (.laterProperty true true true) =
    true := rfl
example : universalityRegistration.preservesRights true (.laterProperty true false true) =
    false := rfl
example : universalityRegistration.preservesRights true (.laterProperty true true false) =
    false := rfl
example : universalityRegistration.opposableToThirdPerson true true .inOriginalUniversality =
    false := rfl
example : (Article2961_1RightClass.rightsUnderLease false).coveredCategory = false := rfl
example : article2961_1InitialRegistrationYears = 10 := rfl
example : article2961_1RegistrationEffective false true = true := rfl
example : article2961_1RegistrationEffective false false = false := rfl

example : article2963NoticeOrKnowledgeSuppliesMissingPublication = false := rfl
example : article2964MaySetUpAbsenceOfPublication true true = true := rfl
example : article2964MaySetUpAbsenceOfPublication false true = false := rfl
example : article2965MayApplyForCorrectionOrCancellation true false = false := rfl
example : article2965MayApplyForCorrectionOrCancellation true true = true := rfl

example : article2966MayAdvanceRegister true (.landRegisterRight true) = true := rfl
example : article2966MayAdvanceRegister true (.movableRealRight false) = false := rfl
example : article2966MayAdvanceRegister false (.movableRealRight true) = false := rfl

example : article2967MayAdvanceRegisterClaimedWillRight true true true .concealmentOfWill =
    true := by decide
example : article2967MayAdvanceRegisterClaimedWillRight true false true .contestationOfWill =
    false := by decide
example : article2967MayAdvanceRegisterClaimedWillRight true true false .otherObstacle =
    false := by decide

example : article2968DeemedPublicationTime (some 7) (.judgment true (some 30)) =
    some 7 := by decide
example : article2968DeemedPublicationTime (some 7) (.judgment true (some 31)) =
    none := by decide
example : article2968DeemedPublicationTime (some 7) (.transaction true (some 30)) =
    some 7 := by decide
example : article2968DeemedPublicationTime (some 7) (.transaction false (some 1)) =
    none := by decide
example : article2968DeemedPublicationTime (some 7) (.will true .willProbated (some 30) true) =
    some 7 := by decide
example : article2968DeemedPublicationTime (some 7) (.will true .willObtained (some 30) false) =
    none := by decide
example : article2968DeemedPublicationTime (some 7) (.will true .obstacleCeased (some 31) true) =
    none := by decide

end QuebecLaw.PublicationOfRights
