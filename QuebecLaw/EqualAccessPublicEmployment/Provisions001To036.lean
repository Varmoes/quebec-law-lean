namespace QuebecLaw.EqualAccessPublicEmployment.Provisions001To036

/-- Verify the applicable edition and the provision’s application to the facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. Target categories and specific exclusion in the residual mother-tongue category. -/
def equalAccessTargetGroup (c : Context) (woman disabilityWithinE20_1 indigenousPerson visibleMinorityInStatutorySense neitherFrenchNorEnglishMotherTongue : Prop) : Prop :=
  c.sectionApplies "1" ∧
    (woman ∨ disabilityWithinE20_1 ∨ indigenousPerson ∨ visibleMinorityInStatutorySense ∨ (neitherFrenchNorEnglishMotherTongue ∧ ¬ indigenousPerson ∧ ¬ visibleMinorityInStatutorySense))

/-- Section 2. At least 100 employees throughout a six-month period in each of two consecutive years. -/
def coveredPublicBody (c : Context) (listedOrDeemedPublicBody consecutiveYears : Prop) (minimumEmploymentFirstYear minimumEmploymentSecondYear : Nat) (continuousSixMonthPeriods : Prop) : Prop :=
  c.sectionApplies "2" ∧
    (listedOrDeemedPublicBody ∧ consecutiveYears ∧ continuousSixMonthPeriods ∧ 100 ≤ minimumEmploymentFirstYear ∧ 100 ≤ minimumEmploymentSecondYear)

/-- Section 3. Workforce analysis by occupation and target group matched to 1993 NOC base groups. -/
def workforceAnalysisDuty (c : Context) (subjectToAct analyzesByOccupationAndTargetGroup occupationMatchedTo1993NOC : Prop) : Prop :=
  c.sectionApplies "3" ∧
    (subjectToAct → analyzesByOccupationAndTargetGroup ∧ occupationMatchedTo1993NOC)

/-- Section 4. Potential establishment-level analysis or temporary and part-time exclusion. -/
def analysisScopeAdjustments (c : Context) (relevantRecruitmentDisparities circumstancesWarrantExcludingTemporaryOrPartTime : Prop) : Prop :=
  c.sectionApplies "4" ∧
    (relevantRecruitmentDisparities ∨ circumstancesWarrantExcludingTemporaryOrPartTime)

/-- Section 5. Consultation and workforce report content and delivery. -/
def transmitWorkforceAnalysis (c : Context) (personnelOrRepresentativesConsulted sentToCommission includesGroupCountsAndProportions includesOccupationSkillsExperienceAndRecruitmentArea : Prop) : Prop :=
  c.sectionApplies "5" ∧
    (personnelOrRepresentativesConsulted ∧ sentToCommission ∧ includesGroupCountsAndProportions ∧ includesOccupationSkillsExperienceAndRecruitmentArea)

/-- Section 6. Commission may apply for Tribunal order after missed report deadline. -/
def tribunalOrderForMissingAnalysis (c : Context) (commissionImposedDeadline reportNotSentByDeadline : Prop) : Prop :=
  c.sectionApplies "6" ∧
    (commissionImposedDeadline ∧ reportNotSentByDeadline)

/-- Section 7. Exact comparison of workforce and available representation for a type of occupation. -/
def compareOccupationalRepresentation (c : Context) (workforceGroup workforceOccupation availableGroup availableTotal : Nat) : Prop :=
  c.sectionApplies "7" ∧
    (0 < workforceOccupation ∧ 0 < availableTotal ∧ workforceGroup ≤ workforceOccupation ∧ availableGroup ≤ availableTotal ∧ workforceGroup * availableTotal < availableGroup * workforceOccupation)

/-- Section 8. Commission notifies body of comparison by type or group. -/
def notifyRepresentationComparison (c : Context) (comparisonCompleted sentResultsByOccupationOrGroup : Prop) : Prop :=
  c.sectionApplies "8" ∧
    (comparisonCompleted → sentResultsByOccupationOrGroup)

/-- Section 9. Program where Commission finds mismatch, otherwise maintain representation. -/
def programOrMaintenanceDuty (c : Context) (commissionFindsGeneralMismatch programEstablished representationMaintained : Prop) : Prop :=
  c.sectionApplies "9" ∧
    ((commissionFindsGeneralMismatch → programEstablished) ∧ (¬ commissionFindsGeneralMismatch → representationMaintained))

/-- Section 10. Program to Commission within twelve months of notice after consultation. -/
def programTransmissionDeadline (c : Context) (publicBodyRequired consultationCompleted sentProgramToCommission : Prop) (monthsAfterNotice : Nat) : Prop :=
  c.sectionApplies "10" ∧
    (publicBodyRequired → consultationCompleted ∧ sentProgramToCommission ∧ monthsAfterNotice ≤ 12)

/-- Section 11. Separate establishment programs and temporary or part-time exclusions subject to justification. -/
def programScopeAdjustments (c : Context) (separateEstablishmentProgram relevantRecruitmentDisparities excludesTemporaryOrPartTime warrantedByCircumstances : Prop) : Prop :=
  c.sectionApplies "11" ∧
    ((separateEstablishmentProgram → relevantRecruitmentDisparities) ∧ (excludesTemporaryOrPartTime → warrantedByCircumstances))

/-- Section 12. Commission assists program development upon request. -/
def commissionDevelopmentAssistance (c : Context) (requested assistanceProvided : Prop) : Prop :=
  c.sectionApplies "12" ∧
    (requested → assistanceProvided)

/-- Section 13. Seven required program elements covering systems, goals, measures, timing, consultation and accountability. -/
def requiredProgramContents (c : Context) (employmentSystemsReviewed numericalGoals temporaryCorrectiveMeasures equalOpportunityAndNecessarySupport timetable consultationAndInformation implementationLeadNamed : Prop) : Prop :=
  c.sectionApplies "13" ∧
    (employmentSystemsReviewed ∧ numericalGoals ∧ temporaryCorrectiveMeasures ∧ equalOpportunityAndNecessarySupport ∧ timetable ∧ consultationAndInformation ∧ implementationLeadNamed)

/-- Section 14. Five limitations on what an equal-access program can require. -/
def programLimits (c : Context) (requiresUnqualifiedHiringOrPromotion requiresNonMeritWhereMeritApplies requiresUndulyPrejudicialAction requiresNewPosts requiresExcludingSeniority : Prop) : Prop :=
  c.sectionApplies "14" ∧
    (¬ (requiresUnqualifiedHiringOrPromotion ∨ requiresNonMeritWhereMeritApplies ∨ requiresUndulyPrejudicialAction ∨ requiresNewPosts ∨ requiresExcludingSeniority))

/-- Section 15. Commission considers seven categories in program assessment. -/
def commissionAssessmentFactors (c : Context) (workforceSize consideredAvailability underrepresentation workforceForecast reasonableGoals measures timetable : Prop) : Prop :=
  c.sectionApplies "15" ∧
    (workforceSize ∧ consideredAvailability ∧ underrepresentation ∧ workforceForecast ∧ reasonableGoals ∧ measures ∧ timetable)

/-- Section 16. Commission may request modification on three grounds with reasoned notice and deadline. -/
def commissionModificationRequest (c : Context) (proposedMeasuresInadequate goalsTooLow timetableUnreasonable reasonedNoticeWithDeadline : Prop) : Prop :=
  c.sectionApplies "16" ∧
    ((proposedMeasuresInadequate ∨ goalsTooLow ∨ timetableUnreasonable) ∧ reasonedNoticeWithDeadline)

/-- Section 17. Commission recommendation grounds based on nondevelopment, nonimplementation or nonmodification. -/
def commissionRecommendationGround (c : Context) (failedToDevelopOrImplement failedToModifyAccordingToNotice : Prop) : Prop :=
  c.sectionApplies "17" ∧
    (failedToDevelopOrImplement ∨ failedToModifyAccordingToNotice)

/-- Section 18. Commission may seek Tribunal program order after failure to follow recommendation. -/
def tribunalProgramOrderApplication (c : Context) (publicBodyFailedCommissionRecommendation : Prop) : Prop :=
  c.sectionApplies "18" ∧
    (publicBodyFailedCommissionRecommendation)

/-- Section 19. Modification, postponement or cancellation after new facts, with written agreement or Tribunal determination. -/
def programAdjustment (c : Context) (newFactsWarrant writtenAgreement disagreement tribunalDetermination : Prop) : Prop :=
  c.sectionApplies "19" ∧
    (newFactsWarrant ∧ (writtenAgreement ∨ (disagreement ∧ tribunalDetermination)))

/-- Section 20. Reasonable efforts on program timeline and three-year implementation reports. -/
def implementationAndReporting (c : Context) (programRequired reasonableTimelyEfforts reportsImplementationMeasuresAndGoalsEveryThreeYears : Prop) : Prop :=
  c.sectionApplies "20" ∧
    (programRequired → reasonableTimelyEfforts ∧ reportsImplementationMeasuresAndGoalsEveryThreeYears)

/-- Section 21. Maintenance after program goals achieved. -/
def maintainEqualAccessAfterGoals (c : Context) (goalsAchieved equalAccessMaintained : Prop) : Prop :=
  c.sectionApplies "21" ∧
    (goalsAchieved → equalAccessMaintained)

/-- Section 22. Government regulation after consulting Commission on authorized matters. -/
def equalAccessRegulationAuthority (c : Context) (governmentRegulation commissionConsulted coveredProgramOrReportSubject : Prop) : Prop :=
  c.sectionApplies "22" ∧
    (governmentRegulation ∧ commissionConsulted ∧ coveredProgramOrReportSubject)

/-- Section 23. Commission publishes covered-body list and equal-access report every three years. -/
def commissionTriennialPublicReport (c : Context) (publishesCoveredBodiesListEveryThreeYears reportsEqualAccessState : Prop) : Prop :=
  c.sectionApplies "23" ∧
    (publishesCoveredBodiesListEveryThreeYears ∧ reportsEqualAccessState)

/-- Section 24. Designated member may recommend or apply, certified staff authorization excludes Tribunal application. -/
def commissionDelegatedFunctions (c : Context) (designatedCommissionMember certifiedStaff applyingToTribunal makingRecommendation : Prop) : Prop :=
  c.sectionApplies "24" ∧
    ((designatedCommissionMember ∧ (applyingToTribunal ∨ makingRecommendation)) ∨ (certifiedStaff ∧ ¬ applyingToTribunal))

/-- Section 25. Qualifying training costs deemed eligible under D-8.3, s. 5. -/
def qualifyingTrainingExpenditure (c : Context) (employeeOfPublicBody trainingForProgramDevelopment : Prop) : Prop :=
  c.sectionApplies "25" ∧
    (employeeOfPublicBody ∧ trainingForProgramDevelopment)

/-- Section 26. Program continuity following legal restructuring. -/
def programSurvivesLegalRestructuring (c : Context) (structureModified programAlreadyApplies replacementOrNoProgramFinding : Prop) : Prop :=
  c.sectionApplies "26" ∧
    (structureModified ∧ programAlreadyApplies ∧ ¬ replacementOrNoProgramFinding)

/-- Section 26. For a restructuring that affects multiple bodies, select a
predecessor program whose workforce count is at least the other counts. -/
def largestPredecessorProgram (c : Context)
    (multipleBodiesAffected selectedBodyHasProgram : Prop)
    (selectedWorkforce : Nat) (otherWorkforces : List Nat) : Prop :=
  c.sectionApplies "26" ∧ multipleBodiesAffected ∧ selectedBodyHasProgram ∧
    otherWorkforces ≠ [] ∧ ∀ count ∈ otherWorkforces, count ≤ selectedWorkforce

/-- Section 33. Initial coverage where thresholds met in two years preceding April 1, 2001. -/
def initialCoverageOnAprilFirst2001 (c : Context) (listedBody continuousSixMonthPeriodsInBothPrecedingYears : Prop) (firstYearMinimum secondYearMinimum : Nat) : Prop :=
  c.sectionApplies "33" ∧
    (listedBody ∧ continuousSixMonthPeriodsInBothPrecedingYears ∧ 100 ≤ firstYearMinimum ∧ 100 ≤ secondYearMinimum)

/-- Section 33.1. Disability workforce analysis due within one year or later specified date. -/
def disabledTargetGroupTransition (c : Context) (coveredOnDecember172005 workforceDisabilityAnalysisSent sentWithinOneYear commissionSetLaterDeadline deadlineMet : Prop) : Prop :=
  c.sectionApplies "33.1" ∧
    (coveredOnDecember172005 → workforceDisabilityAnalysisSent ∧ (sentWithinOneYear ∨ (commissionSetLaterDeadline ∧ deadlineMet)))

/-- Section 34. Same minister administers Act and Charter Part III. -/
def ministerResponsible (c : Context) (responsibleForPartThreeOfCharter : Prop) : Prop :=
  c.sectionApplies "34" ∧
    (responsibleForPartThreeOfCharter)

end QuebecLaw.EqualAccessPublicEmployment.Provisions001To036
