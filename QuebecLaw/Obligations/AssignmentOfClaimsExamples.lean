import QuebecLaw.Obligations.AssignmentOfClaims

namespace QuebecLaw.Obligations

example : AssignmentOpposabilityFormality.recipientAcquiesced.meetsArticle1641 = true := rfl
example : (AssignmentOpposabilityFormality.noticePublished true true).meetsArticle1641 = true := rfl
example : (AssignmentOpposabilityFormality.noticePublished false true).meetsArticle1641 = false := rfl
example : (AssignmentOpposabilityFormality.noticePublished true false).meetsArticle1641 = false := rfl

example : article1642UniversalityOpposable true .recipientAcquiesced = true := rfl
example : article1642UniversalityOpposable true .noneEstablished = false := rfl
example : article1642UniversalityOpposable false .recipientReceivedCopyOrPertinentExtract =
    false := rfl

example : (Article1643Defense.paymentToAssignor true).availableAgainstAssignee = true := rfl
example : (Article1643Defense.otherExtinctionOfObligation false).availableAgainstAssignee =
    false := rfl
example : (Article1643Defense.paymentToApparentCreditor .surety true).availableAgainstAssignee =
    true := rfl
example : (Article1643Defense.paymentToApparentCreditor .debtor false).availableAgainstAssignee =
    false := rfl
example : (Article1643Defense.paymentToApparentCreditor .other true).availableAgainstAssignee =
    false := rfl

example : article1644BarsLegalCosts true true false = true := rfl
example : article1644BarsLegalCosts true true true = false := rfl
example : article1644BarsLegalCosts false true false = false := rfl
example : article1645OpposableToSurety .recipientReceivedOtherEvidenceOpposableToAssignor =
    true := rfl
example : article1645OpposableToSurety .noneEstablished = false := rfl

private def earlierDate : Std.Time.PlainDate := .ofYearMonthDayClip 2026 11 29
private def laterDate : Std.Time.PlainDate := .ofYearMonthDayClip 2026 11 30

example : article1646Ranking .assignorAsToRemainder .assigneeWithoutWarrantyOfPayment =
    .proportionalToValueOfClaims := rfl
example : article1646Ranking (.assigneeWithWarrantyOfPayment laterDate)
    .assignorAsToRemainder = .firstHasPriority := rfl
example : article1646Ranking (.assigneeWithWarrantyOfPayment laterDate)
    (.assigneeWithWarrantyOfPayment earlierDate) = .secondHasPriority := by decide
example : article1646Ranking (.assigneeWithWarrantyOfPayment earlierDate)
    (.assigneeWithWarrantyOfPayment earlierDate) = .samePriorityDateNeedsAssessment := by decide

example : article1647AssignmentByDelivery true true = true := rfl
example : article1647AssignmentByDelivery true false = false := rfl
example : article1648GeneralPaymentDuty true true false = true := rfl
example : article1648GeneralPaymentDuty true true true = false := rfl

example : Article1648Defense.expressStipulationInInstrument.maySetUpAgainstBearer = true := rfl
example : Article1648Defense.personalToBearer.maySetUpAgainstBearer = true := rfl
example : Article1648Defense.other.maySetUpAgainstBearer = false := rfl
example : article1649RemainsBoundDespiteUnwantedNegotiation true true = true := rfl
example : article1649RemainsBoundDespiteUnwantedNegotiation true false = false := rfl
example : article1650DispossessedPersonMayPreventPayment true false = false := rfl
example : article1650DispossessedPersonMayPreventPayment true true = true := rfl

example : article1651PaymentCanSupportSubrogation true = true := rfl
example : article1651WithinRightsCeiling false = false := rfl
example : article1652HasRecognizedBasis (some .conventional) = true := rfl
example : article1652HasRecognizedBasis (some .legal) = true := rfl
example : article1652HasRecognizedBasis none = false := rfl

end QuebecLaw.Obligations
