import QuebecLaw.CivilProcedure.VenueAndAbuseOfProcedure

namespace QuebecLaw.CivilProcedure

example : appealSeatForDistrict "Saint-François" = .montreal := rfl
example : appealSeatForDistrict "Québec" = .quebec := rfl
example : GeneralVenueFacts.permitsVenue
    ⟨true, false, true, true, true, false, true, true⟩ = false := rfl
example : OptionalVenueGround.permitsVenue (.extracontractualLiability false true) = true := rfl
example : ProtectedVenueGround.permitsVenue (.insurance false false true) = true := rfl
example : personalStatusCapacityOrIntegrityVenue false false true true true = false := rfl
example : familyMatterVenue true false true true true false false = true := rfl
example : adoptionVenue false false false true = false := rfl
example : successionMatterVenue false false true false false false false = true := rfl
example : incidentalApplicationVenue false = false := rfl
example : chiefMayExceptionallyTransferToOtherDistrict true true = true := rfl
example : courtHasEnumeratedGeneralPower .protectionOrder = true := rfl
example : courtMayUseFirstInstanceInformalProcedure true true
    (.hearPersonWhoseInterestsMayBeAffected false) = false := rfl
example : courtMayDeclareAbuseOnGround .vexatiousOrQuarrelsomeConduct = true := rfl
example : FamilyProcedureAbuseReview.considersEnumeratedFactors ⟨true, true, true, false⟩ =
    false := rfl
example : burdenShiftsToInitiatorOfPotentiallyAbusiveProcedure true = true := rfl
example : beforeTrialAbuseApplicationMeetsNoticeAndFilingDeadline true true 10 9 = false := rfl
example : abuseApplicationHasFirstInstancePriority true true = true := rfl
example : abuseProcedureMeasureAvailable .dismissalOrRejection false true true = false := rfl
example : abuseProcedureMeasureAvailable (.provisionForCosts true true) false true true =
    true := rfl
example : courtMustAwardOtherPartysProfessionalFeesAndDisbursements true true = true := rfl
example : courtMayAddressDamagesAmountLater true false true = true := rfl
example : appellateCourtMayRemitAbuseDamagesAssessment false true = false := rfl
example : courtMayRequireChiefsPriorAuthorizationForFurtherProcedure true = true := rfl

end QuebecLaw.CivilProcedure
