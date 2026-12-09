namespace QuebecLaw.IndustrialAccidents

/-- A-3.001, s. 24.1. The plan must provide similar standards for the matter covered. -/
def kahnawakeSpecialPlanAgreementQualifies
    (governmentAndMohawksRepresentedByMohawkCouncil matterWithinAct
      permitsSpecialPlan ensuresSimilarStandards : Bool) : Bool :=
  governmentAndMohawksRepresentedByMohawkCouncil && matterWithinAct &&
    permitsSpecialPlan && ensuresSimilarStandards

/-- A-3.001, s. 24.2. A qualifying agreement prevails over a contrary Act
provision unless the agreement itself provides otherwise. -/
def kahnawakeAgreementOverridesContraryAct
    (agreementUnder24_1 contraryActProvision agreementProvidesOtherwise : Bool) : Bool :=
  agreementUnder24_1 && contraryActProvision && !agreementProvidesOtherwise

/-- A-3.001, s. 24.3. Regulatory measures may include adaptations to legislation
or its subordinate instruments to recognize the agreement. -/
def kahnawakeImplementationRegulationAuthorized
    (necessaryToImplementSubdivision priorConcurrenceThroughMohawkCouncil : Bool) : Bool :=
  necessaryToImplementSubdivision && priorConcurrenceThroughMohawkCouncil

inductive KahnawakeAgreementTablingClock where
  | signatureWhenAssemblySitting (daysSinceSignature : Nat)
  | resumptionWhenAssemblyNotSitting (daysSinceResumption : Nat)

/-- A-3.001, s. 24.4. -/
def kahnawakeAgreementTablingTimely : KahnawakeAgreementTablingClock → Bool
  | .signatureWhenAssemblySitting days | .resumptionWhenAssemblyNotSitting days => days ≤ 30

def kahnawakeAgreementCommitteeReviewComplete
    (agreementExamined everyRegulationUnder24_3FirstParagraphExamined : Bool) : Bool :=
  agreementExamined && everyRegulationUnder24_3FirstParagraphExamined

/-- A-3.001, s. 24.5. Each site must post by commencement and retain the
agreement through the required five-year period if it ceases to have effect. -/
def kahnawakeAgreementWebsitePostingCompliant
    (labourMinistryPostedByCommencement executiveCouncilMinistryPostedByCommencement
      commissionPostedByCommencement ceasedToHaveEffect
      retainedOnAllThreeSitesForFiveYearsAfterCessation : Bool) : Bool :=
  labourMinistryPostedByCommencement && executiveCouncilMinistryPostedByCommencement &&
    commissionPostedByCommencement &&
    (!ceasedToHaveEffect || retainedOnAllThreeSitesForFiveYearsAfterCessation)

/-- A-3.001, s. 24.6. -/
def kahnawakeAdministrativeAgreementAuthorized
    (betweenCommissionAndMohawkCouncil facilitatesSection24_1Agreement : Bool) : Bool :=
  betweenCommissionAndMohawkCouncil && facilitatesSection24_1Agreement

/-- A-3.001, s. 25. Personal liability does not enter the grant of Act rights. -/
def industrialAccidentRightConferredWithoutRegardToPersonalLiability
    (rightConferredByAct : Bool) : Bool :=
  rightConferredByAct

/-- A-3.001, s. 26. Employer default does not prevent exercise of a worker's Act rights. -/
def employerDefaultDoesNotBarWorkerRight (rightOfWorkerUnderAct : Bool) : Bool :=
  rightOfWorkerUnderAct

/-- A-3.001, s. 27. A death or severe permanent physical or mental impairment
prevents exclusion on this ground. Qualification under other provisions is separate. -/
def grossAndWilfulNegligenceExcludesEmploymentInjury
    (injuryOrDisease aroseSolelyFromVictimWorkersGrossAndWilfulNegligence
      resultedInDeathOrSeverePermanentPhysicalOrMentalImpairment : Bool) : Bool :=
  injuryOrDisease && aroseSolelyFromVictimWorkersGrossAndWilfulNegligence &&
    !resultedInDeathOrSeverePermanentPhysicalOrMentalImpairment

end QuebecLaw.IndustrialAccidents
