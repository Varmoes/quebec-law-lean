import QuebecLaw.Insurers.InsuranceOrganization

namespace QuebecLaw.Insurers.InsuranceOrganization

example : ¬ associationMayApply 4 True True True True := by simp [associationMayApply]
example : ¬ regulatedTitleApplicationInformationCompliant True True (some 10) 10 := by
  simp [regulatedTitleApplicationInformationCompliant, laterEffectiveTimeCompliant]
example : ¬ alternateMeetingCallAvailable False True True := by simp [alternateMeetingCallAvailable]
example : presentlyPayableRepurchase 1000 800 = 800 := by decide
example : ¬ cashShareRepurchaseRequired True True True := by simp [cashShareRepurchaseRequired]
example : ¬ companyNamingRuleApplies .section20 True False True := by
  simp [companyNamingRuleApplies, NamingRule.applies]

end QuebecLaw.Insurers.InsuranceOrganization
