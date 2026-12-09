namespace QuebecLaw.PenalProcedure.Schedules

/-- Article 336 schedule. The amount allocated to each bracket is paired with its
    dollar equivalent per hour. Whole-dollar input leaves cent and rounding rules open. -/
def compensatoryWorkBrackets (dollarsDue : Nat) : List (Nat × Nat) :=
  [(min dollarsDue 500, 10), (min (dollarsDue - 500) 4500, 20),
    (min (dollarsDue - 5000) 5000, 40), (min (dollarsDue - 10000) 5000, 60),
    (min (dollarsDue - 15000) 5000, 80), (min (dollarsDue - 20000) 5000, 100),
    (min (dollarsDue - 25000) 5000, 120), (min (dollarsDue - 30000) 5000, 140),
    (min (dollarsDue - 35000) 5000, 160), (min (dollarsDue - 40000) 5000, 180),
    (min (dollarsDue - 45000) 5000, 200), (dollarsDue - 50000, 320)]

/-- Each ratio is exact in units of 1/201600 hour, a common multiple of all rates. -/
def compensatoryTimeUnits (dollarsDue : Nat) : Nat :=
  (compensatoryWorkBrackets dollarsDue).foldl
    (fun units (portion, hourlyRate) => units + portion * (201600 / hourlyRate)) 0

inductive SourcePart
  | wholeArticle (number : Nat)
  | paragraph (article ordinal : Nat)
  | item (article ordinal : Nat) (paragraph : Option Nat)
  | sentence (article paragraph ordinal : Nat)
  | partialArticle (number : Nat)
  | partialItem (article ordinal : Nat)
  deriving DecidableEq, Repr

def repeal1994 : List SourcePart :=
  ((List.range 9).map fun offset => .wholeArticle (8 + offset)) ++
  [.paragraph 55 3, .paragraph 66 3, .partialItem 71 2, .wholeArticle 87,
    .paragraph 90 2, .wholeArticle 91] ++
  ((List.range 14).map fun offset => .wholeArticle (129 + offset)) ++
  [.wholeArticle 144, .wholeArticle 145, .wholeArticle 146, .paragraph 147 1,
    .paragraph 147 3, .wholeArticle 148, .wholeArticle 149] ++
  ((List.range 13).map fun offset => .wholeArticle (156 + offset)) ++
  [.paragraph 169 3, .item 174 5 none, .wholeArticle 180, .item 184 4 (some 1),
    .partialArticle 185, .paragraph 187 1, .wholeArticle 188, .paragraph 222 1,
    .paragraph 222 3, .wholeArticle 230, .wholeArticle 261, .paragraph 262 1,
    .wholeArticle 263, .wholeArticle 264, .partialItem 266 6, .partialArticle 268,
    .partialArticle 291, .wholeArticle 363, .wholeArticle 366]

def repeal1997 : List SourcePart :=
  [.paragraph 187 2, .sentence 244 2 2, .paragraph 250 2, .paragraph 257 2,
    .paragraph 262 2, .paragraph 270 2, .partialArticle 294, .paragraph 316 2]

def originalChapterRepealed (inForceMarch1991 consolidationCommenced : Bool)
    (article : Nat) : Bool :=
  inForceMarch1991 && consolidationCommenced && article != 386

end QuebecLaw.PenalProcedure.Schedules
