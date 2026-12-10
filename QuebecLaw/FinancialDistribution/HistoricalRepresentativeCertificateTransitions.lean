namespace QuebecLaw.FinancialDistribution.HistoricalRepresentativeCertificateTransitions

/-- Calendar dates use YYYYMMDD. Status inputs describe the historical candidate,
examination or licence under the instrument identified in each provision. -/
def mortgageTransitionDate : Nat := 20200501

def deemedMortgageQualificationsEndDate : Nat := 20220430

/-- M.O. 2020-03, section 11. Recognized training must already be completed on
May 1, 2020. The proof is filed with the Authority examination application. -/
def mortgageQualificationsDeemedCompleted (mortgageCandidate recognizedTrainingCompletedByMay1_2020 :
    Prop) : Prop :=
  mortgageCandidate ∧ recognizedTrainingCompletedByMay1_2020

def deemedMortgageQualificationsValidOn (date : Nat) (section11QualificationsDeemedCompleted :
    Prop) : Prop :=
  section11QualificationsDeemedCompleted ∧ mortgageTransitionDate ≤ date ∧
    date ≤ deemedMortgageQualificationsEndDate

def mortgageExaminationApplicationProofCompliant (section11Candidate submittedTrainingConfirmationWithApplication :
    Prop) : Prop :=
  section11Candidate → submittedTrainingConfirmationWithApplication

/-- M.O. 2020-03, section 12. -/
def authorityMortgageExamsRequired (mortgageCandidate failedOrganizationInitialOrSupplementalByMay1_2020 :
    Prop) : Prop :=
  mortgageCandidate ∧ failedOrganizationInitialOrSupplementalByMay1_2020

/-- M.O. 2020-03, section 13 supplies a special last day for supplemental registration. -/
def historicalSupplementalRegistrationTimely (registrationDate : Nat)
    (section11Candidate failedAuthorityInitialExam : Prop) : Prop :=
  section11Candidate ∧ failedAuthorityInitialExam ∧
    registrationDate ≤ deemedMortgageQualificationsEndDate

/-- M.O. 2020-03, section 14. The one-year calendar period is measured from
the date of the passed Organization exam, not from May 1, 2020. -/
def authorityMortgageExamsDeemedPassed (mortgageApplicant passedOrganizationExamByMay1_2020 :
    Prop) : Prop :=
  mortgageApplicant ∧ passedOrganizationExamByMay1_2020

def deemedMortgageExamValid (section14ExamDeemedPassed withinOneYearFromActualPass : Prop) :
    Prop :=
  section14ExamDeemedPassed ∧ withinOneYearFromActualPass

inductive MortgageApplicantExemption where
  | successfullyCompletingProbation | section13Paragraph3Condition

/-- M.O. 2020-03, section 15 grants both enumerated exemptions to a section 14 applicant. -/
def mortgageApplicantExemption (_ : MortgageApplicantExemption) (section14Applicant : Prop) :
    Prop := section14Applicant

/-- M.O. 2020-03, section 16 permits qualifying earlier practice to count when
computing experience under section 44 during the historical window. -/
def priorMortgagePracticeCountable (evaluationDate : Nat)
    (authorizedMortgageRepresentativeAtProbation heldLicenceAndActedUnderBrokerageAct :
      Prop) : Prop :=
  mortgageTransitionDate ≤ evaluationDate ∧ evaluationDate ≤ 20230430 ∧
    authorizedMortgageRepresentativeAtProbation ∧ heldLicenceAndActedUnderBrokerageAct

/-- M.O. 2020-03, section 17 creates an additional sanction check during the window. -/
def extraMortgageSupervisorCheckApplies (evaluationDate : Nat)
    (authorizedMortgageRepresentative : Prop) : Prop :=
  mortgageTransitionDate ≤ evaluationDate ∧ evaluationDate ≤ 20250430 ∧
    authorizedMortgageRepresentative

def extraMortgageSupervisorCheckSatisfied (brokerageActSanctionInFiveYearsBeforeCandidateApplication :
    Prop) : Prop := ¬ brokerageActSanctionInFiveYearsBeforeCandidateApplication

/-- M.O. 2020-03, section 18 supersedes the ordinary section 61 timing in this case. -/
def initialRenewalCompliant (becameMortgageCertificateHolderUnder2018Chapter23Section490
    followsSection63AsAdapted : Prop) (applicationDate : Nat) : Prop :=
  becameMortgageCertificateHolderUnder2018Chapter23Section490 →
    followsSection63AsAdapted ∧ applicationDate ≤ 20200701

/-- M.O. 2015-14, section 30 retains validity for two calendar years from the
actual pass date where the Authority granted an equivalence. -/
def pre2016EquivalentExamValid (passDate : Nat)
    (coveredInsuranceSectorOrClass authorityGrantedEquivalenceWithinConcordance
    withinTwoYearsFromPass : Prop) : Prop :=
  passDate < 20160101 ∧ coveredInsuranceSectorOrClass ∧
    authorityGrantedEquivalenceWithinConcordance ∧ withinTwoYearsFromPass

/-- M.O. 2015-14, section 31 requires section 14 training after the transition cutoff. -/
def newMinimumQualificationsRequired (evaluationDate : Nat)
    (coveredInsuranceSectorOrClass prescribedExamPassedByDecember31_2015 : Prop) : Prop :=
  20160101 ≤ evaluationDate ∧ coveredInsuranceSectorOrClass ∧
    ¬ prescribedExamPassedByDecember31_2015

end QuebecLaw.FinancialDistribution.HistoricalRepresentativeCertificateTransitions
