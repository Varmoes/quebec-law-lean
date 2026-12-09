import QuebecLaw.ConstructionLabour.BargainingMediationAndAgreementApproval

namespace QuebecLaw.ConstructionLabour

example : sectorBargainingNoticeCompliant .representativeAssociations true true true false true 5 5 =
    false := by decide
example : sectorNegotiationTribunalApplicationTimely 30 = true := by decide
example : sectorNegotiationTribunalApplicationTimely 31 = false := by decide
example : sectorMediationStartTimely 9 10 = false := by decide
example : sectorMediationAgreementInPrincipleQualifies .frenchMoreThanHalf true 3 ⟨50, 100⟩ =
    false := by decide
example : sectorMediationAgreementInPrincipleQualifies .englishAtLeastHalf true 3 ⟨50, 100⟩ =
    true := by decide
example : sectorSpecificAgreementQualificationMet true 3 ⟨50, 100⟩ = false := by decide
example : commonConditionsAgreementQualificationMet true 3 2 ⟨51, 100⟩ ⟨50, 100⟩ =
    false := by decide
example : commonConditionsAgreementQualificationMet true 3 2 ⟨51, 100⟩ ⟨51, 100⟩ =
    true := by decide
example : sectorEmployerHoursInBallotReferenceWindow 3 = false := by decide
example : sectorEmployerHoursInBallotReferenceWindow 4 = true := by decide
example : sectorEmployerHoursInBallotReferenceWindow 15 = true := by decide
example : sectorEmployerBargainingAuthorization true true (some false) 9 10 = false := by decide
example : sectorEmployerBargainingAuthorization true true none 6 10 = true := by decide
example : commonAndSectorAgreementBallotStructureCompliant true false = false := by decide
example : sectorEmployerRepresentativenessShare 20 0 = none := by decide

end QuebecLaw.ConstructionLabour
