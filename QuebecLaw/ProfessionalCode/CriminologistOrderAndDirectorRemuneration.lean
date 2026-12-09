namespace QuebecLaw.ProfessionalCode.CriminologistOrderAndDirectorRemuneration

/-- C-26, r. 90.1, sections 1, 3 and 4. -/
def orderNames : List String :=
  ["Ordre professionnel des criminologues du Québec", "Ordre des criminologues du Québec"]

def reservedTitle : String := "criminologue"
def reservedAbbreviation : String := "criminol."
def issuedPermit : String := "permis de criminologue"

/-- Section 2. Selected gates for assessed cases and psychotherapy. -/
def qualifyingDisorderAssessment (attestedDisorder authorizedProfessionalAttested
    activityWithinProfessionalScope : Prop) : Prop :=
  attestedDisorder ∧ authorizedProfessionalAttested ∧ activityWithinProfessionalScope

def psychotherapyWithinScope (compliesWithProfessionalCodeChapterVI1 : Prop) : Prop :=
  compliesWithProfessionalCodeChapterVI1

/-- Section 5. Selected seats and selection method for the initial board. -/
def initialBoardConforms (priorElected selectedByThoseElected appointedByOffice : Nat)
    (presidentChosenAmongSixBySecretBallot : Prop) : Prop :=
  priorElected = 5 ∧ selectedByThoseElected = 1 ∧ appointedByOffice = 2 ∧
    presidentChosenAmongSixBySecretBallot

/-- Section 6. Interim diploma access ends when the governing regulation
under the first paragraph of section 184 comes into force. -/
inductive InterimDiploma where
  | montrealBachelorsIntervention
  | montrealBachelorsClinical
  | montrealMastersIntervention
  | lavalBachelors

def interimDiplomaRoute (diploma : InterimDiploma) (qualifyingProgramCompleted
    diplomaRegulationInForce : Prop) : Prop :=
  ¬ diplomaRegulationInForce ∧
    (match diploma with
      | .montrealMastersIntervention => qualifyingProgramCompleted
      | _ => True)

/-- Section 7. The transition test takes the legal two-year window and
recognized degree findings as inputs. -/
def transitionalApplicantEligible (withinTwoYears prescribedApplication
    boardSatisfied recognizedMontrealOrOttawaDegree ottawaDegreeBefore1985 : Prop)
    (supervisedHours supervisedCredits cumulativeRelevantYears : Nat) : Prop :=
  withinTwoYears ∧ prescribedApplication ∧ boardSatisfied ∧
    ((recognizedMontrealOrOttawaDegree ∧ (540 ≤ supervisedHours ∨ 12 ≤ supervisedCredits)) ∨
      (ottawaDegreeBefore1985 ∧ 5 ≤ cumulativeRelevantYears))

/-- Section 8. Selected overall credit thresholds for a diploma from
outside Québec. Verify the distribution and subject requirements separately. -/
def interimEquivalenceCreditThresholds (totalCredits criminologyCredits : Nat)
    (equivalenceRegulationInForce : Prop) : Prop :=
  ¬ equivalenceRegulationInForce ∧ 90 ≤ totalCredits ∧ 60 ≤ criminologyCredits

/-- Section 9. First fiscal year amounts in Canadian cents. -/
inductive FirstYearMemberClass where
  | regular | newGraduate | retired

def firstYearAssessmentCents : FirstYearMemberClass → Nat
  | .regular => 65000
  | .newGraduate => 32500
  | .retired => 20000

def qualifyingRecentGraduate (monthsSinceRecognition : Nat) : Prop :=
  monthsSinceRecognition < 6

def qualifyingRetiredMember (age : Nat) (carriesOnCoveredProfessionalActivities : Prop) : Prop :=
  55 ≤ age ∧ ¬ carriesOnCoveredProfessionalActivities

/-- Section 10. Interim insurance duty and issue of a certificate on enrolment. -/
def interimInsuranceConforms (insuranceRegulationInForce subscribed certificateIssued : Prop) :
    Prop :=
  (¬ insuranceRegulationInForce → subscribed) ∧ (subscribed → certificateIssued)

/-- Section 11. Interim head office location. -/
def interimHeadOfficeConforms (headOfficeRegulationInForce inMontrealMetropolitanCommunity :
    Prop) : Prop :=
  ¬ headOfficeRegulationInForce → inMontrealMetropolitanCommunity

/-- Section 12. The relevant adapted social-work rule ceases to apply
when a same-subject rule of the criminologists' order comes into force. -/
def adoptedRuleApplies (consistentWithCodeAndLettersPatent necessaryAdaptationsMade
    sameSubjectRuleInForce : Prop) : Prop :=
  consistentWithCodeAndLettersPatent ∧ necessaryAdaptationsMade ∧ ¬ sameSubjectRuleInForce

/-- C-26, r. 90.2, section 1. The notice reports implicit replacement.
Confirm the governing historical version and covered meeting independently. -/
def historicalRemunerationApplies (historicalVersionVerified electedDirector
    participatedInCoveredMeeting : Prop) : Prop :=
  historicalVersionVerified ∧ electedDirector ∧ participatedInCoveredMeeting

def inPersonRemunerationCents (minutes : Nat) : Nat :=
  if minutes ≤ 210 then 10000 else 20000

/-- The rate is $30 per hour up to $90. The input is measured in billable minutes. -/
def remoteRemunerationCents (billableMinutes : Nat) : Nat :=
  min 9000 (50 * billableMinutes)

end QuebecLaw.ProfessionalCode.CriminologistOrderAndDirectorRemuneration
