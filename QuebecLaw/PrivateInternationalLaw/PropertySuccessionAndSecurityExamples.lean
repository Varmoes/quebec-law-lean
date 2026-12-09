import QuebecLaw.PrivateInternationalLaw.PropertySuccessionAndSecurity

namespace QuebecLaw.PrivateInternationalLaw

example : article3097RealRightLaw "situs" (some "destination") = "destination" := rfl
example : article3097PublicationLaw "situs" = "situs" := rfl
example : article3098DefaultSuccessionLaw (.movable "last domicile") = "last domicile" := rfl
example : article3098ChosenLawAvailable true (.situsOfImmovableOwnedByTestator false) = false := rfl
example : article3098ChosenLawAvailable true .nationalityAtDesignationOrDeath = true := rfl
example : article3099DesignationDisplaced false true false = false := rfl
example : article3099DesignationDisplaced false false true = true := rfl
example : article3100CorrectiveMeasureAvailable true true .compensatoryDeduction = true := rfl
example : article3101QuebecAppointmentAvailable false false true = true := rfl
example : article3101QuebecAppointmentAvailable true true true = false := rfl
example : article3102MovableSecurityLaws "original situs" "current situs" =
    ⟨"original situs", "current situs"⟩ := rfl
example : article3103MayCreateAndPublishUnderDestinationLaw true = true := rfl
example : article3103DestinationPublicationEffective true true (some 30) = true := rfl
example : article3103DestinationPublicationEffective true true (some 31) = false := rfl
example : article3104DeemedPublishedFromFirstPublication ⟨true, true, true, true, false⟩ =
    false := rfl
example : article3104BuyerProtected true = true := rfl
example : article3105MovableSecurityLaws (.incorporealMovable true) false 1 2 = none := rfl
example : article3105MovableSecurityLaws (.incorporealMovable false) true 1 2 = none := rfl
example : article3105MovableSecurityLaws .corporealMovableOrdinarilyUsedInMultipleStates
    false 1 2 = some ⟨1, 2⟩ := rfl
example : article3106DeemedPublishedFromFirstPublication true ⟨true, true, true, true, true⟩ =
    true := rfl
example : article3106DeemedPublishedFromFirstPublication false ⟨true, true, true, true, true⟩ =
    false := rfl
example : article3106BuyerProtected true = true := rfl
example : Article3106_1ConnectingFacts.applicableLaw
    ⟨some "security choice", some "act choice", .financialAccountBalance none none "centre"⟩ =
    "security choice" := rfl
example : Article3106_1ConnectingFacts.applicableLaw
    ⟨none, none, .financialAccountBalance (some "agreed branch") (some "statement branch") "centre"⟩ =
    "agreed branch" := rfl
example : Article3106_1ConnectingFacts.applicableLaw
    ⟨none, none, .financialAccountBalance none (some "statement branch") "centre"⟩ =
    "statement branch" := rfl
example : Article3106_1ConnectingFacts.applicableLaw
    ⟨none, none, .moneyTransferredToSecureObligation (.naturalPerson "recipient domicile")⟩ =
    "recipient domicile" := rfl
example : article3106_1ValidityAndPublicationLaws
    ⟨none, some "initial choice", .financialAccountBalance none none "account centre"⟩
    ⟨none, none, .financialAccountBalance none none "account centre"⟩ =
    ⟨"initial choice", "account centre"⟩ := rfl
example : article3106_1RegistrationLaw "grantor domicile" = "grantor domicile" := rfl

end QuebecLaw.PrivateInternationalLaw
