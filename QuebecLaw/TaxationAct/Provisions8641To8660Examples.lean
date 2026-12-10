import QuebecLaw.TaxationAct.Provisions8641To8660

namespace QuebecLaw.TaxationAct.Provisions8641To8660

private def verified : Context := ⟨fun _ => True⟩

example : acquisitionCostRepaymentTax verified True True False 70 25 45 :=
  ⟨trivial, trivial, trivial, id, rfl⟩

example : partnershipProjectCertificateRevocationTax verified True True True 100 (1 / 4) 25 :=
  ⟨trivial, trivial, trivial, trivial, by decide⟩

example : projectRevocationAssessmentBalanceDueDay verified True True 50 40 40 :=
  ⟨trivial, trivial, trivial, rfl⟩

example : ¬ propertyRecaptureIncorporatedRuleApplies verified .section1129Point0Point0Point2 False :=
  fun h => h.2.2.1 rfl

end QuebecLaw.TaxationAct.Provisions8641To8660
