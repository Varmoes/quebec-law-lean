import QuebecLaw.Obligations.MandataryObligations

namespace QuebecLaw.Obligations

example : Article2138PerformanceFacts.complies ⟨true, true, true, true, true⟩ = true := rfl
example : Article2138PerformanceFacts.complies ⟨true, true, true, true, false⟩ = false := rfl
example : article2139ProgressReportRequired true true false = true := rfl
example : article2139ProgressReportRequired true false true = true := rfl
example : article2139ProgressReportRequired false true true = false := rfl
example : article2139CompletionNoticeWithoutDelayRequired true = true := rfl

example : Article2140SubstitutionFacts.performanceRoute ⟨false, false, false, false⟩ =
    .mustPerformPersonally := rfl
example : Article2140SubstitutionFacts.performanceRoute ⟨true, false, false, false⟩ =
    .mayUseAuthorizedSubstitute := rfl
example : Article2140SubstitutionFacts.performanceRoute ⟨false, true, true, true⟩ =
    .mustAppointSubstitute := rfl
example : Article2140SubstitutionFacts.performanceRoute ⟨false, true, false, true⟩ =
    .mustPerformPersonally := rfl

example : article2141MandataryAccountability false = .substituteActsTreatedAsOwn := rfl
example : article2141MandataryAccountability true = .careInSelectionAndInstructions := rfl
example : article2141MandatorHasDirectActionAgainstSubstitute true = true := rfl
example : article2142AssistancePermitted false false = true := rfl
example : article2142AssistancePermitted true false = false := rfl
example : article2142AssistancePermitted false true = false := rfl
example : article2142MandataryRemainsLiableForActs true = true := rfl

example : Article2143DoubleMandateFacts.noticeToEachMandatorRequired ⟨true, false, false⟩ =
    true := rfl
example : Article2143DoubleMandateFacts.noticeToEachMandatorRequired ⟨true, true, false⟩ =
    false := rfl
example : Article2143DoubleMandateFacts.noticeToEachMandatorRequired ⟨true, false, true⟩ =
    false := rfl
example : Article2143DoubleMandateFacts.mustActImpartially ⟨true, true, true⟩ = true := rfl
example : article2143MaySeekNullity true true = true := rfl
example : article2143MaySeekNullity false true = false := rfl

example : Article2144JointMandateFacts.isEffective ⟨true, false, false⟩ = false := rfl
example : Article2144JointMandateFacts.mustActJointly ⟨true, true, false⟩ = true := rfl
example : Article2144JointMandateFacts.mustActJointly ⟨true, true, true⟩ = false := rfl
example : Article2144JointMandateFacts.solidarilyBound ⟨true, true, true⟩ = true := rfl
example : article2145ExceedsPowers true false = true := rfl
example : article2145ExceedsPowers true true = false := rfl

example : Article2146SelfBenefitFacts.additionalIndemnity ⟨some (.information 400), false, false⟩ =
    some 400 := rfl
example : Article2146SelfBenefitFacts.additionalIndemnity
    ⟨some (.propertyOtherThanMoney 120), false, false⟩ = some 120 := rfl
example : Article2146SelfBenefitFacts.additionalIndemnity ⟨some (.sums 30), false, false⟩ =
    some 30 := rfl
example : Article2146SelfBenefitFacts.additionalIndemnity ⟨some (.sums 30), true, false⟩ =
    none := rfl
example : Article2146SelfBenefitFacts.additionalIndemnity ⟨some (.sums 30), false, true⟩ =
    none := rfl

example : article2147SelfContractViolatesRule true false false = true := rfl
example : article2147SelfContractViolatesRule true true false = false := rfl
example : article2147SelfContractViolatesRule true false true = false := rfl
example : article2147MayInvokeResultingNullity true false = false := rfl
example : article2147MayInvokeResultingNullity true true = true := rfl
example : article2148MayReduceDamages true = true := rfl
example : article2148MayReduceDamages false = false := rfl

end QuebecLaw.Obligations
