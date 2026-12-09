/-! Partial models of C-72.01 sections 52–59. -/
namespace QuebecLaw.MunicipalCourts.CourtOrganisation

/-- Section 52. Each municipal court sitting is presided over by a single judge. -/
def sittingPresidingJudgeCountCompliant (count : Nat) : Prop := count = 1

/-- Section 53. Working-day sittings are subject to Code of Civil Procedure art. 82. -/
def ordinarySittingDayAllowed (workingDay civilProcedureArticle82Permits : Prop) : Prop :=
  workingDay ∧ civilProcedureArticle82Permits

/-- Section 53. After 18:00, at least one in two sittings, or at least one in three
after 18:00 or on Saturday when the chief judge’s reduced proportion applies. -/
def sittingScheduleCompliant (total evenings eveningsOrSaturdays : Nat)
    (reducedAuthorizationApplies : Bool) : Prop :=
  evenings ≤ eveningsOrSaturdays ∧ eveningsOrSaturdays ≤ total ∧
    (if reducedAuthorizationApplies then total ≤ 3 * eveningsOrSaturdays
      else total ≤ 2 * evenings)

def reducedScheduleAuthorizationMayIssue (chiefJudgeSatisfiedCircumstancesWarrant
    chiefJudgeFixedTerms : Prop) : Prop :=
  chiefJudgeSatisfiedCircumstancesWarrant ∧ chiefJudgeFixedTerms

def authorizationOrRevocationNoticeCompliant (postedInCourtOffice sentToMinister : Prop) :
    Prop := postedInCourtOffice ∧ sentToMinister

/-- Section 54. The court controls timing under the chief judge’s authority. -/
def trialOrJudgmentTimingMayBeFixed (underChiefJudgeAuthority withinJurisdiction : Prop) :
    Prop := underChiefJudgeAuthority ∧ withinJurisdiction

/-- Section 55. A common court can sit in a municipality concerned when that location
is established in the agreement. A further location at the chief place depends on size
and the approved establishment instrument. -/
def sittingVenueAllowed (chiefPlace commonCourt municipalityOfMatterIsDifferentAndVenueThere
    venueAgreedForThatMunicipality additionalLocationInChiefPlaceMunicipality
    geographicalSizeWarrants approvedInstrumentSpecifiesVenue : Prop) : Prop :=
  chiefPlace ∨
    (commonCourt ∧ municipalityOfMatterIsDifferentAndVenueThere ∧ venueAgreedForThatMunicipality) ∨
    (additionalLocationInChiefPlaceMunicipality ∧ geographicalSizeWarrants ∧
      approvedInstrumentSpecifiesVenue)

/-- Section 56. A temporary venue ends when impossibility ceases or adaptation is approved. -/
def temporaryForceMajeureVenueApplies (forceMajeurePreventsRegularVenue
    ministerDesignatedVenue continuingImpossibility amendmentApproved : Prop) : Prop :=
  forceMajeurePreventsRegularVenue ∧ ministerDesignatedVenue ∧ continuingImpossibility ∧
    ¬ amendmentApproved

def regularVenueCompliant (specifiedInApprovedEstablishmentInstrumentOrAmendment : Prop) :
    Prop := specifiedInApprovedEstablishmentInstrumentOrAmendment

/-- Section 56.1. Policies require agreement with the chief judge. -/
def municipalPolicyAdoptionCompliant (municipalJudgesActWithChiefJudge compatibleWithAct
    accountsForMunicipalCourtsSpecificCharacter : Prop) : Prop :=
  municipalJudgesActWithChiefJudge ∧ compatibleWithAct ∧
    accountsForMunicipalCourtsSpecificCharacter

/-- Section 56.2. The voting counts refer to all municipal judges. -/
def municipalRegulationAdoptionCompliant (totalJudges votesFor : Nat)
    (chiefJudgeAgrees approvedConsultationMethod necessaryForJurisdiction
      compatibleWithActAndBothProcedureCodes uniformOrVariesByCoordinatingRegion
      criminalOrPenal subjectToGovernmentApproval regulationsActExceptDivisionVApplies
      postedInEachConcernedCourt : Prop) : Prop :=
  totalJudges < 2 * votesFor ∧ votesFor ≤ totalJudges ∧ chiefJudgeAgrees ∧
    approvedConsultationMethod ∧ necessaryForJurisdiction ∧ compatibleWithActAndBothProcedureCodes ∧
    uniformOrVariesByCoordinatingRegion ∧ (¬ criminalOrPenal → subjectToGovernmentApproval) ∧
    regulationsActExceptDivisionVApplies ∧ postedInEachConcernedCourt

/-- Section 57. The responsible municipality sets the clerk’s pay by resolution. -/
def clerkAppointmentCompliant (responsibleMunicipalCouncil appointmentAndSalaryByResolution :
    Prop) : Prop := responsibleMunicipalCouncil ∧ appointmentAndSalaryByResolution

def deputyClerkAppointmentAllowed (responsibleMunicipalCouncil appointedByResolution : Prop) :
    Prop := responsibleMunicipalCouncil ∧ appointedByResolution

/-- Section 58. The clerk and deputy are court officers and supervised by the judge. -/
def judicialClerkFunctionCompliant (isClerkOrDeputy judgeSupervises : Prop) : Prop :=
  isClerkOrDeputy ∧ judgeSupervises

def delegatedClericalActAllowed (clerkDesignatedRegistryPersonnel inPlaceOfClerkOrDeputy
    requiresAdjudicativePower requiresDiscretionaryPower : Prop) : Prop :=
  clerkDesignatedRegistryPersonnel ∧ inPlaceOfClerkOrDeputy ∧ ¬ requiresAdjudicativePower ∧
    ¬ requiresDiscretionaryPower

/-- Section 59. The place of representation depends on the represented party. -/
def clerkActivityProhibited (isClerkOrDeputy representsMunicipalityBeforeCourt
    representsAnotherPersonBeforeMunicipalCourt governmentDeclaredFunctionIncompatible : Prop) :
    Prop :=
  isClerkOrDeputy ∧ (representsMunicipalityBeforeCourt ∨
    representsAnotherPersonBeforeMunicipalCourt ∨ governmentDeclaredFunctionIncompatible)

end QuebecLaw.MunicipalCourts.CourtOrganisation
