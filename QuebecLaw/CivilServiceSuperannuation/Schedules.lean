namespace QuebecLaw.CivilServiceSuperannuation.Schedules

/-- Schedule I, selected employee categories. -/
def selectedScheduleIEmployment
    (verifiedScheduleApplies regieEmployeeUnderSection150 saqEmployee seigneurialAgencyEmployee :
      Prop) : Prop :=
  verifiedScheduleApplies ∧ (regieEmployeeUnderSection150 ∨ saqEmployee ∨ seigneurialAgencyEmployee)

/-- Schedule II, selected employee categories. -/
def selectedScheduleIIEmployment
    (verifiedScheduleApplies nationalPoliceSchoolEmployee researchFundEmployee
      investQuebecEmployee coveredAgriculturalFinanceEmployee : Prop) : Prop :=
  verifiedScheduleApplies ∧ (nationalPoliceSchoolEmployee ∨ researchFundEmployee ∨
    investQuebecEmployee ∨ coveredAgriculturalFinanceEmployee)

/-- Schedule III, the selected land valuation board category and its dual exception. -/
def scheduleIIILandValuationMember
    (verifiedScheduleApplies boardMember fallsUnder1973Act andFallsUnderCourtsOfJusticeAct :
      Prop) : Prop :=
  verifiedScheduleApplies ∧ boardMember ∧ ¬ (fallsUnder1973Act ∧ andFallsUnderCourtsOfJusticeAct)

/-- Schedule V age bands, starting with age 31 or younger and ending at age 66 or older. -/
def instalmentAgeBands : List Nat :=
  [35, 34, 33, 33, 32, 31, 30, 30, 29, 28, 27, 27,
    26, 25, 25, 24, 23, 22, 22, 21, 20, 19, 19, 18,
    17, 17, 16, 15, 15, 14, 13, 13, 12, 12, 11, 10]

def instalmentAgeCap (age : Nat) : Option Nat :=
  instalmentAgeBands[min (age - 31) 35]?

/-- Schedule V. Both the age cap and five times the arrears service years apply. -/
def instalmentPeriodAllowed
    (verifiedScheduleApplies : Prop) (age serviceYears paymentYears : Nat) : Prop :=
  verifiedScheduleApplies ∧
    ∃ cap, instalmentAgeCap age = some cap ∧ paymentYears ≤ cap ∧
      paymentYears ≤ 5 * serviceYears

/-- Schedule VI entries in cents per $1,000 transferred, starting at age 18.
    Blank cells in the women’s column are represented by none. -/
def additionalPensionTable : List (Nat × Option Nat) :=
  [(55281, some 45692), (53404, some 44007), (51579, some 42358), (49807, some 40755),
    (48090, some 39205), (46427, some 37710), (44821, some 36272), (43271, some 34891),
    (41779, some 33565), (40344, some 32295), (38969, some 31080), (37666, some 29920),
    (36426, some 28813), (35241, some 27757), (34103, some 26742), (33007, some 25764),
    (31944, some 24822), (30917, some 23914), (29935, some 23039), (29003, some 22193),
    (28128, some 21377), (27317, some 20586), (26559, some 19818), (25836, some 19078),
    (25128, some 18370), (24418, some 17699), (23687, some 17065), (22947, some 16462),
    (22221, some 15879), (21533, some 15299), (20906, some 14711), (20358, some 14111),
    (19864, some 13503), (19378, some 12887), (18856, some 12266), (18254, some 11637),
    (17538, some 11001), (16758, some 10364), (15927, some 9735), (15062, some 9137),
    (14177, some 8599), (13286, some 8034), (12404, none), (11547, none),
    (10727, none), (9961, none), (9246, none)]

inductive ArchivedPensionColumn where
  | men
  | women

def additionalPensionCents (age : Nat) (column : ArchivedPensionColumn) : Option Nat :=
  if age < 18 then none else
    (additionalPensionTable[age - 18]?).bind fun entry =>
      match column with
      | .men => some entry.1
      | .women => entry.2

inductive PredecessorUnit where
  | section4a | section4cFirstParagraph | section15 | section38 | section39 | section43
  | section45Paragraph15 | section46aFirstParagraph | section47a | section48 | section73
  | section86aFirstFive | section86bFirstFive | otherUnit
  deriving DecidableEq

/-- R-12 repeal schedule. Classify the precise predecessor unit before applying the trigger. -/
def consolidationRepeals
    (verifiedScheduleApplies belongsToDecember1977Edition revisedChapterCommenced : Prop)
    (unit : PredecessorUnit) : Prop :=
  verifiedScheduleApplies ∧ belongsToDecember1977Edition ∧ revisedChapterCommenced ∧
    unit = .otherUnit

end QuebecLaw.CivilServiceSuperannuation.Schedules
