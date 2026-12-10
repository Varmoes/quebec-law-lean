import QuebecLaw.ConsumerProtection.RepresentationsAndSalesPractices

namespace QuebecLaw.ConsumerProtection.RepresentationsAndSalesPractices

private def lateNotice : WarrantyResolution :=
  ⟨true, false, true, false, true, true⟩

example : resolvedOnSending228_3 lateNotice = true := by decide
example : resolvedOnSending228_3 { lateNotice with underwriterAuthorizedInsurer := true } =
    false := by decide
example : insufficientSupplyAdvertisement231 true true true false = true := by decide
example : defence231 false true true = true := by decide
example : platformDisclosure236_0_1 .mixed true false false true = true := by decide
example : platformDisclosure236_0_1 .dedicatedResale true true false false = false := by decide

private def ticket : TicketResale :=
  ⟨true, true, false, false, true, 1000, 1100, true, true, true⟩

example : resaleConditions236_1 ticket = true := by decide
example : resaleConditions236_1 { ticket with priorExpressMaximumResalePrice := false } =
    false := by decide
example : resaleConditions236_1 { ticket with assignedPlaceOrSeat := true } = false := by decide
example : producerNotifications236_2_1 .location true false false = true := by decide
example : producerNotifications236_2_1 .location true true false = false := by decide
example : deemedParticipant236_6 .priceBreakdown true false = false := by decide
example : thirdPartyPossessionCheck236_6 true true false = false := by decide
example : prohibitedOdometerAct237 false true 100 101 = true := by decide

end QuebecLaw.ConsumerProtection.RepresentationsAndSalesPractices
