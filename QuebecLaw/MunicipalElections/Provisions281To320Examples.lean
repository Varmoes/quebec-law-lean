import QuebecLaw.MunicipalElections.Provisions281To320

namespace QuebecLaw.MunicipalElections.Provisions281To320

example : ¬ missingInitialsRequiresRejection True True := fun h => h.2 trivial
example : ¬ stubAloneJustifiesBallotRejection := id
example : ¬ circleMarkAloneJustifiesBallotRejection := id
example : ballotBoxAndStatementDeliveryComplete True True True := ⟨trivial, trivial, trivial⟩
example : ¬ mustNotifyMinisterOfMissingElectionMaterials True False := fun h => h.2
example : returningOfficerMustSeekTieRecount True := trivial
example : ¬ declarationCopySentTimely True 4 := fun h => (by decide : ¬ 4 ≤ 3) h.2
example : ¬ mayPermitUsedBallotExamination False := id
example : ¬ ordinaryRecountApplicationTimely True True 5 := fun h => (by decide : ¬ 5 ≤ 4) h.2.2
example : ¬ recountApplicationDecisionAppealable := id
example : judgeExaminesProperRecountMaterial False True False True :=
  ⟨trivial, .inr ⟨id, trivial⟩⟩

end QuebecLaw.MunicipalElections.Provisions281To320
