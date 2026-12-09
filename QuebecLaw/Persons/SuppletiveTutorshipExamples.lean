import QuebecLaw.Persons.SuppletiveTutorship

namespace QuebecLaw.Persons

example : article199_1ParentMayDesignate true false true (.collateralRelativeOfChild 3) = true :=
  rfl
example : article199_1ParentMayDesignate true true false (.spouseOfCollateralRelative 4) = false :=
  rfl
example : article199_2DesignationAuthorized (.prospectiveTutor true true .ascendantOfChild)
    true = true := rfl
example : article199_2ApplicationRoute (.prospectiveTutor false true .ascendantOfChild) =
    false := rfl
example : article199_3EffectOfConsent .unableToObtain = .discretionaryAuthorization := rfl
example : article199_3EffectOfConsent (.refused true) = .barredByJustifiedRefusal := rfl
example : article199_4ChildConsentCondition 9 .otherAbsenceOfConsent false = true := rfl
example : article199_4ChildConsentCondition 10 .otherAbsenceOfConsent false = false := rfl
example : article199_4ChildConsentCondition 13 .refuses true = true := rfl
example : article199_4ChildConsentCondition 14 .refuses true = false := rfl
example : article199_4ChildConsentCondition 14 .unableToExpressWill false = true := rfl
example : article199_5MayContest .sharing true = true := rfl
example : article199_5ParentalSubstitutionCondition true false false = false := rfl
example : article199_5ParentalSubstitutionCondition true false true = true := rfl
example : article199_6ParentsOfficesSuspended true true = true := rfl
example : article199_6ParentsOfficesSuspended true false = false := rfl
example : article199_7ExtendsWithNecessaryModifications .ordinaryTutorshipOrParentalAuthority
    true = true := rfl
example : article199_7ExtendsWithNecessaryModifications .dativeTutorAppointment true = false := rfl
example : article199_7ExtendsWithNecessaryModifications .deprivationOfParentalAuthority
    true = false := rfl
example : article199_8CourtMayReinstate (.child 9) true = false := rfl
example : article199_8CourtMayReinstate (.child 10) true = true := rfl
example : article199_8CourtMayReinstate .parent false = false := rfl
example : article199_9OfficeCeases true true = false := rfl
example : article199_9TutorMayApplyForRelief true 10 false = false := rfl
example : article199_9TutorMayApplyForRelief true 9 false = true := rfl
example : article199_10CustomMaySubstitute true true true false = false := rfl
example : article199_10OrdinaryRuleApplies true .suspensionUnder199_6 = true := rfl
example : article199_10OrdinaryRuleApplies true .extensionUnder199_7 = true := rfl
example : article199_10OrdinaryRuleApplies true .otherOrdinaryRuleOfDivision = false := rfl
example : article199_10AuthorityQualified ⟨false, true, true, true, true, false⟩ = false := rfl
example : article199_10AuthorityQualified ⟨false, true, false, true, true, false⟩ = true := rfl
example : article199_10AuthorityQualified ⟨true, false, true, true, true, true⟩ = false := rfl
example : article199_10CertificateConditions .child ⟨true, false, true, true, true, false⟩
    true true true true = true := rfl
example : article199_10CertificateConditions .tutor ⟨true, false, true, true, true, false⟩
    true false true true = false := rfl

end QuebecLaw.Persons
