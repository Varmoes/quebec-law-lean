import QuebecLaw.AdministrativeLabourTribunal.LegacyProceedingsAndFinalTransition

namespace QuebecLaw.AdministrativeLabourTribunal

example : section260TermEnd true = some 20151231 := rfl
example : section260BarOnFinishingPreviouslyBegunMattersApplies true = true := rfl
example : section261ContinuesBeforeCompetentDivision true = true := rfl
example : section261OriginalAssignmentContinues true true (.threeCommissioners false) = false :=
  rfl
example : section261OriginalAssignmentContinues true true (.oneCommissioner true) = true := rfl
example : section262RulesForPendingMatter true false = .relevantFormerRulesRetained := rfl
example : section262RulesForPendingMatter false true = .tribunalMayApplyFormerRules := rfl
example : section263LegacyRulesApplySupplementarily true true true = false := rfl
example : section263LegacyRulesApplySupplementarily false true false = false := rfl
example : section264OathDeemedCompliantAndSubstitutesForSection66 .labourCode137_32 true =
    true := rfl
example : section265CorrespondingDivisionAssignment true true = false := rfl
example : section266PreservedMemberRemuneration true true 125000 120000 = some 125000 := rfl
example : section266PreservedMemberRemuneration true true 125000 126000 = some 126000 := rfl
example : section266NewMemberTermsSetByGovernment true false = true := rfl
example : section266AdministrativeSupplementPreservedByFirstParagraph = false := rfl
example : section267FormerBenefitsAndTermsContinue true true = false := rfl
example : section268FormerMemberEthicsApply true false = true := rfl
example : section269FormerAssessorAndConciliatorCodeApplies true = false := rfl
example : section270FinalReportsComply true true false 20160701 = true := rfl
example : section270FinalReportsComply true true true 20160701 = false := rfl
example : section270MinisterTablingTimely .resumptionAfterReceiptWhileAssemblyNotSitting 31 =
    false := rfl
example : section271CouncilMemberTermEnd true = some 20151231 := rfl
example : section271MayConcludePendingMatter true true = true := rfl
example : section272ManagementDirectivePermitted .budgetary true false = false := rfl
example : section272DirectiveBindsCommission true = true := rfl
example : section273CancellationPermitted .human true true 20150501 20160101 90 60 = true := rfl
example : section273CancellationPermitted .human true true 20150615 20160101 61 50 = false :=
  rfl
example : section273CancellationPermitted .human true true 20160101 20160101 30 70 = false :=
  rfl
example : section273CancellationEffectiveDate 20150701 = 20150701 := rfl
example : section274MinisterMayEstablishAdvisoryCommittee false = false := rfl
example : section275TransitionalRegulationPermitted true 20161212 = false := rfl
example : section275SpecifiedApplicationDatePermitted true true 20150611 = false := rfl
example : section275SpecifiedApplicationDatePermitted true true 20150612 = true := rfl
example : section277StatutoryMinister = .labourEmploymentAndSocialSolidarity := rfl
example : section277MinisterExercisingAssignedFunctionsUnderOrder1165_2025 = .labour := rfl
example : section277ResponsibilityCoversTribunalFunctions true = true := rfl

end QuebecLaw.AdministrativeLabourTribunal
