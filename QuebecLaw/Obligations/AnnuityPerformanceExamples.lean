import QuebecLaw.Obligations.AnnuityPerformance

namespace QuebecLaw.Obligations

example : article2378UnseizableCapital true true 100 80 = 80 := by decide
example : article2378UnseizableCapital false true 100 80 = 0 := rfl
example : article2378UnseizableCapital true false 100 80 = 0 := rfl

example : article2379DesignationRegime false false = .stipulationForAnother := rfl
example : article2379DesignationRegime true false =
    .adaptedInsuranceBeneficiaryAndSubrogatedPolicyholderRules := rfl
example : article2379DesignationRegime false true = .notClassifiedUnderThisArticle := rfl

example : article2380Continuation true false = .stipulatedForSurvivingJointAnnuitants := rfl
example : article2380Continuation false true = .presumedForSurvivingSpouse := rfl
example : article2380Continuation false false = .notEstablishedUnderThisArticle := rfl

example : article2381ProratedAmount 900 10 30 = some ⟨9000, 30⟩ := by decide
example : article2381ProratedAmount 900 31 30 = none := by decide
example : article2381ProratedAmount 900 0 0 = none := by decide
example : article2381MayDemandOrdinaryPayment false = false := rfl
example : article2381AdvancePaymentVested true true = true := rfl
example : article2381AdvancePaymentVested true false = false := rfl

example : (Article2382PaymentPeriodFacts.mk true true true).complies = true := rfl
example : (Article2382PaymentPeriodFacts.mk true false true).complies = false := rfl
example : article2383CapitalOfferReleasesDebtor = false := rfl

example : (Article2384SubstitutionRoute.debtorReplacement true false).requirementsMet =
    false := rfl
example : Article2384SubstitutionRoute.requirementsMet
    (.immovableOwnerSecurityReplacement true true) = true := rfl
example : Article2384AnnuitantResponse.objectToSubstitutionAsSuch.allowed = false := rfl
example : Article2384AnnuitantResponse.contestResultingAnnuityValue.allowed = true := rfl

example : article2385SubstitutionEffects true true true = ⟨true, true, true⟩ := rfl
example : article2385SubstitutionEffects true true false = ⟨true, true, false⟩ := rfl
example : article2385SubstitutionEffects true false true = ⟨false, false, false⟩ := rfl
example : Article2386NonpaymentRemedy.demandCapitalOnNonpaymentAlone.availableUnderNonpaymentRule =
    false := rfl
example : Article2386NonpaymentRemedy.availableUnderNonpaymentRule
    .requireReplacementByAuthorizedInsurer = true := rfl
example : article2386MayDemandCapital false false false = false := rfl
example : article2386MayDemandCapital false true false = true := rfl
example : article2386MayDemandCapital false false true = true := rfl

example : article2387MayRequireSaleSubjectToAnnuity = false := rfl
example : article2387MayRequireSurety true false = false := rfl
example : article2387MayRequireSurety true true = true := rfl
example : article2387CapitalDueAccordingToRankAtDistribution true = true := rfl
example : article2388CapitalValue 5000 = 5000 := rfl

end QuebecLaw.Obligations
