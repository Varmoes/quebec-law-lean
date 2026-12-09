namespace QuebecLaw.CourtsOfJustice.CourtOrganizationAndAppealSittings

inductive QuebecCourt where
  | appeal
  | superior
  | quebec
  | municipal
  deriving DecidableEq, Repr

/-- Section 1. Identifies the four court classes in civil, criminal and mixed matters. -/
def quebecCourtRecognized
    (court : QuebecCourt) : Prop :=
  court = .appeal ∨ court = .superior ∨ court = .quebec ∨ court = .municipal

/-- Section 1.1. French is the language of Québec courts as provided by section 7 of the French language charter. -/
def frenchCourtLanguageRule
    (courtInQuebec conditionsOfCharterSection7Apply : Prop) : Prop :=
  courtInQuebec ∧ conditionsOfCharterSection7Apply

/-- Section 2. Court of Appeal, Superior Court and Court of Québec have general territorial jurisdiction throughout Québec. -/
def provinceWideGeneralJurisdiction
    (court : QuebecCourt) : Prop :=
  court = .appeal ∨ court = .superior ∨ court = .quebec

/-- Section 3. Public Officers Act, Public Service Act and Labour Code excluded for listed officeholders acting as such. -/
def publicEmploymentStatutesExcluded
    (quebecCourtJudge justiceOfPeace municipalJudge actsInCapacity : Prop) : Prop :=
  (quebecCourtJudge ∨ justiceOfPeace ∨ municipalJudge) ∧ actsInCapacity

/-- Section 4. Minister appoints justice officers by order, with province-wide jurisdiction. -/
def officerProvinceWideJurisdiction
    (coveredJusticeOfficer appointedByMinisterOrder : Prop) : Prop :=
  coveredJusticeOfficer ∧ appointedByMinisterOrder

/-- Section 4.1. Code of Civil Procedure article 67 special clerk has province-wide jurisdiction. -/
def specialClerkProvinceWideJurisdiction
    (specialClerkUnderArticle67 : Prop) : Prop :=
  specialClerkUnderArticle67

/-- Section 5. Justice Minister appoints appeals clerks for Montréal and Québec by order. -/
def appealsClerkAppointmentsSatisfied
    (ministerOrder montrealClerk quebecClerk : Prop) : Prop :=
  ministerOrder ∧ montrealClerk ∧ quebecClerk

/-- Section 5.1. Clerk provides only available court bailiffs at hearing. -/
def bailiffProvisionDuty
    (availableToClerk : Prop) : Prop :=
  availableToClerk

/-- Section 5.2. Employer or agent commits offence by sanctioning or retaliating for witness summons or testimony. -/
def witnessRetaliationOffence
    (employerOrAgent adverseMeasure onGroundOfSummonsOrTestimony : Prop) : Prop :=
  employerOrAgent ∧ adverseMeasure ∧ onGroundOfSummonsOrTestimony

/-- Section 5.5. Concurrent territory is deemed in each district associated under Schedule I. -/
def concurrentTerritoryDeemedWithinDistrict
    (scheduleOneAssociatesDistrictAndTerritory : Prop) : Prop :=
  scheduleOneAssociatesDistrictAndTerritory

/-- Section 6. One Chief Justice, 23 puisne judges and at most 20 supernumeraries. -/
def appealCourtComposition
    (chief puisne supernumerary : Nat) : Prop :=
  chief = 1 ∧ puisne = 23 ∧ supernumerary ≤ 20

/-- Section 7. Eight regular judges in or near Québec City, sixteen in or near Montréal. -/
def regularAppealJudgesResidenceCounts
    (quebecAndVicinity montrealAndVicinity : Nat) : Prop :=
  quebecAndVicinity = 8 ∧ montrealAndVicinity = 16

/-- Section 8. Court of Appeal judges cannot hold listed roles and remunerated public offices. -/
def appealJudgeOfficeRestrictionsSatisfied
    (sitsOnExecutiveCouncil sitsInNationalAssembly otherPaidPublicOffice : Prop) : Prop :=
  ¬ sitsOnExecutiveCouncil ∧ ¬ sitsInNationalAssembly ∧ ¬ otherPaidPublicOffice

/-- Section 8.1. Authorized participation in administration-of-justice event for Judges Act section 41. -/
def appealJudgeEventParticipationPermitted
    (actingAsAppealJudge justiceAdministrationEvent chiefAuthorized : Prop) : Prop :=
  actingAsAppealJudge ∧ justiceAdministrationEvent ∧ chiefAuthorized

/-- Section 9. Court sits in appeal throughout Québec when appeal lies and no other court is designated. -/
def statutoryAppealJurisdiction
    (appealLiesByLaw directedToAnotherCourt : Prop) : Prop :=
  appealLiesByLaw ∧ ¬ directedToAnotherCourt

/-- Section 10. Appellate jurisdiction carries powers needed for its exercise. -/
def necessaryAppellatePowerAvailable
    (section9Jurisdiction powerNecessaryToItsExercise : Prop) : Prop :=
  section9Jurisdiction ∧ powerNecessaryToItsExercise

/-- Section 11. Senior puisne judge temporarily performs Chief Justice duties on inability. -/
def seniorPuisneMayPerformChiefDuties
    (chiefUnable seniorByCommissionDate : Prop) : Prop :=
  chiefUnable ∧ seniorByCommissionDate

/-- Section 11.1. Notice of relinquishment to both ministers temporarily adds one deemed office until vacancy. -/
def additionalJudgeOfficeDeemed
    (chiefInformedBothJusticeMinisters vacancyOccurred : Prop) : Prop :=
  chiefInformedBothJusticeMinisters ∧ ¬ vacancyOccurred

/-- Section 12. Long absence or illness route for appointment of Superior Court judge as Appeal Court assistant. -/
def assistantJudgeLongAbsenceRoute
    (superiorCourtJudge probableAbsenceAtLeastWholeTerm approvedOfficialCertifiedToGovernorGeneral : Prop) : Prop :=
  superiorCourtJudge ∧ probableAbsenceAtLeastWholeTerm ∧ approvedOfficialCertifiedToGovernorGeneral

/-- Section 13. Assistant may finish such appeal case after their appointment ends. -/
def assistantMayFinishEarlierAppealCase
    (heardOrBeganAsAssistantDuringAppointment : Prop) : Prop :=
  heardOrBeganAsAssistantDuringAppointment

/-- Section 14. While appointed as Appeal Court assistant, Superior Court work is restricted to judgment in a previously heard case. -/
def appointedAssistantSuperiorCourtWorkPermitted
    (renderingJudgment heardInSuperiorCourtBeforeAppointment : Prop) : Prop :=
  renderingJudgment ∧ heardInSuperiorCourtBeforeAppointment

/-- Section 15. Appeals clerks and deputies administer oaths within Court jurisdiction. -/
def appealsClerkMayAdministerOath
    (clerkOrDeputy appellateJurisdictionOverMatter : Prop) : Prop :=
  clerkOrDeputy ∧ appellateJurisdictionOverMatter

/-- Section 16. Appeals clerk and deputy barred from practising as advocate in Québec while in office. -/
def clerkAdvocacyProhibited
    (appealsClerkOrDeputy practisingAdvocacyInQuebec : Prop) : Prop :=
  appealsClerkOrDeputy ∧ practisingAdvocacyInQuebec

/-- Section 18. Working-day sittings with Saturday, December 26 and January 2 exclusions. -/
def ordinaryAppealSittingDayPermitted
    (workingDay saturday december26 january2 : Prop) : Prop :=
  workingDay ∧ ¬ saturday ∧ ¬ december26 ∧ ¬ january2

/-- Section 19. Term may close when no business remains. -/
def termMayClose
    (noBusinessBeforeCourt : Prop) : Prop :=
  noBusinessBeforeCourt

/-- Section 20. Out-of-term judgment sitting on working day subject to article 82. -/
def outOfTermJudgmentSittingPermitted
    (workingDay outsideFixedTerms compliesWithArticle82 : Prop) : Prop :=
  workingDay ∧ outsideFixedTerms ∧ compliesWithArticle82

end QuebecLaw.CourtsOfJustice.CourtOrganizationAndAppealSittings
