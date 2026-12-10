namespace QuebecLaw.CitiesAndTowns.Provisions456To490

/-- C-19, s. 318: Resolution-selected venue within municipality or original venue under the charter or ministerial default. -/
def CityCouncilSittingVenuePermitted (councilFixedAlternateVenue alternateVenueWithinMunicipality atAlternateVenue charterDesignatesPlace atCharterVenue atMinisterVenue : Prop) : Prop :=
  (councilFixedAlternateVenue ∧ alternateVenueWithinMunicipality ∧ atAlternateVenue) ∨ (¬ councilFixedAlternateVenue ∧ ((charterDesignatesPlace ∧ atCharterVenue) ∨ (¬ charterDesignatesPlace ∧ atMinisterVenue)))

/-- C-19, s. 318.1: Shared location requirement for displaying the Québec flag. -/
def CityCouncilBuildingQuebecFlagDisplayed (onOrInFrontOfCouncilBuilding : Prop) : Prop :=
  onOrInFrontOfCouncilBuilding

/-- C-19, s. 319: Ordinary 72-hour useful-document availability requirement and exception. -/
def CityRegularSittingUsefulDocumentsAvailableInTime (exceptionalSituation documentsAvailableToMembers : Prop) (hoursBeforeSitting : Nat) : Prop :=
  exceptionalSituation ∨ (documentsAvailableToMembers ∧ 72 ≤ hoursBeforeSitting)

/-- C-19, s. 320: Public notice of schedule and of any changed regular sitting date or time. -/
def CityRegularSittingNoticeDutiesSatisfied (clerkPublishesSchedule regularSittingDateOrTimeChanged clerkPublishesChange : Prop) : Prop :=
  clerkPublishesSchedule ∧ (regularSittingDateOrTimeChanged → clerkPublishesChange)

/-- C-19, s. 321: Ordinary majority quorum with mayor counted as a member. -/
def CityOrdinaryCouncilQuorum (ordinaryRuleApplies : Prop) (membersIncludingMayor membersPresentIncludingMayorWhenPresent : Nat) : Prop :=
  ordinaryRuleApplies ∧ membersIncludingMayor < 2 * membersPresentIncludingMayorWhenPresent

/-- C-19, s. 322: By-law substituting written procedure where council has more than 20 councillors. -/
def CityCouncilWrittenQuestionSubstitutionAvailable (councilEnactsSubstitutionBylaw : Prop) (councillors : Nat) : Prop :=
  councilEnactsSubstitutionBylaw ∧ 20 < councillors

/-- C-19, s. 322.1: Conditions for a recording prohibition, including free publication starting the following working day for at least five years. -/
def CityCouncilRecordingProhibitionAvailable (allSittingsAvailableOnAuthorizedSite freeOfCharge startsNextWorkingDay : Prop) (yearsAvailable : Nat) : Prop :=
  allSittingsAvailableOnAuthorizedSite ∧ freeOfCharge ∧ startsNextWorkingDay ∧ 5 ≤ yearsAvailable

/-- C-19, s. 323: Special-sitting notice, decision documents and alternative direct or registered-mail timing. -/
def CitySpecialSittingNoticeServedTimely (noticeSummarizesBusiness usefulDocumentsAvailableAtNotification compliantNotificationToEveryMember registeredMailToEveryMember : Prop) (hoursBeforeSitting clearDaysBeforeSitting : Nat) : Prop :=
  noticeSummarizesBusiness ∧ usefulDocumentsAvailableAtNotification ∧ ((compliantNotificationToEveryMember ∧ 24 ≤ hoursBeforeSitting) ∨ (registeredMailToEveryMember ∧ 2 ≤ clearDaysBeforeSitting))

end QuebecLaw.CitiesAndTowns.Provisions456To490
