import QuebecLaw.PrivateInternationalLaw.JuridicalActsAndContracts

namespace QuebecLaw.PrivateInternationalLaw

example : Article3111Designation.lawForIssue (.expressForWholeAct "A") = some "A" := rfl
example : Article3111Designation.lawForIssue (.expressForPart "A" false) = none := rfl
example : Article3111Designation.lawForIssue (.inferredWithCertaintyFromTerms "B") =
    some "B" := rfl
example : article3111MandatoryDefaultLaw false "Québec" = some "Québec" := rfl
example : article3111MandatoryDefaultLaw true "Québec" = none := rfl

example : article3112ApplicableLaw (some "A") true "B" = "B" := rfl
example : article3112ApplicableLaw none false "B" = "B" := rfl
example : article3112ApplicableLaw (some "A") false "B" = "A" := rfl
example : article3113PresumedClosestConnection false "Québec" (some "A") = some "Québec" :=
  rfl
example : article3113PresumedClosestConnection true "Québec" (some "A") = some "A" := rfl
example : article3113PresumedClosestConnection true "Québec" none = none := rfl

private def ordinaryMovableSale : Article3114CorporealMovableSaleFacts String :=
  ⟨"seller residence", some "seller establishment", true, some "buyer state", false, false, false⟩

example : article3114DefaultSaleLaw false (.corporealMovable ordinaryMovableSale) =
    some "seller establishment" := rfl
example : article3114DefaultSaleLaw false
    (.corporealMovable { ordinaryMovableSale with negotiatedAndConcludedInBuyerConnectingState :=
        true }) = some "buyer state" := rfl
example : article3114DefaultSaleLaw false
    (.corporealMovable { ordinaryMovableSale with expresslyRequiresDeliveryInBuyerConnectingState :=
        true }) = some "buyer state" := rfl
example : article3114DefaultSaleLaw false
    (.corporealMovable { ordinaryMovableSale with mainlyBuyerTermsInResponseToCallForTenders :=
        true }) = some "buyer state" := rfl
example : article3114DefaultSaleLaw false (.immovable "situs") = some "situs" := rfl
example : article3114DefaultSaleLaw true (.immovable "situs") = none := rfl

example : article3115DefaultSaleLaw false (.auction "A") = some "A" := rfl
example : article3115DefaultSaleLaw false (.stockExchange "B") = some "B" := rfl
example : article3115DefaultSaleLaw true (.auction "A") = none := rfl

example : article3116RepresentativeLaw (some "choice") "place of act" false false =
    some "choice" := rfl
example : article3116RepresentativeLaw none "place of act" false true = some "place of act" :=
  rfl
example : article3116RepresentativeLaw none "place of act" false false = none := rfl

example : article3117ConsumerContractLaw ⟨true, true, false, false⟩ (some "choice") "home" =
    .chosenSubjectToMandatoryProtection "choice" "home" := rfl
example : article3117ConsumerContractLaw ⟨true, false, false, false⟩ (some "choice") "home" =
    .noConclusionUnderSpecialRule := rfl
example : article3117ConsumerContractLaw ⟨false, false, true, false⟩ none "home" =
    .defaultLaw "home" := rfl
example : article3117ConsumerContractLaw ⟨false, false, false, true⟩ none "home" =
    .defaultLaw "home" := rfl

example : article3118EmploymentContractLaw (.habitualWork "habit") (some "choice") =
    .chosenSubjectToMandatoryProtection "choice" "habit" := rfl
example : article3118EmploymentContractLaw (.noSingleHabitualState "employer") none =
    .defaultLaw "employer" := rfl

example : Article3119InsuranceFacts.governedByQuebecLaw ⟨true, false, false, true, false, false⟩ =
    true := rfl
example : Article3119InsuranceFacts.governedByQuebecLaw ⟨true, false, false, false, false, false⟩ =
    false := rfl
example : Article3119InsuranceFacts.governedByQuebecLaw ⟨false, false, false, false, false, true⟩ =
    true := rfl
example : article3119SumDuePayableInQuebec true = true := rfl

example : article3120LawForAssignabilityAndAssigneeDebtorRelations "A" = "A" := rfl
example : article3121DefaultArbitrationAgreementLaw false "principal" "arbitral state" false =
    some "principal" := rfl
example : article3121DefaultArbitrationAgreementLaw false "principal" "arbitral state" true =
    some "arbitral state" := rfl
example : article3121DefaultArbitrationAgreementLaw true "principal" "arbitral state" true =
    none := rfl

end QuebecLaw.PrivateInternationalLaw
