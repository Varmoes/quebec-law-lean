namespace QuebecLaw.LabourCode

/-- Both bounds are dollars for each day or portion of a day of the statutory conduct. -/
structure LabourDailyFineRange where
  minimum : Nat
  maximum : Nat
  deriving DecidableEq, Repr

/-- The legal capacity for the particular fine provision is supplied as a fact. -/
inductive LabourFineCapacity where
  | employee
  | associationOfficerOrEmployeeOrAssociationOrEmployerAdministratorAgentOrAdviser
  | employerOrEmployeeAssociationOrAffiliatedUnionFederationOrConfederation
  | outsideListedCapacities
  deriving DecidableEq

inductive LabourInterference where
  | impedesOrHinders
  | misleadsByConcealmentOrMisrepresentation
  | other
  deriving DecidableEq

def section141EmployerOffence
    (employer prescribedNoticeReceived failedToRecognizeCertifiedRepresentatives
      failedToNegotiateAgreementInGoodFaith chapterV_3Association
      failedToRecognizeChapterV_3Representatives failedGoodFaithDiscussionsUnderChapterV_3 : Bool) :
    Bool :=
  employer &&
    ((prescribedNoticeReceived &&
      (failedToRecognizeCertifiedRepresentatives || failedToNegotiateAgreementInGoodFaith)) ||
     (chapterV_3Association &&
      (failedToRecognizeChapterV_3Representatives || failedGoodFaithDiscussionsUnderChapterV_3)))

def section141DailyFine (offenceEstablished : Bool) : Option LabourDailyFineRange :=
  if offenceEstablished then some ⟨1500, 7500⟩ else none

inductive UnlawfulWorkStoppageConduct where
  | declares
  | instigates
  | participates
  | other
  deriving DecidableEq

def section142ConductCovered (strikeOrLockoutContraryToCode : Bool)
    (conduct : UnlawfulWorkStoppageConduct) : Bool :=
  strikeOrLockoutContraryToCode && decide (conduct ≠ .other)

def section142DailyFine (conductCovered : Bool) (capacity : LabourFineCapacity) :
    Option LabourDailyFineRange :=
  if conductCovered then
    match capacity with
    | .employee => some ⟨500, 2500⟩
    | .associationOfficerOrEmployeeOrAssociationOrEmployerAdministratorAgentOrAdviser =>
        some ⟨5000, 50000⟩
    | .employerOrEmployeeAssociationOrAffiliatedUnionFederationOrConfederation =>
        some ⟨10000, 100000⟩
    | .outsideListedCapacities => none
  else none

def section142_1DailyFine (section109_1Contravened : Bool) : Option LabourDailyFineRange :=
  if section109_1Contravened then some ⟨2500, 25000⟩ else none

def section142_2Offence (investigatorDesignatedUnder109_4 : Bool)
    (interference : LabourInterference) : Bool :=
  investigatorDesignatedUnder109_4 && decide (interference ≠ .other)

private def investigationInterferenceDailyFine
    (offenceEstablished : Bool) (capacity : LabourFineCapacity) : Option LabourDailyFineRange :=
  if offenceEstablished then
    match capacity with
    | .employee => some ⟨500, 2500⟩
    | .associationOfficerOrEmployeeOrAssociationOrEmployerAdministratorAgentOrAdviser =>
        some ⟨1000, 5000⟩
    | .employerOrEmployeeAssociationOrAffiliatedUnionFederationOrConfederation =>
        some ⟨5000, 25000⟩
    | .outsideListedCapacities => none
  else none

def section142_2DailyFine (offenceEstablished : Bool) (capacity : LabourFineCapacity) :
    Option LabourDailyFineRange :=
  investigationInterferenceDailyFine offenceEstablished capacity

def section143DailyFine (infringesSection12 infringesSection13 infringesSection14 : Bool) :
    Option LabourDailyFineRange :=
  if infringesSection12 || infringesSection13 || infringesSection14 then
    some ⟨5000, 50000⟩
  else none

def section143_0_1DailyFine (contravenesSection13_1 : Bool) :
    Option LabourDailyFineRange :=
  if contravenesSection13_1 then some ⟨2500, 25000⟩ else none

def section143_1Offence
    (tribunalOrItsAppointee applyingChapterV_1OrV_1_1 : Bool)
    (interference : LabourInterference) : Bool :=
  tribunalOrItsAppointee && applyingChapterV_1OrV_1_1 && decide (interference ≠ .other)

def section143_1DailyFine (offenceEstablished : Bool) (capacity : LabourFineCapacity) :
    Option LabourDailyFineRange :=
  investigationInterferenceDailyFine offenceEstablished capacity

end QuebecLaw.LabourCode
