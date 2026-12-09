import QuebecLaw.LabourStandards.MinimumWageAndPayment

open QuebecLaw.LabourStandards

example : section40MinimumWageMet 1600 1600 = true := rfl
example : section40MinimumWageMet 1599 1600 = false := rfl
example : section41PecuniaryBenefitExcluded true = true := rfl
example : section41_1EmployerRateProhibited true true true false 1000 1200 = false := rfl
example : section41_2AgencyRateProhibited true true true true 1000 1200 = true := rfl
example : section42PaymentFormAllowed (.cash false) = false := rfl
example : section42ChequeDeemedUnpaid .publishedFrenchReceipt true false = false := rfl
example : section42ChequeDeemedUnpaid .publishedEnglishIssue true false = true := rfl
example : section43RegularIntervalCompliant true false true 17 = false := rfl
example : section43RegularIntervalCompliant true true true 31 = true := rfl
example : section43ExtraWagesMayBeDeferred true false true = true := rfl
example : section43FirstPaymentWithinPeriod true = true := rfl
example : section44DeliveryPermitted (.inPersonToEmployee true false) = false := rfl
example : section44DeliveryPermitted (.thirdParty false) = false := rfl
example : section44DeliveryPermitted .transferOrMail = true := rfl
