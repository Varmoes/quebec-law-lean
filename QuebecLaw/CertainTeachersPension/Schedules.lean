namespace QuebecLaw.CertainTeachersPension.Schedules

/-- Schedule I. Independently identify a community in the applicable roster. -/
def communityListed (verifiedScheduleApplies identifiedListedCommunity : Prop) : Prop :=
  verifiedScheduleApplies ∧ identifiedListedCommunity

inductive ArchivedPremiumColumn where
  | men
  | women

/-- Schedule II amounts in thousandths of a dollar per $10 of annual pension,
    starting at age 18. -/
def premiumTable : List (Nat × Nat) :=
  [(3141, 3537), (3314, 3731), (3496, 3937), (3688, 4153), (3891, 4382),
    (4105, 4623), (4331, 4877), (4569, 5145), (4820, 5428), (5086, 5727),
    (5365, 6042), (5660, 6374), (5972, 6724), (6300, 7094), (6647, 7484),
    (7012, 7896), (7398, 8330), (7805, 8788), (8234, 9272), (8687, 9782),
    (9165, 10320), (9669, 10887), (10201, 11486), (10762, 12118), (11353, 12784),
    (11978, 13488), (12637, 14229), (13332, 15012), (14065, 15838), (14839, 16709),
    (15655, 17628), (16516, 18597), (17424, 19620), (18382, 20699), (19393, 21838),
    (20460, 23039), (21585, 24306), (22772, 25643), (24139, 27181), (25587, 28812),
    (27122, 30541), (28750, 32373), (30475, 34316), (32303, 36375), (34241, 38557),
    (36296, 40870), (38474, 43323), (40782, 45922), (39684, 44959), (37976, 43933),
    (36806, 42885), (35683, 41817), (34485, 40782), (33683, 39684), (32428, 37976),
    (31175, 36806), (29920, 35683), (28661, 34485), (27396, 33683), (26141, 32428),
    (24905, 31175), (23696, 29920), (22519, 28661)]

def listedPremium (age : Nat) (column : ArchivedPremiumColumn) : Option Nat :=
  if age < 18 then none else
    (premiumTable[age - 18]?).map fun row =>
      match column with
      | .men => row.1
      | .women => row.2

/-- First repeal clause, S.Q. 1986, c. 44 as in force September 1, 1986. -/
def originalConsolidationRepeals
    (verifiedScheduleApplies targetInSeptember1986Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ targetInSeptember1986Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 115

/-- Second repeal clause, the March 1987 edition of predecessor section 112. -/
def updateRepealsSection112
    (verifiedScheduleApplies targetIsMarch1987Section112 updateCommenced : Prop) : Prop :=
  verifiedScheduleApplies ∧ targetIsMarch1987Section112 ∧ updateCommenced

end QuebecLaw.CertainTeachersPension.Schedules
