import QuebecLaw.AntiCorruption.CommissionerAndLabourTransitions

namespace QuebecLaw.AntiCorruption.CommissionerAndLabourTransitions

example : section68ContinuedRepresentation .outsideHistoricalSection85 True True :=
  ⟨rfl, trivial, trivial⟩
example : ¬ section69RepresentationGranted .referredToInHistoricalSection85
    .concludeCollectiveAgreement True :=
  fun grant => (by decide : RepresentationPurpose.concludeCollectiveAgreement ≠ .other) grant.2.1
example : section69RepresentationCeases .french .referredToInHistoricalSection85 False True :=
  ⟨rfl, Or.inr trivial⟩
example : ¬ section69RepresentationCeases .english .referredToInHistoricalSection85 False True :=
  fun cessation => (by decide : CCQEmployeeGroup.referredToInHistoricalSection85 ≠
    .outsideHistoricalSection85) cessation.1
example : ¬ section70AgreementContinues .referredToInHistoricalSection85 True False True :=
  fun continuation => continuation.2.2.2 trivial
example : ¬ successorAcquiresRightsAndObligations True True True True :=
  fun acquisition => acquisition.2.2.2 trivial
example : proportionateAssetTransfer 100 20 5 25 := by unfold proportionateAssetTransfer; decide
example : mayExtendTransitionTimeLimit True True 70 := ⟨trivial, trivial, Or.inr rfl⟩
example : ¬ mayExtendTransitionTimeLimit True True 71 :=
  fun permitted => (by decide : ¬ (71 = 69 ∨ 71 = 70)) permitted.2.2

end QuebecLaw.AntiCorruption.CommissionerAndLabourTransitions
