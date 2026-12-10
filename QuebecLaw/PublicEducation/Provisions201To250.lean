namespace QuebecLaw.PublicEducation.Provisions201To250

/-- The archived edition and any transitional limits must be verified for the case. -/
structure Context where
  applicableEditionVerified : Prop

/-- Section 110.6. Director general may appoint vice-principals after consulting principal, with a verified English-language commencement gate. -/
def vicePrincipalAppointmentPermitted (c : Context) (englishLanguageCentre commencementVerifiedForEnglishCentres directorGeneralAppoints principalConsulted : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((englishLanguageCentre → commencementVerifiedForEnglishCentres) ∧ directorGeneralAppoints ∧ principalConsulted)

/-- Section 110.7. Vice-principal substitution when principal is absent or unable to act, with a verified English-language commencement gate. -/
def vicePrincipalExercisesPrincipalFunctions (c : Context) (englishLanguageCentre commencementVerifiedForEnglishCentres eligibleVicePrincipal principalAbsentOrUnable : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((englishLanguageCentre → commencementVerifiedForEnglishCentres) ∧ eligibleVicePrincipal ∧ principalAbsentOrUnable)

/-- Section 110.8. Conflict forfeiture subject to gift or succession exception with prompt disposal or renunciation. -/
def principalConflictLeadsToForfeiture (c : Context) (conflictingEnterpriseInterest acquiredBySuccessionOrGift promptlyRenouncedOrDisposed : Prop) : Prop :=
  c.applicableEditionVerified ∧ (conflictingEnterpriseInterest ∧ ¬ (acquiredBySuccessionOrGift ∧ promptlyRenouncedOrDisposed))

/-- Section 110.9. Duty to implement centre conduct rules subject to verified commencement. -/
def centreConductRulesImplementationDutyApplies (c : Context) (isCentrePrincipal conductRuleDutyCommencementVerified : Prop) : Prop :=
  c.applicableEditionVerified ∧ (isCentrePrincipal ∧ conductRuleDutyCommencementVerified)

/-- Section 110.10. Governing board may act if principal fails or refuses to submit proposal within 15 days. -/
def governingBoardMayActWithoutProposal (c : Context) (withinBoardPurview requestedProposal principalFailedOrRefusedToSubmit expiredFifteenDayPeriodAfterRequest : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinBoardPurview ∧ requestedProposal ∧ principalFailedOrRefusedToSubmit ∧ expiredFifteenDayPeriodAfterRequest)

/-- Section 110.11. Individualized education plan for qualifying vocational centre student. -/
def individualEducationPlanRequired (c : Context) (attendsVocationalTrainingCentre disabilitySocialMaladjustmentOrLearningDisability : Prop) : Prop :=
  c.applicableEditionVerified ∧ (attendsVocationalTrainingCentre ∧ disabilitySocialMaladjustmentOrLearningDisability)

/-- Section 110.12. Principal may request teacher's grade review under regulation with written reasons. -/
def teacherGradeReviewRequestComplies (c : Context) (reviewAssignedToEligibleTeacher writtenReasons ministerialConditionsMet : Prop) : Prop :=
  c.applicableEditionVerified ∧ (reviewAssignedToEligibleTeacher ∧ writtenReasons ∧ ministerialConditionsMet)

/-- Section 110.13. Listed school principal provisions apply with adaptations. -/
def crossReferencedCentrePrincipalDutiesApply (c : Context) (centrePrincipal provisionWithinListedReferences appliedWithNecessaryAdaptations : Prop) : Prop :=
  c.applicableEditionVerified ∧ (centrePrincipal ∧ provisionWithinListedReferences ∧ appliedWithNecessaryAdaptations)

/-- Section 111. Two language-group divisions, excluded territories, centre establishment and named order published by August 31. -/
def territorialDivisionOrderRequirementsMet (c : Context) (madeByGovernment twoLanguageGroups excludedStatutoryTerritories centreEstablishedAndNamedInEachTerritory gazettePublicationByAugust31 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (madeByGovernment ∧ twoLanguageGroups ∧ excludedStatutoryTerritories ∧ centreEstablishedAndNamedInEachTerritory ∧ gazettePublicationByAugust31)

/-- Section 111.1. Name determined after consultation; order effective ten days after publication or indicated later date. -/
def centreNamingOrderRequirementsMet (c : Context) (namedByGovernment consultedCentre applicableDateAtLeastTenDaysAfterGazettePublication : Prop) : Prop :=
  c.applicableEditionVerified ∧ (namedByGovernment ∧ consultedCentre ∧ applicableDateAtLeastTenDaysAfterGazettePublication)

/-- Section 112. Each centre belongs to exactly one statutory language category. -/
def centreLanguageCategoryExclusive (c : Context) (frenchLanguageCentre englishLanguageCentre : Prop) : Prop :=
  c.applicableEditionVerified ∧ ((frenchLanguageCentre ∧ ¬ englishLanguageCentre) ∨ (englishLanguageCentre ∧ ¬ frenchLanguageCentre))

/-- Section 113. School service centre is a legal person established in public interest. -/
def centreIsPublicInterestLegalPerson (c : Context) (schoolServiceCentre : Prop) : Prop :=
  c.applicableEditionVerified ∧ (schoolServiceCentre)

/-- Section 114. Government changes name at centre request. -/
def centreNameChangeMayBeOrdered (c : Context) (centreRequested governmentOrder : Prop) : Prop :=
  c.applicableEditionVerified ∧ (centreRequested ∧ governmentOrder)

/-- Section 115. Territorial head office with ministerial and public location notices. -/
def centreHeadOfficeRequirementsMet (c : Context) (withinCentreTerritory chosenByCentre ministerInformed publicNoticeGiven : Prop) : Prop :=
  c.applicableEditionVerified ∧ (withinCentreTerritory ∧ chosenByCentre ∧ ministerInformed ∧ publicNoticeGiven)

/-- Section 116. Territorial change on qualifying request or government initiative after consultation. -/
def territorialChangeOrderAuthorized (c : Context) (governmentOrder qualifyingRequest governmentInitiative consultedInterestedCentres : Prop) : Prop :=
  c.applicableEditionVerified ∧ (governmentOrder ∧ (qualifyingRequest ∨ (governmentInitiative ∧ consultedInterestedCentres)))

/-- Section 117. Ministerial regulation may establish transitional scheme within statutory window. -/
def territorialTransitionRegulationAuthorized (c : Context) (ministerialRegulation affectsCentresWithTerritoryChanges withinStatutoryTransitionWindow : Prop) : Prop :=
  c.applicableEditionVerified ∧ (ministerialRegulation ∧ affectsCentresWithTerritoryChanges ∧ withinStatutoryTransitionWindow)

/-- Section 118. Minister decides pre-change disputes except specified employee transfer matters. -/
def ministerMustDecideTransitionDispute (c : Context) (disputeAmongCentres beforeTerritorialChangeTakesEffect excludedEmployeeTransferDispute : Prop) : Prop :=
  c.applicableEditionVerified ∧ (disputeAmongCentres ∧ beforeTerritorialChangeTakesEffect ∧ ¬ excludedEmployeeTransferDispute)

/-- Section 119. Ownership of qualifying immovable transfers on registration of required notice. -/
def centreAcquiresImmovableOnRegistration (c : Context) (territorialChangeCausesTransfer noticeRegisteredOnLandRegister describesImmovable statesTransferFactsAndOrder : Prop) : Prop :=
  c.applicableEditionVerified ∧ (territorialChangeCausesTransfer ∧ noticeRegisteredOnLandRegister ∧ describesImmovable ∧ statesTransferFactsAndOrder)

/-- Section 120. Successor continues proceeding without continuance of suit. -/
def successorContinuesProceedingWithoutContinuanceOfSuit (c : Context) (judicialOrAdministrativeProceeding formerCentreWasParty formerCentreCeasedOnTerritorialChange successorDesignatedUnder116 : Prop) : Prop :=
  c.applicableEditionVerified ∧ (judicialOrAdministrativeProceeding ∧ formerCentreWasParty ∧ formerCentreCeasedOnTerritorialChange ∧ successorDesignatedUnder116)

/-- Section 143. Fifteen-seat French-language centre board with five in each class. -/
def frenchLanguageCentreBoardSizeComplies (c : Context) (frenchLanguageCentre : Prop) (parents staff communityMembers : Nat) : Prop :=
  c.applicableEditionVerified ∧ (frenchLanguageCentre ∧ parents = 5 ∧ staff = 5 ∧ communityMembers = 5)

end QuebecLaw.PublicEducation.Provisions201To250
