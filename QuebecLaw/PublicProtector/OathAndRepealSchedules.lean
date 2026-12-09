namespace QuebecLaw.PublicProtector.OathAndRepealSchedules

/-- The oath ties honesty, impartiality and justice to the performance of duties. -/
def performanceMatchesOath (honest impartial just : Bool) : Bool :=
  honest && impartial && just

def benefitConsistentWithOath (benefitForPerformanceOfDuties authorizedByLaw : Bool) : Bool :=
  !benefitForPerformanceOfDuties || authorizedByLaw

def disclosureConsistentWithOath (obtainedInDischargeOfDuties dulyAuthorized : Bool) : Bool :=
  !obtainedInDischargeOfDuties || dulyAuthorized

/-- The target version is chapter 11 of the statutes of 1968 as in force on
December 31, 1977. The trigger is commencement of the revised chapter. -/
def initialRepealApplies (sectionOfTargetVersion revisedChapterCommenced : Bool)
    (sectionNumber : Nat) : Bool :=
  sectionOfTargetVersion && revisedChapterCommenced && sectionNumber ≠ 37 && sectionNumber ≠ 42

end QuebecLaw.PublicProtector.OathAndRepealSchedules
