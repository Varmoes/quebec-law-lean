namespace QuebecLaw.AdministrativeLabourTribunal

/-- Fixed dates are represented as YYYYMMDD. Elapsed-day inputs use ordinary calendar days. -/
def section260TermEnd (clpMemberOtherThanCommissionerAppointedUnder385Paragraph4Or5 : Bool) :
    Option Nat :=
  if clpMemberOtherThanCommissionerAppointedUnder385Paragraph4Or5 then some 20151231 else none

def section260BarOnFinishingPreviouslyBegunMattersApplies
    (clpMemberOtherThanCommissionerAppointedUnder385Paragraph4Or5 : Bool) : Bool :=
  clpMemberOtherThanCommissionerAppointedUnder385Paragraph4Or5

def section261ContinuesBeforeCompetentDivision (pendingBeforeEitherLegacyCommission : Bool) :
    Bool :=
  pendingBeforeEitherLegacyCommission

inductive LegacyTribunalAssignment
  | oneCommissioner (becameMemberUnder258 : Bool)
  | threeCommissioners (allBecameMembers : Bool)
  | other

def section261OriginalAssignmentContinues (pendingBeforeEitherLegacyCommission : Bool)
    (hearingBegunOrUnderAdvisement : Bool) (assignment : LegacyTribunalAssignment) : Bool :=
  pendingBeforeEitherLegacyCommission && hearingBegunOrUnderAdvisement &&
    match assignment with
    | .oneCommissioner becameMember => becameMember
    | .threeCommissioners becameMembers => becameMembers
    | .other => false

inductive TransitionalEvidenceAndProcedure
  | relevantFormerRulesRetained
  | tribunalMayApplyFormerRules
  | currentRulesAsAppropriateToStage
  deriving DecidableEq

def section262RulesForPendingMatter (hearingBegun tribunalConsidersCurrentRulesPrejudicial : Bool) :
    TransitionalEvidenceAndProcedure :=
  if hearingBegun then .relevantFormerRulesRetained
  else if tribunalConsidersCurrentRulesPrejudicial then .tribunalMayApplyFormerRules
  else .currentRulesAsAppropriateToStage

def section263LegacyRulesApplySupplementarily
    (section105Paragraph1RegulationMade ruleApplicableBeforeLegacyCommission
      consistentWithCurrentAct : Bool) : Bool :=
  !section105Paragraph1RegulationMade && ruleApplicableBeforeLegacyCommission &&
    consistentWithCurrentAct

inductive FormerCommissionerOath
  | industrialAccidentsAct412
  | labourCode137_32
  | other
  deriving DecidableEq

def section264OathDeemedCompliantAndSubstitutesForSection66
    (oath : FormerCommissionerOath) (commissionerBecameMemberUnder258 : Bool) : Bool :=
  commissionerBecameMemberUnder258 && decide (oath ≠ .other)

def section265CorrespondingDivisionAssignment
    (assignedToDivisionOrRegionByCompetentFormerAuthority
      presidentDecidedOtherwise : Bool) : Bool :=
  assignedToDivisionOrRegionByCompetentFormerAuthority && !presidentDecidedOtherwise

/-- Compare base remuneration alone. Additional pay for administrative office is excluded. -/
def section266PreservedMemberRemuneration (becameMemberUnder258 remunerationRegulationInForce : Bool)
    (rateOnDecember31_2015 prescribedRate : Nat) : Option Nat :=
  if !becameMemberUnder258 then none
  else if remunerationRegulationInForce then some (max rateOnDecember31_2015 prescribedRate)
  else some rateOnDecember31_2015

def section266NewMemberTermsSetByGovernment
    (becameMemberAfterEstablishment section61RegulationInForce : Bool) : Bool :=
  becameMemberAfterEstablishment && !section61RegulationInForce

def section266AdministrativeSupplementPreservedByFirstParagraph : Bool := false

def section267FormerBenefitsAndTermsContinue
    (becameMemberUnder258 remunerationAndConditionsRegulationInForce : Bool) : Bool :=
  becameMemberUnder258 && !remunerationAndConditionsRegulationInForce

def section268FormerMemberEthicsApply
    (memberSubjectToCodeAtFormerBody section67CodeEstablished : Bool) : Bool :=
  memberSubjectToCodeAtFormerBody && !section67CodeEstablished

def section269FormerAssessorAndConciliatorCodeApplies (section89CodeInForce : Bool) : Bool :=
  !section89CodeInForce

def section269FormerCodeVersionDate : Nat := 20151231

def section270FinalReportsComply
    (submittedToMinisterByTribunal coversEntirePreviouslyUnreportedPeriod namesAnyoneInLegacyMatters :
      Bool) (submissionDate : Nat) : Bool :=
  submittedToMinisterByTribunal && coversEntirePreviouslyUnreportedPeriod &&
    !namesAnyoneInLegacyMatters && decide (submissionDate ≤ 20160701)

inductive FinalReportTablingTrigger where
  | receiptWhileAssemblySitting
  | resumptionAfterReceiptWhileAssemblyNotSitting

def section270MinisterTablingTimely (_trigger : FinalReportTablingTrigger)
    (daysAfterTrigger : Nat) : Bool :=
  decide (daysAfterTrigger ≤ 30)

def section271CouncilMemberTermEnd (memberFromEitherLegacyCommission : Bool) : Option Nat :=
  if memberFromEitherLegacyCommission then some 20151231 else none

def section271MayConcludePendingMatter
    (memberFromEitherLegacyCommission pendingBeforeMemberOnDecember31_2015 : Bool) : Bool :=
  memberFromEitherLegacyCommission && pendingBeforeMemberOnDecember31_2015

inductive TransitionResource where
  | human
  | budgetary
  | physical
  | information

def section272ManagementDirectivePermitted (_resource : TransitionResource)
    (commissionReferredToInAct toFacilitateEstablishmentOfStatutoryBodies : Bool) : Bool :=
  commissionReferredToInAct && toFacilitateEstablishmentOfStatutoryBodies

def section272DirectiveMaySpecifyInformationAndDeadline (directiveUnderSection272 : Bool) : Bool :=
  directiveUnderSection272

def section272DirectiveBindsCommission (directiveUnderSection272 : Bool) : Bool :=
  directiveUnderSection272

def section273CancellationPermitted (_resource : TransitionResource)
    (decisionOfCommissionReferredToInAct ministerConsidersResourceImpactContraryToFutureInterests :
      Bool) (originalDecisionDate applicableBodyStartDate
    daysAfterDecision daysAfterJune12_2015 : Nat) : Bool :=
  decisionOfCommissionReferredToInAct && ministerConsidersResourceImpactContraryToFutureInterests &&
    decide (20150415 ≤ originalDecisionDate ∧ originalDecisionDate < applicableBodyStartDate) &&
    (if originalDecisionDate < 20150612 then decide (daysAfterJune12_2015 ≤ 60)
     else decide (daysAfterDecision ≤ 60))

def section273CancellationEffectiveDate (cancellationDecisionDate : Nat) : Nat :=
  cancellationDecisionDate

def section274MinisterMayEstablishAdvisoryCommittee (forPurposesOfSection272Or273 : Bool) : Bool :=
  forPurposesOfSection272Or273

def section275TransitionalRegulationPermitted
    (necessaryOrUsefulForApplicationOrPurpose : Bool) (regulationMadeDate : Nat) : Bool :=
  necessaryOrUsefulForApplicationOrPurpose && decide (regulationMadeDate < 20161212)

def section275SpecifiedApplicationDatePermitted
    (validTransitionalRegulation specifiesApplicationDate : Bool) (applicationDate : Nat) : Bool :=
  validTransitionalRegulation && specifiesApplicationDate && decide (20150612 ≤ applicationDate)

inductive TribunalResponsibleMinister where
  | labourEmploymentAndSocialSolidarity
  | labour
  deriving DecidableEq

def section277StatutoryMinister : TribunalResponsibleMinister := .labourEmploymentAndSocialSolidarity

def section277MinisterExercisingAssignedFunctionsUnderOrder1165_2025 :
    TribunalResponsibleMinister :=
  .labour

def section277ResponsibilityCoversTribunalFunctions (tribunalFunctionAssignedByAnotherAct : Bool) :
    Bool :=
  tribunalFunctionAssignedByAnotherAct

end QuebecLaw.AdministrativeLabourTribunal
