
capture log close
log using oce-sso-bloom-20241105-data06b-activities-labels, replace text

//  program:    oce-sso-bloom-20241105-data06b-activities-labels.do
//  task:       Update variable and value labels & notes for Activities
//  project:    OCE Bloomington
//  author:     akp
//  date:       started: 2025-07-28 | last revised: 2025-08-10

//  #0 Program Setup
version 18.0
clear all
set linesize 80
macro drop _all
set logtype text

use oce-sso-bloom-20241105-data06a.dta, clear

*check data signature, should match:
*687:1495(35587):1251651355:3222904292 
datasignature

describe, short

local tag "oce-sso-bloom-20241105-data06b-activities-labels.do akp 2025-07-28"


codebook actyp01-actrstxt, compact





// #1 Activity Types
codebook actyp01 - actyp20, compact
tab actyp01, missing
destring actyp01 - actyp20, replace

label define acttype ///
  1  "1BusDisc"   /// Business Discussion
  2  "2TopDisc"   /// Topical Discussion
  3  "3WorkSes"   /// Work Session
  4  "4Present"   /// Presentation/Lecture/Speech
  5  "5QA"        /// Audience Q&A
  6  "6HandsOn"   /// Hands-on/Active Learning
  7  "7Rehears"   /// Rehearsal/Practice
  8  "8ArtPerf"   /// Arts performance/display
  9  "9Game"      /// Game/Contest
  10 "10Netwrk"   /// Networking
  11 "11Social"   /// Socializing
  12 "12Entrtn"   /// Entertainment
  13 "13Outsdr"   /// Meet with outsiders
  14 "14Chant"    /// Collective shouting/chanting
  15 "15Move"     /// Collective movement (march, run, dance)
  16 "16RelRec"   /// Collective religious music/recitation
  17 "17SecRec"   /// Collective secular music/recitation
  18 "18Silent"   /// Collective silence/prayer/meditation
  19 "19Celeb"    /// Celebration
  20 "20Other"    /// Other
  21 "21ShMeal"     /// Shared Meal
  
foreach var of varlist actyp01 - actyp20 {
    label values `var' acttype
    replace `var' = .n if `var' == .
}

tab actyp01, missing

* Variable Labels
label variable actyp01 "Activity type #1, 1–21"
label variable actyp02 "Activity type #2, 1–21"
label variable actyp03 "Activity type #3, 1–21"
label variable actyp04 "Activity type #4, 1–21"
label variable actyp05 "Activity type #5, 1–21"
label variable actyp06 "Activity type #6, 1–21"
label variable actyp07 "Activity type #7, 1–21"
label variable actyp08 "Activity type #8, 1–21"
label variable actyp09 "Activity type #9, 1–21"
label variable actyp10 "Activity type #10, 1–21"
label variable actyp11 "Activity type #11, 1–21"
label variable actyp12 "Activity type #12, 1–21"
label variable actyp13 "Activity type #13, 1–21"
label variable actyp14 "Activity type #14, 1–21"
label variable actyp15 "Activity type #15, 1–21"
label variable actyp16 "Activity type #16, 1–21"
label variable actyp17 "Activity type #17, 1–21"
label variable actyp18 "Activity type #18, 1–21"
label variable actyp19 "Activity type #19, 1–21"
label variable actyp20 "Activity type #20, 1–21"


* Notes
notes actyp01: Activity type #1. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 

notes actyp02: Activity type #2. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
   
notes actyp03: Activity type #3. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 

notes actyp04: Activity type #4. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp05: Activity type #5. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 

notes actyp06: Activity type #6. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag'   
 
notes actyp07: Activity type #7. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp08: Activity type #8. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag'  
  
notes actyp09: Activity type #9. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp10: Activity type #10. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag'  
  
notes actyp11: Activity type #11. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp12: Activity type #12. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp13: Activity type #13. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag'  
  
notes actyp14: Activity type #14. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp15: Activity type #15. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp16: Activity type #16. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp17: Activity type #17. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp18: Activity type #18. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp19: Activity type #19. \ ///
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 
  
notes actyp20: Activity type #20. \ /// 
   Coded 1–21 based on activity type observed: ///
   1 = Business Discussion, 2 = Topical Discussion, ///
   3 = Work Session, 4 = Presentation/Lecture, ///
   5 = Audience Q&A, 6 = Hands-on/Active Learning, ///
   7 = Rehearsal/Practice, 8 = Arts performance/display, ///
   9 = Game/Contest, 10 = Networking, ///
   11 = Socializing, 12 = Entertainment, ///
   13 = Meet with outsiders, 14 = Collective Chanting/shouting, ///
   15 = Collective Movement (march/run/dance), ///
   16 = Collective religious music/recitation, 17 = Collective secular ///
   recitation, 18 = Collective silence/prayer/meditation, 19 = Celebration, ///
   20 = Other, 21 = Shared Meal. \ ///
   Missing values coded .n because no activity was observed. \ `tag' 

  
codebook actyp01 - actyp20, compact
tab actyp01, missing




// #2 Requested Interactive
codebook acreq01 - acreq20, compact
destring acreq01 - acreq20, replace
tab acreq01, missing

label define recinter 1 "1No" 2 "2Yes"

foreach x of numlist 1/20 {
    local a = string(`x', "%02.0f")
    label values acreq`a' recinter
    replace acreq`a' = .r if actyp`a' <= 21 & missing(acreq`a')
    replace acreq`a' = .n if missing(actyp`a')
}

* Variable Labels
label variable acreq01 "Requested interact #1, 1–2"
label variable acreq02 "Requested interact #2, 1–2"
label variable acreq03 "Requested interact #3, 1–2"
label variable acreq04 "Requested interact #4, 1–2"
label variable acreq05 "Requested interact #5, 1–2"
label variable acreq06 "Requested interact #6, 1–2"
label variable acreq07 "Requested interact #7, 1–2"
label variable acreq08 "Requested interact #8, 1–2"
label variable acreq09 "Requested interact #9, 1–2"
label variable acreq10 "Requested interact #10, 1–2"
label variable acreq11 "Requested interact #11, 1–2"
label variable acreq12 "Requested interact #12, 1–2"
label variable acreq13 "Requested interact #13, 1–2"
label variable acreq14 "Requested interact #14, 1–2"
label variable acreq15 "Requested interact #15, 1–2"
label variable acreq16 "Requested interact #16, 1–2"
label variable acreq17 "Requested interact #17, 1–2"
label variable acreq18 "Requested interact #18, 1–2"
label variable acreq19 "Requested interact #19, 1–2"
label variable acreq20 "Requested interact #20, 1–2"


* Notes
notes acreq01: Requested interactive #1. \ ///
  Coded 2 (Yes) if the primary activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no primary activity occurred; ///
  coded .r if activity occurred but observer did not answer . \ `tag'

notes acreq02: Requested interactive #2. \ ///
  Coded 2 (Yes) if the secondary activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no secondary activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq03: Requested interactive #3. \ ///
  Coded 2 (Yes) if the third activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no third activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq04: Requested interactive #4. \ ///
  Coded 2 (Yes) if the fourth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no fourth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq05: Requested interactive #5. \ ///
  Coded 2 (Yes) if the fifth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no fifth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq06: Requested interactive #6. \ ///
  Coded 2 (Yes) if the sixth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no sixth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq07: Requested interactive #7. \ ///
  Coded 2 (Yes) if the seventh activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no seventh activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq08: Requested interactive #8. \ ///
  Coded 2 (Yes) if the eighth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no eighth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq09: Requested interactive #9. \ ///
  Coded 2 (Yes) if the ninth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no ninth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq10: Requested interactive #10. \ ///
  Coded 2 (Yes) if the tenth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no tenth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq11: Requested interactive #11. \ ///
  Coded 2 (Yes) if the eleventh activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no eleventh activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq12: Requested interactive #12. \ ///
  Coded 2 (Yes) if the twelfth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no twelfth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq13: Requested interactive #13. \ ///
  Coded 2 (Yes) if the thirteenth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no thirteenth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq14: Requested interactive #14. \ ///
  Coded 2 (Yes) if the fourteenth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no fourteenth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq15: Requested interactive #15. \ ///
  Coded 2 (Yes) if the fifteenth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no fifteenth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq16: Requested interactive #16. \ ///
  Coded 2 (Yes) if the sixteenth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no sixteenth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq17: Requested interactive #17. \ ///
  Coded 2 (Yes) if the seventeenth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no seventeenth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq18: Requested interactive #18. \ ///
  Coded 2 (Yes) if the eighteenth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no eighteenth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq19: Requested interactive #19. \ ///
  Coded 2 (Yes) if the nineteenth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no nineteenth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acreq20: Requested interactive #20. \ ///
  Coded 2 (Yes) if the twentieth activity was intended to be interactive; ///
  1 (No) if it was not intended to be interactive. \ ///
  Missing values coded .n if no twentieth activity occurred; ///
  coded .r if activity occurred but observer did not answer. \ `tag'

codebook acreq01 - acreq20, compact
tab acreq01, missing  





// #3 Actual Interaction
codebook acint01 - acint20, compact
tab acint01, missing
destring acint01 - acint20, replace


label define actinter ///
    1 "1No"     /// No
    2 "2SmGrp"  /// Yes, small group (2–5)
    3 "3LgGrp"  /// Yes, large group (6+)


foreach x of numlist 1/20 {
    local a = string(`x', "%02.0f")
    label values acint`a' actinter
    replace acint`a' = .r if actyp`a' <= 21 & missing(acint`a')
    replace acint`a' = .n if missing(actyp`a')
}
tab acint01, missing

* Variable labels
label variable acint01 "Actual interact. #1, 1–3"
label variable acint02 "Actual interact. #2, 1–3"
label variable acint03 "Actual interact. #3, 1–3"
label variable acint04 "Actual interact. #4, 1–3"
label variable acint05 "Actual interact. #5, 1–3"
label variable acint06 "Actual interact. #6, 1–3"
label variable acint07 "Actual interact. #7, 1–3"
label variable acint08 "Actual interact. #8, 1–3"
label variable acint09 "Actual interact. #9, 1–3"
label variable acint10 "Actual interact. #10, 1–3"
label variable acint11 "Actual interact. #11, 1–3"
label variable acint12 "Actual interact. #12, 1–3"
label variable acint13 "Actual interact. #13, 1–3"
label variable acint14 "Actual interact. #14, 1–3"
label variable acint15 "Actual interact. #15, 1–3"
label variable acint16 "Actual interact. #16, 1–3"
label variable acint17 "Actual interact. #17, 1–3"
label variable acint18 "Actual interact. #18, 1–3"
label variable acint19 "Actual interact. #19, 1–3"
label variable acint20 "Actual interact. #20, 1–3"

* Notes
notes acint01: Actual interaction #1. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint02: Actual interaction #2. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint03: Actual interaction #3. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint04: Actual interaction #4. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint05: Actual interaction #5. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint06: Actual interaction #6. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint07: Actual interaction #7. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint08: Actual interaction #8. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint09: Actual interaction #9. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint10: Actual interaction #10. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint11: Actual interaction #11. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint12: Actual interaction #12. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint13: Actual interaction #13. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint14: Actual interaction #14. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint15: Actual interaction #15. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint16: Actual interaction #16. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint17: Actual interaction #17. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint18: Actual interaction #18. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint19: Actual interaction #19. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'

notes acint20: Actual interaction #20. \ ///
  Coded 1 = No, 2 = Yes, small group (2-5), 3 = Yes, large group (6+). \ ///
  Missing values coded .n if primary activity did not occur; \ ///
  coded .r if activity occurred but observer did not answer. \ `tag'
  
 
codebook acint01 - acint20, compact
tab acint15, missing





// #4 Activity Start Time
codebook acstt01 - acstt20, compact
tab acstt01, missing


foreach x of numlist 1/20 {
    local a : display %02.0f `x'
    replace acstt`a' = ".r" if actyp`a' <= 21 & missing(acstt`a')
    replace acstt`a' = ".n" if missing(acstt`a')
}


* Label variables
label variable acstt01 "Start time: Activity 1"
label variable acstt02 "Start time: Activity 2"
label variable acstt03 "Start time: Activity 3"
label variable acstt04 "Start time: Activity 4"
label variable acstt05 "Start time: Activity 5"
label variable acstt06 "Start time: Activity 6"
label variable acstt07 "Start time: Activity 7"
label variable acstt08 "Start time: Activity 8"
label variable acstt09 "Start time: Activity 9"
label variable acstt10 "Start time: Activity 10"
label variable acstt11 "Start time: Activity 11"
label variable acstt12 "Start time: Activity 12"
label variable acstt13 "Start time: Activity 13"
label variable acstt14 "Start time: Activity 14"
label variable acstt15 "Start time: Activity 15"
label variable acstt16 "Start time: Activity 16"
label variable acstt17 "Start time: Activity 17"
label variable acstt18 "Start time: Activity 18"
label variable acstt19 "Start time: Activity 19"
label variable acstt20 "Start time: Activity 20"

* Notes 
notes acstt01: Start time for Activity 1. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt02: Start time for Activity 2. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt03: Start time for Activity 3. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt04: Start time for Activity 4. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt05: Start time for Activity 5. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt06: Start time for Activity 6. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt07: Start time for Activity 7. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt08: Start time for Activity 8. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt09: Start time for Activity 9. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt10: Start time for Activity 10. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt11: Start time for Activity 11. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt12: Start time for Activity 12. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt13: Start time for Activity 13. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt14: Start time for Activity 14. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt15: Start time for Activity 15. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt16: Start time for Activity 16. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt17: Start time for Activity 17. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt18: Start time for Activity 18. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt19: Start time for Activity 19. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acstt20: Start time for Activity 20. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

codebook acstt01 - acstt20, compact





// #5 Content Producers
codebook acprd01 - acprd20, compact
tab acprd01, missing
destring acprd01 - acprd20, replace

label define inwho /// 
	1 "1Partic"   /// Participants
	2 "2Others"  /// Others
	3 "3Both"   /// Both

foreach x of numlist 1/20 {
	local a = string(`x', "%02.0f")
	label values acprd`a' inwho
	replace acprd`a' = .r if actyp`a' <= 21 & missing(acprd`a')
	replace acprd`a' = .n if missing(actyp`a')
}

tab acprd01, missing

* Variable labels
label variable acprd01 "Content producers #1, 1–3"
label variable acprd02 "Content producers #2, 1–3"
label variable acprd03 "Content producers #3, 1–3"
label variable acprd04 "Content producers #4, 1–3"
label variable acprd05 "Content producers #5, 1–3"
label variable acprd06 "Content producers #6, 1–3"
label variable acprd07 "Content producers #7, 1–3"
label variable acprd08 "Content producers #8, 1–3"
label variable acprd09 "Content producers #9, 1–3"
label variable acprd10 "Content producers #10, 1–3"
label variable acprd11 "Content producers #11, 1–3"
label variable acprd12 "Content producers #12, 1–3"
label variable acprd13 "Content producers #13, 1–3"
label variable acprd14 "Content producers #14, 1–3"
label variable acprd15 "Content producers #15, 1–3"
label variable acprd16 "Content producers #16, 1–3"
label variable acprd17 "Content producers #17, 1–3"
label variable acprd18 "Content producers #18, 1–3"
label variable acprd19 "Content producers #19, 1–3"
label variable acprd20 "Content producers #20, 1–3"

* Notes
notes acprd01: Content producer #1. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd02: Content producer #2. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd03: Content producer #3. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd04: Content producer #4. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd05: Content producer #5. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd06: Content producer #6. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd07: Content producer #7. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd08: Content producer #8. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd09: Content producer #9. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd10: Content producer #10. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd11: Content producer #11. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd12: Content producer #12. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd13: Content producer #13. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd14: Content producer #14. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd15: Content producer #15. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd16: Content producer #16. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd17: Content producer #17. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd18: Content producer #18. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd19: Content producer #19. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes acprd20: Content producer #20. \ ///
	Coded 1 if content producer is participants. \ ///
	Coded 2 if content producer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

codebook acprd01 - acprd20, compact
tab acprd20, missing





// #6 Content Consumers
codebook accns01 - accns20, compact
tab accns01, missing
destring accns01 - accns20, replace


foreach x of numlist 1/20 {
    local a = string(`x', "%02.0f")
    label values accns`a' inwho
    replace accns`a' = .r if actyp`a' <= 21 & missing(accns`a')
    replace accns`a' = .n if missing(actyp`a')
}

tab accns01, missing

* Variable labels
label variable accns01 "Content consumers #1, 1–3"
label variable accns02 "Content consumers #2, 1–3"
label variable accns03 "Content consumers #3, 1–3"
label variable accns04 "Content consumers #4, 1–3"
label variable accns05 "Content consumers #5, 1–3"
label variable accns06 "Content consumers #6, 1–3"
label variable accns07 "Content consumers #7, 1–3"
label variable accns08 "Content consumers #8, 1–3"
label variable accns09 "Content consumers #9, 1–3"
label variable accns10 "Content consumers #10, 1–3"
label variable accns11 "Content consumers #11, 1–3"
label variable accns12 "Content consumers #12, 1–3"
label variable accns13 "Content consumers #13, 1–3"
label variable accns14 "Content consumers #14, 1–3"
label variable accns15 "Content consumers #15, 1–3"
label variable accns16 "Content consumers #16, 1–3"
label variable accns17 "Content consumers #17, 1–3"
label variable accns18 "Content consumers #18, 1–3"
label variable accns19 "Content consumers #19, 1–3"
label variable accns20 "Content consumers #20, 1–3"

* Notes
notes accns01: Content consumer #1. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r  ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns02: Content consumer #2. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns03: Content consumer #3. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns04: Content consumer #4. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns05: Content consumer #5. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns06: Content consumer #6. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns07: Content consumer #7. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns08: Content consumer #8. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns09: Content consumer #9. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns10: Content consumer #10. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns11: Content consumer #11. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns12: Content consumer #12. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns13: Content consumer #13. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns14: Content consumer #14. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns15: Content consumer #15. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns16: Content consumer #16. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns17: Content consumer #17. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns18: Content consumer #18. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns19: Content consumer #19. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'

notes accns20: Content consumer #20. \ ///
	Coded 1 if content consumer is participants. \ ///
	Coded 2 if content consumer is others. \ ///
	Coded 3 if both participants and others were involved. \ ///
	Missing values coded .n if primary activity did not occur; coded .r ///
	if activity occurred but observer did not answer the question. \ `tag'
	
codebook accns01 - accns20, compact
tab accns01, missing 




// #7 Ever Awkward?
codebook acawk01 - acawk20, compact
tab acawk01
destring acawk01 - acawk20, replace

label define awkever ///
    1 "1No"  /// No
    2 "2Yes" /// Yes

foreach x of numlist 1/20 {
    local a = string(`x', "%02.0f")
    label values acawk`a' awkever
    replace acawk`a' = .r if actyp`a' <= 21 & missing(acawk`a')
    replace acawk`a' = .n if missing(actyp`a')
}

tab acawk01, missing

* Variable labels
label variable acawk01 "Awkward ever? #1, 1–2"
label variable acawk02 "Awkward ever? #2, 1–2"
label variable acawk03 "Awkward ever? #3, 1–2"
label variable acawk04 "Awkward ever? #4, 1–2"
label variable acawk05 "Awkward ever? #5, 1–2"
label variable acawk06 "Awkward ever? #6, 1–2"
label variable acawk07 "Awkward ever? #7, 1–2"
label variable acawk08 "Awkward ever? #8, 1–2"
label variable acawk09 "Awkward ever? #9, 1–2"
label variable acawk10 "Awkward ever? #10, 1–2"
label variable acawk11 "Awkward ever? #11, 1–2"
label variable acawk12 "Awkward ever? #12, 1–2"
label variable acawk13 "Awkward ever? #13, 1–2"
label variable acawk14 "Awkward ever? #14, 1–2"
label variable acawk15 "Awkward ever? #15, 1–2"
label variable acawk16 "Awkward ever? #16, 1–2"
label variable acawk17 "Awkward ever? #17, 1–2"
label variable acawk18 "Awkward ever? #18, 1–2"
label variable acawk19 "Awkward ever? #19, 1–2"
label variable acawk20 "Awkward ever? #20, 1–2"



* Notes
notes acawk01: Ever awkward moment during activity #1. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk02: Ever awkward moment during activity #2. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk03: Ever awkward moment during activity #3. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk04: Ever awkward moment during activity #4. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk05: Ever awkward moment during activity #5. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk06: Ever awkward moment during activity #6. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk07: Ever awkward moment during activity #7. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk08: Ever awkward moment during activity #8. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk09: Ever awkward moment during activity #9. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk10: Ever awkward moment during activity #10. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk11: Ever awkward moment during activity #11. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk12: Ever awkward moment during activity #12. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk13: Ever awkward moment during activity #13. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk14: Ever awkward moment during activity #14. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk15: Ever awkward moment during activity #15. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk16: Ever awkward moment during activity #16. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk17: Ever awkward moment during activity #17. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk18: Ever awkward moment during activity #18. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk19: Ever awkward moment during activity #19. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'

notes acawk20: Ever awkward moment during activity #20. \ /// 
    Coded 1 if no awkward moment occurred. \ ///
    Coded 2 if an awkward moment occurred. \ ///
    Missing values coded .n if primary activity did not occur; coded .r \ ///
    if activity occurred but observer did not answer the question. \ `tag'



codebook acawk01 - acawk20, compact
tab acawk01, missing





// #8 Activity End Time
codebook acend01 - acend20, compact
tab acend01, missing

foreach x of numlist 1/20 {
    local a : display %02.0f `x'
    replace acend`a' = ".r" if actyp`a' <= 21 & missing(acend`a')
    replace acend`a' = ".n" if missing(acend`a')
}

tab acend01, missing

* Label variables
label variable acend01 "End time: Activity 1"
label variable acend02 "End time: Activity 2"
label variable acend03 "End time: Activity 3"
label variable acend04 "End time: Activity 4"
label variable acend05 "End time: Activity 5"
label variable acend06 "End time: Activity 6"
label variable acend07 "End time: Activity 7"
label variable acend08 "End time: Activity 8"
label variable acend09 "End time: Activity 9"
label variable acend10 "End time: Activity 10"
label variable acend11 "End time: Activity 11"
label variable acend12 "End time: Activity 12"
label variable acend13 "End time: Activity 13"
label variable acend14 "End time: Activity 14"
label variable acend15 "End time: Activity 15"
label variable acend16 "End time: Activity 16"
label variable acend17 "End time: Activity 17"
label variable acend18 "End time: Activity 18"
label variable acend19 "End time: Activity 19"
label variable acend20 "End time: Activity 20"

* Notes 
notes acend01: End time for Activity 1. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend02: End time for Activity 2. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend03: End time for Activity 3. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend04: End time for Activity 4. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend05: End time for Activity 5. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend06: End time for Activity 6. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'
notes acend07: End time for Activity 7. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend08: End time for Activity 8. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend09: End time for Activity 9. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'
notes acend10: End time for Activity 10. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend11: End time for Activity 11. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend12: End time for Activity 12. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend13: End time for Activity 13. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend14: End time for Activity 14. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend15: End time for Activity 15. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend16: End time for Activity 16. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend17: End time for Activity 17. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend18: End time for Activity 18. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend19: End time for Activity 19. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

notes acend20: End time for Activity 20. \ ///
	Times formatted HH.MM am/pm and stored as a string. \ ///
	Coded .d if observer indicated they couldn't tell. \ ///
    Missing values coded .n if primary activity did not occur; \ ///
    coded .r if activity occurred but observer did not answer. \ `tag'

codebook acend01 - acend20, compact





// #9 More Than 20 Activities?
codebook ac20plus, compact
tab ac20plus, missing
destring ac20plus, replace

label define plus20 ///
    1 "1No"  /// 20 or fewer
    2 "2Yes" /// More than 20

label values ac20plus plus20

replace ac20plus = .n if missing(ac20plus)

label variable ac20plus "More than 20 activities?"

notes ac20plus: Indicator for whether more than 20 activities occurred. \ ///
    Coded 1 if there were 20 or fewer activities. \ ///
    Coded 2 if there were more than 20 activities. \ ///
    Missing values coded .n if observer did not answer the question. \ `tag'
	
tab ac20plus, missing




// #10 Objectives/Goals
codebook acgolpln-acgolott, compact
tab acgolpln, missing
destring acgolpln-acgolott, replace



foreach var in acgolpln acgolgrw acgolcol acgolgpk acgolipa acgolipu ///
             acgolime acgolidm acgolbrk acgolrsm acgoldsm acgolsrp acgolrcm ///
             acgolrco acgolrct acgolrch acgolicb acgoloth {
    replace `var' = .n if missing(`var')
}

label define goal 1 "1Pursued"
label values acgolpln-acgoloth goal

*Labelling variables
label variable acgolpln "Goal: Planning/strat., 1"
label variable acgolgrw "Goal: Growing org., 1"
label variable acgolcol "Goal: Collabor./connect., 1"
label variable acgolgpk "Goal: Getting to know, 1"
label variable acgolipa "Goal: Informing parts., 1"
label variable acgolipu "Goal: Informing public, 1"
label variable acgolime "Goal: Informing media, 1"
label variable acgolidm "Goal: Informing dec.-mkrs, 1"
label variable acgolbrk "Goal: Brokerage, 1"
label variable acgolrsm "Goal: Raising money, 1"
label variable acgoldsm "Goal: Distributing $, 1"
label variable acgolsrp "Goal: Serving public, 1"
label variable acgolrcm "Goal: Recog. members, 1"
label variable acgolrco "Goal: Recog. org., 1"
label variable acgolrct "Goal: Recog. outsiders, 1"
label variable acgolrch "Goal: Recog. holiday, 1"
label variable acgolicb "Goal: Int. cap. build., 1"
label variable acgoloth "Goal: Other, 1"
label variable acgolott "Goal: Other - text"

*Notes
notes acgolpln: Planning/strategizing for any purpose.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolgrw: Growing the organization (recruiting).\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolcol: Collaborating/connecting the organization.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolgpk: Getting participants to know each other better.\ /// 
    Coded 1 if this goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolipa: Informing/influencing/training/initiating participants.\ /// 
    Coded 1 if this goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolipu: Informing/influencing the public.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolime: Informing/influencing media/the press.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolidm: Informing/influencing decision makers.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolbrk: Brokerage (connecting people to resources).\ Coded 1 if this /// 
    Coded 1 if this goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolrsm: Raising money (donations, sales).\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgoldsm: Distributing money externally (grants, scholarships).\ /// 
    Coded 1 if this goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolsrp: Serving the public/community.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolrcm: Recognizing members/participants.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolrco: Recognizing the organization.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolrct: Recognizing outsiders.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolrch: Recognizing a holiday or cultural tradition.\ /// 
    Coded 1 if this goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgolicb: Other internal capacity-building.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'

notes acgoloth: Other objective or goal.\ Coded 1 if this /// 
    objective/goal was pursued by any of the listed activities. \ /// 
    Missing values coded .n if the observer did not select this goal. \ `tag'
	
notes acgolott: Text response for "Other" goal.\ This variable is stored as ///
    a string. Missing if the observer didn't entered a response. \ `tag'	

codebook acgolpln-acgolott, compact
tab acgolgrw, missing	


// #11 Who Received Training
codebook actrnnon actrnnsf actrnstf actrnpub, compact
tab actrnnon, missing
destring actrnnon actrnnsf actrnstf actrnpub, replace

label define trainwho 1 "1Trained"


foreach var in actrnnon actrnnsf actrnstf actrnpub {
	label values `var' trainwho
    replace `var' = .s if acgolipa != 1 & missing(`var')
    replace `var' = .r if acgolipa == 1 & missing(actrnnon) & ///
                     missing(actrnnsf) & missing(actrnstf) & missing(actrnpub)
    replace `var' = .n if acgolipa == 1 & missing(`var')
}


* Variable labels
label variable actrnnon "Trained: None, 1"
label variable actrnnsf "Trained: Non-staff, 1"
label variable actrnstf "Trained: Staff, 1"
label variable actrnpub "Trained: Public, 1"

* Notes
notes actrnnon: Training/Initiation – None. \ ///
    Coded 1 if no participants received training or initiation. \ ///
    Missing values coded .n if this group did not receive training. \ ///
    Missing values coded .s if this question was skipped because \ ///
    acgolipa ≠ 1 (i.e., the informing/training participants goal \ ///
    was not selected); missing values coded .r if the question appeared \ ///
    but the observer did not answer any part of it. \ `tag'

notes actrnnsf: Training/Initiation – Non-staff participants. \ ///
    Coded 1 if non-staff participants received training or initiation. \ ///
    Missing values coded .n if this group did not receive training. \ ///
    Missing values coded .s if this question was skipped because \ ///
    acgolipa ≠ 1 (i.e., the informing/training participants goal \ ///
    was not selected); missing values coded .r if the question appeared \ ///
    but the observer did not answer any part of it. \ `tag'

notes actrnstf: Training/Initiation – Staff. \ ///
    Coded 1 if staff received training or initiation. \ ///
    Missing values coded .n if this group did not receive training. \ ///
    Missing values coded .s if this question was skipped because \ ///
    acgolipa ≠ 1 (i.e., the informing/training participants goal \ ///
    was not selected); missing values coded .r if the question appeared \ ///
    but the observer did not answer any part of it. \ `tag'

notes actrnpub: Training/Initiation – Public. \ ///
    Coded 1 if members of the public received training or initiation. \ ///
    Missing values coded .n if this group did not receive training. \ ///
    Missing values coded .s if this question was skipped because \ ///
    acgolipa ≠ 1 (i.e., the informing/training participants goal \ ///
    was not selected); missing values coded .r if the question appeared \ ///
    but the observer did not answer any part of it. \ `tag'

codebook actrnnon actrnnsf actrnstf actrnpub, compact
tab actrnpub, missing




// #12 Training – Which Non-Staff Participants
codebook actrnwhn, compact
tab actrnwhn, missing
destring actrnwhn, replace

// Value labels
label define trainwhn ///
    1 "1New" ///
    2 "2Veteran" ///
    3 "3All" ///
    4 "4CantTel"

label values actrnwhn trainwhn

replace actrnwhn = .s if actrnnsf != 1 & missing(actrnwhn)
replace actrnwhn = .r if actrnnsf == 1 & missing(actrnwhn)


label variable actrnwhn "Which trained: Non-staff, 1-4"


notes actrnwhn: Training/Initiation – Which non-staff participants. \ ///
    Coded 1 if new participants received training or initiation. \ ///
    Coded 2 if veteran participants received training or initiation. \ ///
    Coded 3 if all  participants received training. \ ///
    Coded 4 if observer indicated they couldn't tell. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnnsf ≠ 1 (i.e., non-staff participants weren't reported as trained); ///
    missing values coded .r if the question appeared but the observer \ ///
    did not answer. \ `tag'

tab actrnwhn, missing





// #13 What Were Non-Staff Participants Taught?
codebook actrnadm - actrnfld, compact
tab actrnadm, missing
destring actrnadm - actrnfld, replace

label define trainwht 1 "1Taught"

foreach var in actrnadm actrnfoc actrnorh actrnorr actrnpol actrnled actrnfld {
    label values `var' trainwht
    replace `var' = .s if actrnnsf != 1 & missing(`var')
    replace `var' = .n if actrnnsf == 1 & missing(`var')
	replace `var' = .r if actrnnsf == 1 & missing(actrnadm) & ///
                     missing(actrnfoc) & missing(actrnorh) & ///
					 missing(actrnorr) & missing(actrnpol) & ///
					 missing(actrnled) & missing(actrnfld)
}

* Variable labels
label variable actrnadm "Taught: Admin. skills, 1"
label variable actrnfoc "Taught: Focal content, 1"
label variable actrnorh "Taught: Org. history, 1"
label variable actrnorr "Taught: Org. rules/pract., 1"
label variable actrnpol "Taught: Pol. voice skills, 1"
label variable actrnled "Taught: Leadership skills, 1"
label variable actrnfld "Taught: Field history, 1"

* Notes
notes actrnadm: Non-staff taught – Administrative skills. \ ///
    Coded 1 if this skill was taught to non-staff participants. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnnsf ≠ 1 (i.e., non-staff participants did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrnfoc: Non-staff taught – Focal content. \ ///
    Coded 1 if this skill was taught to non-staff participants. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnnsf ≠ 1 (i.e., non-staff participants did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrnorh: Non-staff taught – Organization history. \ ///
    Coded 1 if this skill was taught to non-staff participants. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnnsf ≠ 1 (i.e., non-staff participants did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrnorr: Non-staff taught – Org rules & practices. \ ///
    Coded 1 if this skill was taught to non-staff participants. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnnsf ≠ 1 (i.e., non-staff participants did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrnpol: Non-staff taught – Political voice skills. \ ///
    Coded 1 if this skill was taught to non-staff participants. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnnsf ≠ 1 (i.e., non-staff participants did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrnled: Non-staff taught – Org leadership skills. \ ///
    Coded 1 if this skill was taught to non-staff participants. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnnsf ≠ 1 (i.e., non-staff participants did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrnfld: Non-staff taught – Field history. \ ///
    Coded 1 if this skill was taught to non-staff participants. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnnsf ≠ 1 (i.e., non-staff participants did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'


codebook actrnadm - actrnfld, compact
tab actrnfld, missing





// #14 What form did non-staff PARTICIPANT training/initiation take?
codebook actrnrit - actrntxt, compact
tab actrnrit, missing
destring actrnrit actrnobs actrnslf actrnlec actrndem actrnoth, replace

label define trainfrm 1 "1Used"


foreach var in actrnrit actrnobs actrnslf actrnlec actrndem actrnoth {
    label values `var' trainfrm
    replace `var' = .s if actrnnsf != 1 & missing(`var')
    replace `var' = .n if actrnnsf == 1 & missing(`var')
	replace `var' = .r if actrnnsf == 1 & missing(actrnrit) & ///
                     missing(actrnobs) & missing(actrnslf) & ///
					 missing(actrnlec) & missing(actrndem) & ///
					 missing(actrnoth)
}


*Label variables
label variable actrnrit "Training form: Ritual, 1"
label variable actrnobs "Training form: Observe, 1"
label variable actrnslf "Training form: Self-guided, 1"
label variable actrnlec "Training form: Lecture, 1"
label variable actrndem "Training form: Demonstrate, 1"
label variable actrnoth "Training form: Other, 1"
label variable actrntxt "Training form: Other - text"



* Notes
notes actrnrit: Training Form – Ritual. \ ///
    Coded 1 if ritual was used as a training/initiating method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnnsf ≠ 1 (i.e., non-staff \ ///
    participants did not receive training). \ `tag'

notes actrnobs: Training Form – Observe. \ ///
    Coded 1 if observation was used as a training/initiating method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnnsf ≠ 1 (i.e., non-staff \ ///
    participants did not receive training). \ `tag'

notes actrnslf: Training Form – Self-guided. \ ///
    Coded 1 if self-guided learning was used as a training/initiating method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnnsf ≠ 1 (i.e., non-staff \ ///
    participants did not receive training). \ `tag'

notes actrnlec: Training Form – Lecture/Class. \ ///
    Coded 1 if lecture or class was used as a training/initiating method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnnsf ≠ 1 (i.e., non-staff \ ///
    participants did not receive training). \ `tag'

notes actrndem: Training Form – Demonstration. \ ///
    Coded 1 if demonstration was used as a training/initiating method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnnsf ≠ 1 (i.e., non-staff \ ///
    participants did not receive training). \ `tag'

notes actrnoth: Training Form – Other. \ ///
    Coded 1 if another method was used for training/initiating. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnnsf ≠ 1 (i.e., non-staff \ ///
    participants did not receive training). \ `tag'

notes actrntxt: Training Form – Other text. \ ///
    This variable is stored as a string. \ ///
    Missing if the observer did not enter a response. \ `tag'

codebook actrnrit - actrntxt, compact
tab actrnrit, missing





// #15 What Were Staff Taught
codebook actrsadm - actrsfld, compact
tab actrsadm, missing
destring actrsadm - actrsfld, replace

label define trnstaff 1 "1Taught"

foreach var in actrsadm actrsfoc actrsorh actrsorr actrspol actrsled actrsfld {
    label values `var' trnstaff
    replace `var' = .s if actrnstf != 1 & missing(`var')
    replace `var' = .n if actrnstf == 1 & missing(`var')
	replace `var' = .r if actrnstf == 1 & missing(actrsadm) & ///
                     missing(actrsfoc) & missing(actrsorh) & ///
					 missing(actrsorr) & missing(actrspol) & ///
					 missing(actrsled) & missing(actrsfld)
}

label variable actrsadm "Taught: Admin. skills, 1"
label variable actrsfoc "Taught: Focal content, 1"
label variable actrsorh "Taught: Org. history, 1"
label variable actrsorr "Taught: Org. rules/pract., 1"
label variable actrspol "Taught: Pol. voice skills, 1"
label variable actrsled "Taught: Leadership skills, 1"
label variable actrsfld "Taught: Field history, 1"

* Notes
notes actrsadm: Staff taught – Administrative skills. \ ///
    Coded 1 if this skill was taught to staff. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnstf ≠ 1 (i.e., staff did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrsfoc: Staff taught – Focal content. \ ///
    Coded 1 if this skill was taught to staff. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnstf ≠ 1 (i.e., staff did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrsorh: Staff taught – Organization history. \ ///
    Coded 1 if this skill was taught to staff. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnstf ≠ 1 (i.e., staff did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrsorr: Staff taught – Org rules & practices. \ ///
    Coded 1 if this skill was taught to staff. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnstf ≠ 1 (i.e., staff did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrspol: Staff taught – Political voice skills. \ ///
    Coded 1 if this skill was taught to staff. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnstf ≠ 1 (i.e., staff did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrsled: Staff taught – Org leadership skills. \ ///
    Coded 1 if this skill was taught to staff. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnstf ≠ 1 (i.e., staff did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

notes actrsfld: Staff taught – Field history. \ ///
    Coded 1 if this skill was taught to staff. \ ///
    Missing values coded .s if this question was skipped because \ ///
    actrnstf ≠ 1 (i.e., staff did not receive training); \ ///
    missing values coded .n if the question appeared but this specific \ ///
    skill was not taught. \ `tag'

codebook actrsadm - actrsfld, compact
tab actrsfld, missing





// #16 What form did STAFF training/initiation take?
codebook actrsrit - actrstxt, compact
tab actrsrit, missing
destring actrsrit actrsobs actrsslf actrslec actrsdem actrsoth, replace


foreach var in actrsrit actrsobs actrsslf actrslec actrsdem actrsoth {
    label values `var' trainfrm
    replace `var' = .s if actrnstf != 1 & missing(`var')
    replace `var' = .n if actrnstf == 1 & missing(`var')
	replace `var' = .r if actrnstf == 1 & missing(actrsrit) & ///
                     missing(actrsobs) & missing(actrsslf) & ///
					 missing(actrslec) & missing(actrsdem) & ///
					 missing(actrsoth)
}

* Variable labels
label variable actrsrit "Training form: Ritual, 1"
label variable actrsobs "Training form: Observe, 1"
label variable actrsslf "Training form: Self-guided, 1"
label variable actrslec "Training form: Lecture, 1"
label variable actrsdem "Training form: Demonstrate, 1"
label variable actrsoth "Training form: Other, 1"
label variable actrstxt "Training form: Other - text"

* Notes
notes actrsrit: Training Form – Ritual. \ ///
    Coded 1 if ritual was used as a training/initiating method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnstf ≠ 1 (i.e., staff \ ///
    did not receive training). \ `tag'

notes actrsobs: Training Form – Observe. \ ///
    Coded 1 if observation was used as a training/initiating method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnstf ≠ 1 (i.e., staff \ ///
    did not receive training). \ `tag'

notes actrsslf: Training Form – Self-guided. \ ///
    Coded 1 if self-guided learning was used as a training method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnstf ≠ 1 (i.e., staff \ ///
    did not receive training). \ `tag'

notes actrslec: Training Form – Lecture/Class. \ ///
    Coded 1 if lecture or class was used as a training/initiating method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnstf ≠ 1 (i.e., staff \ ///
    did not receive training). \ `tag'

notes actrsdem: Training Form – Demonstrate. \ ///
    Coded 1 if demonstration was used as a training/initiating method. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnstf ≠ 1 (i.e., staff \ ///
    did not receive training). \ `tag'

notes actrsoth: Training Form – Other. \ ///
    Coded 1 if another method was used for training/initiating. \ ///
    Missing values coded .n if this form was not used; coded .s \ ///
    if the question was skipped because actrnstf ≠ 1 (i.e., staff \ ///
    did not receive training). \ `tag'

notes actrstxt: Training Form – Other text. \ ///
    This variable is stored as a string. \ ///
    Missing if the observer did not enter a response. \ `tag'

codebook actrsrit - actrstxt, compact
tab actrsrit, missing


// #17 Program Wrap Up (Save and Exit)

quietly compress
datasignature set, reset

describe, short

notes: oce-sso-bloom-20241105-data06b.dta created by `tag' \ ///
Adds variable and value labels & notes to activities.

save oce-sso-bloom-20241105-data06b.dta, replace

clear

log close
exit

