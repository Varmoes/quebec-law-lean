/-! Partial Courts of Justice Act sections 21 through 48. -/
namespace QuebecLaw.CourtsOfJustice.SuperiorCourtLeadershipAndDistricts

inductive LeadershipOffice where
  | chief | seniorAssociate | associate | other
  deriving DecidableEq

def montrealDivisionDistricts : List String :=
  ["Beauharnois", "Bedford", "Drummond", "Gatineau", "Iberville", "Joliette", "Labelle",
    "Laval", "Longueuil", "Mégantic", "Montréal", "Pontiac", "Richelieu", "Saint-François",
    "Saint-Hyacinthe", "Terrebonne"]

def quebecDivisionDistricts : List String :=
  ["Abitibi", "Alma", "Arthabaska", "Baie-Comeau", "Beauce", "Bonaventure", "Charlevoix",
    "Chicoutimi", "Frontenac", "Gaspé", "Kamouraska", "Mingan", "Montmagny", "Québec",
    "Rimouski", "Roberval", "Rouyn-Noranda", "Saint-Maurice", "Témiscamingue", "Trois-Rivières"]

inductive AppointmentGroup where
  | montreal | longueuil | laval | terrebonne | drummond | joliette | quebec | gaspeBonaventure
  | meganticSaintFrancois | troisRivieres | abitibiRouynNorandaTemiscamingue
  | saintFrancoisBedford | gatineauLabellePontiac | alma | roberval | chicoutimi | rimouski
  | saintMaurice | baieComeauMingan | ministerialOrder
  deriving DecidableEq

/-- Section 32. Appointment groups can cover overlapping districts. -/
def AppointmentGroup.numberOfJudges : AppointmentGroup → Nat
  | .montreal => 89
  | .longueuil => 2
  | .laval => 1
  | .terrebonne => 2
  | .drummond | .joliette => 1
  | .quebec => 29
  | .gaspeBonaventure => 1
  | .meganticSaintFrancois | .troisRivieres | .abitibiRouynNorandaTemiscamingue => 3
  | .saintFrancoisBedford => 4
  | .gatineauLabellePontiac => 5
  | .alma | .roberval => 1
  | .chicoutimi => 3
  | .rimouski => 2
  | .saintMaurice => 1
  | .baieComeauMingan => 2
  | .ministerialOrder => 10

def supernumeraryResidenceCompliant (sameResidenceAsBeforeStatusChange : Prop) : Prop :=
  sameResidenceAsBeforeStatusChange

def chiefJusticeDirectsGeneralJudicialPolicy (officer : LeadershipOffice) : Prop :=
  officer = .chief

def divisionJudicialSupervisionAuthorityFrench (officer : LeadershipOffice)
    (residesInDivision : Prop) : Prop :=
  officer ≠ .other ∧ residesInDivision

def associateAssistsMontrealBasedLeader (chiefOrSeniorAssociateResidesInMontreal : Prop) :
    Prop := chiefOrSeniorAssociateResidesInMontreal

def associateOrderOrSignatureEffective (officer : LeadershipOffice)
    (withinChiefJusticeCompetence officialAct : Prop) : Prop :=
  (officer = .associate ∨ officer = .seniorAssociate) ∧
    withinChiefJusticeCompetence ∧ officialAct

def alternateResidenceAuthorized (governmentAuthorizes ministerRecommends chiefConsents :
    Prop) : Prop := governmentAuthorizes ∧ ministerRecommends ∧ chiefConsents

def rotatingGroupArrangementCompliant (ministerOrderEstablishesDistrictsAndResidence
    publishedInGazette rotatesInOtherDistrictsUnderDirections : Prop) : Prop :=
  ministerOrderEstablishesDistrictsAndResidence ∧ publishedInGazette ∧
    rotatesInOtherDistrictsUnderDirections

def quebecServiceBranchAllowed (oneJudgeFromDistrictAppealingInQuebec competentAuthorityCalls
    servicesNotNeededInOwnDistrict residesInVilleDeQuebec : Prop) : Prop :=
  oneJudgeFromDistrictAppealingInQuebec ∧ competentAuthorityCalls ∧
    servicesNotNeededInOwnDistrict ∧ residesInVilleDeQuebec

def judicialMatterRelistingAllowed (officer : LeadershipOffice)
    (monthsUnderAdvisement : Nat) : Prop :=
  officer ≠ .other ∧ 6 < monthsUnderAdvisement

def deceasedJudgesJudgmentMayBeSigned (officer : LeadershipOffice)
    (judgmentRenderedBeforeDeath signingOfficerSatisfiedTextConforms : Prop) : Prop :=
  officer ≠ .other ∧ judgmentRenderedBeforeDeath ∧ signingOfficerSatisfiedTextConforms


/-- Section 21. Court of record, 164 ordinary judges including three leaders, at most 111 supernumerary judges. -/
def superiorCourtCompositionCompliant
    (ordinary supernumerary : Nat) (chiefAndBothAssociatesIncluded : Prop) : Prop :=
  ordinary = 164 ∧ supernumerary ≤ 111 ∧ chiefAndBothAssociatesIncluded

/-- Section 22. Chief Justice leads judicial policy and all three officers coordinate or allocate work in their respective divisions, subject to following rules. -/
def divisionJudicialWorkAuthority
    (leadership : LeadershipOffice) (residesInDivision workCoordinationOrAllocation : Prop) : Prop :=
  leadership ≠ .other ∧ residesInDivision ∧ workCoordinationOrAllocation

/-- Section 23. Judges discharge duties in assigned judicial districts. -/
def judgeWorksInAssignedDistrict
    (districtAssigned : Prop) : Prop :=
  districtAssigned

/-- Section 24. Chief residing in Ville de Québec triggers Montréal division assignment and residence rule. Exact district list in Lean. -/
def seniorAssociateMontrealDivisionAssignment
    (chiefResidesInVilleDeQuebec performsDutiesInMontrealDivision residesInMontrealOrVicinity : Prop) : Prop :=
  chiefResidesInVilleDeQuebec → performsDutiesInMontrealDivision ∧ residesInMontrealOrVicinity

/-- Section 25. Chief residing in Ville de Montréal triggers Québec division assignment and residence rule. Exact district list in Lean. -/
def seniorAssociateQuebecDivisionAssignment
    (chiefResidesInVilleDeMontreal performsDutiesInQuebecDivision residesInQuebecOrVicinity : Prop) : Prop :=
  chiefResidesInVilleDeMontreal → performsDutiesInQuebecDivision ∧ residesInQuebecOrVicinity

/-- Section 26. Senior Associate exercises Chief Justice powers under Chief Justice authority. Associate assists the applicable senior officer resident in Montréal. -/
def seniorAssociateExercisesChiefPower
    (underAuthorityOfChiefJustice : Prop) : Prop :=
  underAuthorityOfChiefJustice

/-- Section 27. Associate exercises powers to extent determined by applicable Montréal-based officer, with order and signature effect for both associates. -/
def associateMayExercisePower
    (delegatedByApplicableMontrealOfficer withinExtentDetermined : Prop) : Prop :=
  delegatedByApplicableMontrealOfficer ∧ withinExtentDetermined

/-- Section 28. Associate may temporarily substitute for incapacitated Montréal-based Chief or Senior Associate until resumption or replacement. -/
def associateMaySubstituteTemporarily
    (applicableMontrealOfficerUnable resumesOrReplaced : Prop) : Prop :=
  applicableMontrealOfficerUnable ∧ ¬ resumesOrReplaced

/-- Section 29. Precedence Chief, Senior Associate, Associate. -/
def leadershipPrecedenceCompliant
    (first second third : LeadershipOffice) : Prop :=
  first = .chief ∧ second = .seniorAssociate ∧ third = .associate

/-- Section 30. Senior puisne judge by appointment in applicable Montréal or Québec may substitute temporarily. -/
def puisneJudgeMaySubstitute
    (leadershipOfficerUnable seniorPuisneByAppointment properCityOfResidence resumesOrReplaced : Prop) : Prop :=
  leadershipOfficerUnable ∧ seniorPuisneByAppointment ∧ properCityOfResidence ∧ ¬ resumesOrReplaced

/-- Section 30.1. One deemed additional judicial office until a vacancy following leadership relinquishment notification to both ministers. -/
def deemedAdditionalJudicialOffice
    (oneOfThreeLeadersRelinquishesOffice informedProvincialMinister informedFederalMinister vacancyOccurs : Prop) : Prop :=
  oneOfThreeLeadersRelinquishesOffice ∧ informedProvincialMinister ∧ informedFederalMinister ∧ ¬ vacancyOccurs

/-- Section 31. Executive Council, Assembly and other remunerated public office prohibited while serving. -/
def superiorCourtOfficeIncompatibility
    (servingAsSuperiorCourtJudge executiveCouncil nationalAssembly otherPaidPublicOffice : Prop) : Prop :=
  servingAsSuperiorCourtJudge ∧ (executiveCouncil ∨ nationalAssembly ∨ otherPaidPublicOffice)

/-- Section 31.1. Chief Justice may authorize judicial participation in justice-related event for federal Judges Act s. 41. -/
def judicialEventParticipationAllowed
    (chiefJusticeAuthorized relatedToAdministrationOfJustice actingAsSuperiorCourtJudge : Prop) : Prop :=
  chiefJusticeAuthorized ∧ relatedToAdministrationOfJustice ∧ actingAsSuperiorCourtJudge

/-- Section 32. Exact statutory numbers for all twenty appointment groups, with separate residence departure and rotating group conditions. -/
def appointmentAllocationCompliant
    (group : AppointmentGroup) (judgeCount : Nat) : Prop :=
  judgeCount = group.numberOfJudges

/-- Section 33. Five listed districts’ judges serve another competent court when not needed at home; Québec service branch separately modeled. -/
def firstBranchCrossDistrictServiceRequired
    (assignedToListedDistrict servicesNotNeededThere receivingCourtHasJurisdiction : Prop) : Prop :=
  assignedToListedDistrict ∧ servicesNotNeededThere ∧ receivingCourtHasJurisdiction

/-- Section 34. Chief Justice temporarily assigns judges when district judicial workload exceeds staffing. -/
def temporaryDistrictReassignmentRequired
    (districtNeedsMoreJudgesThanAssigned : Prop) : Prop :=
  districtNeedsMoreJudgesThanAssigned

/-- Section 35. One judge constitutes quorum for matters within jurisdiction, reflecting retained statutory powers. -/
def singleJudgeQuorum
    (judgesSitting : Nat) (matterWithinSuperiorCourtJurisdiction : Prop) : Prop :=
  judgesSitting = 1 ∧ matterWithinSuperiorCourtJurisdiction

/-- Section 36. Another judge may continue a matter and may reverse prior decision only if reversible as if own, with separate delay and deceased judge signature rules. -/
def continuedMatterDecisionReversalAllowed
    (wouldBeReversibleIfOwnDecision : Prop) : Prop :=
  wouldBeReversibleIfOwnDecision

/-- Section 37. Another judge can substitute in matter commenced in vacation on illness or absence, with same authority. -/
def vacationProceedingSubstitutionAllowed
    (beganInVacation judgeIllOrAbsent : Prop) : Prop :=
  beganInVacation ∧ judgeIllOrAbsent

/-- Section 38. Separate-room parallel sittings in same place when needed, with individual authority preserved. -/
def parallelSittingsRequired
    (judges : Nat) (sameDistrict neededForDespatch : Prop) : Prop :=
  2 ≤ judges ∧ sameDistrict ∧ neededForDespatch

/-- Section 39. Continuity of unrepealed Court of Queen’s Bench provisions and supervisory authority. -/
def historicalSupervisoryContinuityApplies
    (provisionUnrepealed inForceWhen12VictoriaChapter38Effective formerlyAppliedToQueensBench : Prop) : Prop :=
  provisionUnrepealed ∧ inForceWhen12VictoriaChapter38Effective ∧ formerlyAppliedToQueensBench

end QuebecLaw.CourtsOfJustice.SuperiorCourtLeadershipAndDistricts
