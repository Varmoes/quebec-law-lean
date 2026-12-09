import QuebecLaw.OccupationalHealthAndSafety.CommissionPowersAndInformation

namespace QuebecLaw.OccupationalHealthAndSafety

example : ¬ section165_auditAndCertificateRequirements True True False True :=
  fun audit => audit.2.1 trivial

example : section166_commissionPolicyFunctions True True := ⟨trivial, trivial⟩

example : ¬ section167_projectFundingGround True True True True :=
  fun funding => funding.2.2.2 trivial

example : ¬ section167_1_certificationRegulationDuty True True False :=
  fun duty => (duty trivial).2

example : section167_2_incentiveRegulationRequirements True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ section168_occupationalHealthResearchApprovalRequirement True False :=
  fun duty => duty trivial

example : ¬ section169_governmentMayEstablishResearchBody False True :=
  fun authority => authority.1

example : section170_tablingRequirement False False True :=
  ⟨id, fun _ => trivial⟩

example : ¬ section170_1_mayAgreeToObtainGovernmentResourcesOrServices True False :=
  fun agreement => agreement.2

example : ¬ section172_delegateExaminationPower True True .imposeImprisonment := id

example : section172_1_commissionMayAuthorizeExercise .payEquityAct True := trivial

example : ¬ section173_commissionMayRequireInformation False := id

example : ¬ section173_1_assistanceDuty True False := fun duty => duty trivial

example : ¬ section174_specificDisclosureAllowed True False .ministerOfEmploymentAndSocialSolidarity :=
  fun disclosure => disclosure.2

example : section174_1_informationAgreementDuty True := trivial

example : section174_1_1_parentalInsuranceInformationAgreementDuty True := trivial

example : ¬ section174_2_guiltyFindingDisclosureDuty True True False :=
  fun duty => duty ⟨trivial, trivial⟩

example : ¬ section174_3_professionalConductMeasuresDuty False := id

example : ¬ section175_professionalAccessAllowed .research True False :=
  fun access => access.2

example : ¬ section176_commissionHasExclusiveJurisdiction False := id

end QuebecLaw.OccupationalHealthAndSafety
