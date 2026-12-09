import QuebecLaw.Property.AdministrationTerminationAndAccounting

namespace QuebecLaw.Property

example : article1355AdministratorEventEndsDuties .bankruptcy = true := rfl
example : article1355BeneficiaryEventEndsDuties .bankruptcy false = false := rfl
example : article1356EventTerminatesAdministration .objectAchieved = true := rfl
example : article1357NoticeRequirements true true false (.revenueMinister true true) = false := rfl
example : article1357NoticeRequirements true false false (.revenueMinister false true) = false := rfl
example : article1358ResignationEffectiveDay 20 (some 19) = 20 := by decide
example : article1358ResignationEffectiveDay 20 (some 25) = 25 := by decide
example : article1359ReparationOwed true true true true = true := rfl
example : article1359ReparationOwed true true true false = false := rfl
example : article1360InterestedPersonMayApplyForReplacement true false true = true := rfl
example : article1361RepresentativeMustNotify .tutorOnAdultTutorship false = false := rfl
example : article1361RepresentativeMustPreventLoss true true = true := rfl
example : article1362ObligationBindsAfterTermination true false false false false true = true := rfl
example : article1362ObligationBindsAfterTermination true true false false false false = false := rfl
example : article1363JointAccountRequired true true = false := rfl
example : article1363AccountClosed true = true := rfl
example : article1364AccountingRoute false = .judicial := rfl
example : article1365DeliveryPlace (none : Option String) "existing place" = "existing place" := rfl
example : article1366ReceiptMustBeHandedOver true false = true := rfl
example : article1366IndemnityForUnauthorizedUse true true = some .interestOnMoney := rfl
example : article1367ExpenseBorneByBeneficiaryOrTrust .renderingAccount = true := rfl
example : article1368AdministratorInterestStart (some 30) (some 20) = some 20 := by decide
example : article1368BeneficiaryOrTrustInterestStart none = none := rfl
example : article1369NetRemittance 60 20 = 40 := by decide
example : article1369NetRemittance 60 70 = 0 := by decide
example : article1370BeneficiaryObligationSolidary 2 = true := by decide

end QuebecLaw.Property
