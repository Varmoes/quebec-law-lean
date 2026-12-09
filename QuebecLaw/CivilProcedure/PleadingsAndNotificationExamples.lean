import QuebecLaw.CivilProcedure.PleadingsAndNotification

namespace QuebecLaw.CivilProcedure

example : article104MinisterialModelsPublished true = true := rfl
example : article105OathCompliant true ⟨true, false, true⟩ = false := rfl
example : article105ExaminationAvailable true true = true := rfl
example : article105RejectedForRefusal true true true = false := rfl
example : article106SwornStatementCompliant true true false = false := rfl
example : article106ReferenceIdentifiesSwornFacts true = true := rfl
example : article106PotentialAbuse true = true := rfl
example : article106SwornEvidenceRequired .judicialReview = true := rfl
example : article106SwornEvidencePermitted .other true = true := rfl
example : article106TestimonyBarredBySwornStatementRequirement = false := rfl
example : article107OriginatingFilingSequence false = false := rfl
example : article107ClerkProcessingCompliant true true false = false := rfl
example : article107OtherPleadingFilingCompliant true false = false := rfl
example : article107HearingPleadingTimely 1 true = true := rfl
example : article107OriginatingApplicationMayBeSetDown false = false := rfl
example : article107OriginatingApplicationExpired true false = true := rfl
example : article107FilingTime true true false = .nextOpening := rfl
example : article107FilingTime false true true = .attestedUrgentTime := rfl
example : article107CostsCondition true false true false = false := rfl
example : article108ConfidentialFilingCompliant true false = false := rfl
example : article108ProtectedRecord true true = true := rfl
example : article108ExhibitRemovalPermitted true true true = false := rfl
example : article108PartyMustRetrieve false true = true := rfl
example : article108ClerkMayDestroy false true true true = false := rfl
example : article108MayStayDestruction true = true := rfl
example : article109SeparateNotificationRequired 2 = true := rfl
example : article110MethodMeetsOrdinaryRequirements .mail true true false = false := rfl
example : article110ReceiptDeemsValid true = true := rfl
example : article111BailiffOrDeliveryTimeAllowed false 420 = true := rfl
example : article111BailiffOrDeliveryTimeAllowed false 1261 = false := rfl
example : article111ProfessionalNotificationTimeAllowed true false false 600 = false := rfl
example : article111TechnologicalDeemedAtEightNextWorkingDay false false 1020 = false := rfl
example : article111TechnologicalDeemedAtEightNextWorkingDay false false 1021 = true := rfl
example : article112DistrictAvailable (.firstInstanceJudgment false) = false := rfl
example : article112AuthorizationConditions true true true true = false := rfl
example : article112AuthorizationRecorded true false = false := rfl
example : article113AnyMeansAvailable true = true := rfl
example : article113SignatureProvesAuthenticity true false = false := rfl
example : article114InspectionRequired true = true := rfl
example : article114MayApplyForInspectionOrder true true = true := rfl
example : article115LocationBarApplies (.assemblyOrCommitteeRoom true) = true := rfl
example : article115CourtOfficeAvailable true false = false := rfl
example : article116DeliveryCompliant (.atAppropriatePlace true false) = false := rfl
example : article116ServiceEndorsementCompliant true false = false := rfl
example : article116DeemedPersonallyServedAtRefusal true true = true := rfl
example : article116RefusalDispositionCompliant false = false := rfl
example : article117ServiceRoutePermitted true false (.designatedAdultResident true true) = false := rfl
example : article117ServiceRoutePermitted true true (.bestOtherMethod true) = true := rfl
example : article117RequiredServiceLegalCostsAllowed false = false := rfl
example : article118MayServeDespiteOtherPermittedMethod = true := rfl
example : article118OptionalServiceExtraCostsChargeable false true = true := rfl
example : article119CertificateCompliant ⟨true, true, true, true, true, true, false⟩ = false := rfl
example : article119MayCorrect true true = false := rfl

end QuebecLaw.CivilProcedure
