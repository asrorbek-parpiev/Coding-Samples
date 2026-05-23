
capture log close
log using oce-sso-bloom-20241105-data06a-activities-varnames, replace text

//  program:    oce-sso-bloom-20241105-data06a-activities-varnames.do
//  task:       Update variable names for Activities section
//  project:    OCE Bloomington
//  author:     akp (Asrorbek Khusniddinovich Parpiev)
//  date:       started: 2025-07-21 | last revised: 2025-08-10

//  #0 Program Setup
version 18.0
clear all
set linesize 80
macro drop _all
set logtype text

* Raw data use oce-sso-bloom-20241105-data00-raw.dta
use oce-sso-bloom-20241105-data05b.dta

*check data signature, should match:
*687:1495(75729):4015436037:1208688801   
datasignature

describe, short

local tag "oce-sso-bloom-20241105-data06a-activities-varnames.do akp 2025-07-20"



*describe Activities variables, old names
codebook act_1_1 - tr_sf_6_text, compact


// #1 Re-order Activities Variables to Align with SSO Tool
order act_1_1     - act_20_1     /// activity type
      act_1_8     - act_20_8     /// requested interactive
      act_1_3     - act_20_3     /// actual interaction
      act_1_2_1   - act_20_2_1   /// activity start time
      act_1_4     - act_20_4     /// content producers
      act_1_5     - act_20_5     /// content consumers
      act_1_6     - act_20_6     /// ever awkward
      act_1_7_1   - act_20_7_1,  /// activity end time
	  after(pnclcrot)   /// keep section sequence
	  //before(op_9)
	  
codebook act_1_1 - tr_sf_6_text, compact



// #2 Rename Activity Type (actyp**)
tab act_1_1, missing

rename act_1_1   actyp01  // Primary Activity #1 type
rename act_2_1   actyp02  // Primary Activity #2 type
rename act_3_1   actyp03  // Primary Activity #3 type
rename act_4_1   actyp04  // Primary Activity #4 type
rename act_5_1   actyp05  // Primary Activity #5 type
rename act_6_1   actyp06  // Primary Activity #6 type
rename act_7_1   actyp07  // Primary Activity #7 type
rename act_8_1   actyp08  // Primary Activity #8 type
rename act_9_1   actyp09  // Primary Activity #9 type
rename act_10_1  actyp10  // Primary Activity #10 type
rename act_11_1  actyp11  // Primary Activity #11 type
rename act_12_1  actyp12  // Primary Activity #12 type
rename act_13_1  actyp13  // Primary Activity #13 type
rename act_14_1  actyp14  // Primary Activity #14 type
rename act_15_1  actyp15  // Primary Activity #15 type
rename act_16_1  actyp16  // Primary Activity #16 type
rename act_17_1  actyp17  // Primary Activity #17 type
rename act_18_1  actyp18  // Primary Activity #18 type
rename act_19_1  actyp19  // Primary Activity #19 type
rename act_20_1  actyp20  // Primary Activity #20 type



// #2 Requested Interactive (acreq***)
rename act_1_8   acreq01  // Requested interactive activity #1
rename act_2_8   acreq02  // Requested interactive activity #2
rename act_3_8   acreq03  // Requested interactive activity #3
rename act_4_8   acreq04  // Requested interactive activity #4
rename act_5_8   acreq05  // Requested interactive activity #5
rename act_6_8   acreq06  // Requested interactive activity #6
rename act_7_8   acreq07  // Requested interactive activity #7
rename act_8_8   acreq08  // Requested interactive activity #8
rename act_9_8   acreq09  // Requested interactive activity #9
rename act_10_8  acreq10  // Requested interactive activity #10
rename act_11_8  acreq11  // Requested interactive activity #11
rename act_12_8  acreq12  // Requested interactive activity #12
rename act_13_8  acreq13  // Requested interactive activity #13
rename act_14_8  acreq14  // Requested interactive activity #14
rename act_15_8  acreq15  // Requested interactive activity #15
rename act_16_8  acreq16  // Requested interactive activity #16
rename act_17_8  acreq17  // Requested interactive activity #17
rename act_18_8  acreq18  // Requested interactive activity #18
rename act_19_8  acreq19  // Requested interactive activity #19
rename act_20_8  acreq20  // Requested interactive activity #20



// #3 Actual Interaction
rename act_1_3   acint01  // Actual interaction activity #1
rename act_2_3   acint02  // Actual interaction activity #2
rename act_3_3   acint03  // Actual interaction activity #3
rename act_4_3   acint04  // Actual interaction activity #4
rename act_5_3   acint05  // Actual interaction activity #5
rename act_6_3   acint06  // Actual interaction activity #6
rename act_7_3   acint07  // Actual interaction activity #7
rename act_8_3   acint08  // Actual interaction activity #8
rename act_9_3   acint09  // Actual interaction activity #9
rename act_10_3  acint10  // Actual interaction activity #10
rename act_11_3  acint11  // Actual interaction activity #11
rename act_12_3  acint12  // Actual interaction activity #12
rename act_13_3  acint13  // Actual interaction activity #13
rename act_14_3  acint14  // Actual interaction activity #14
rename act_15_3  acint15  // Actual interaction activity #15
rename act_16_3  acint16  // Actual interaction activity #16
rename act_17_3  acint17  // Actual interaction activity #17
rename act_18_3  acint18  // Actual interaction activity #18
rename act_19_3  acint19  // Actual interaction activity #19
rename act_20_3  acint20  // Actual interaction activity #20




// #4 Activity Start Time (acstt**)
rename act_1_2_1   acstt01  // Activity start time for activity #1
rename act_2_2_1   acstt02  // Activity start time for activity #2
rename act_3_2_1   acstt03  // Activity start time for activity #3
rename act_4_2_1   acstt04  // Activity start time for activity #4
rename act_5_2_1   acstt05  // Activity start time for activity #5
rename act_6_2_1   acstt06  // Activity start time for activity #6
rename act_7_2_1   acstt07  // Activity start time for activity #7
rename act_8_2_1   acstt08  // Activity start time for activity #8
rename act_9_2_1   acstt09  // Activity start time for activity #9
rename act_10_2_1  acstt10  // Activity start time for activity #10
rename act_11_2_1  acstt11  // Activity start time for activity #11
rename act_12_2_1  acstt12  // Activity start time for activity #12
rename act_13_2_1  acstt13  // Activity start time for activity #13
rename act_14_2_1  acstt14  // Activity start time for activity #14
rename act_15_2_1  acstt15  // Activity start time for activity #15
rename act_16_2_1  acstt16  // Activity start time for activity #16
rename act_17_2_1  acstt17  // Activity start time for activity #17
rename act_18_2_1  acstt18  // Activity start time for activity #18
rename act_19_2_1  acstt19  // Activity start time for activity #19
rename act_20_2_1  acstt20  // Activity start time for activity #20




// #5 Content Producers
rename act_1_4   acprd01  // Content producers for activity #1
rename act_2_4   acprd02  // Content producers for activity #2
rename act_3_4   acprd03  // Content producers for activity #3
rename act_4_4   acprd04  // Content producers for activity #4
rename act_5_4   acprd05  // Content producers for activity #5
rename act_6_4   acprd06  // Content producers for activity #6
rename act_7_4   acprd07  // Content producers for activity #7
rename act_8_4   acprd08  // Content producers for activity #8
rename act_9_4   acprd09  // Content producers for activity #9
rename act_10_4  acprd10  // Content producers for activity #10
rename act_11_4  acprd11  // Content producers for activity #11
rename act_12_4  acprd12  // Content producers for activity #12
rename act_13_4  acprd13  // Content producers for activity #13
rename act_14_4  acprd14  // Content producers for activity #14
rename act_15_4  acprd15  // Content producers for activity #15
rename act_16_4  acprd16  // Content producers for activity #16
rename act_17_4  acprd17  // Content producers for activity #17
rename act_18_4  acprd18  // Content producers for activity #18
rename act_19_4  acprd19  // Content producers for activity #19
rename act_20_4  acprd20  // Content producers for activity #20



// #6 Content Consumers
rename act_1_5   accns01  // Content consumers for activity #1
rename act_2_5   accns02  // Content consumers for activity #2
rename act_3_5   accns03  // Content consumers for activity #3
rename act_4_5   accns04  // Content consumers for activity #4
rename act_5_5   accns05  // Content consumers for activity #5
rename act_6_5   accns06  // Content consumers for activity #6
rename act_7_5   accns07  // Content consumers for activity #7
rename act_8_5   accns08  // Content consumers for activity #8
rename act_9_5   accns09  // Content consumers for activity #9
rename act_10_5  accns10  // Content consumers for activity #10
rename act_11_5  accns11  // Content consumers for activity #11
rename act_12_5  accns12  // Content consumers for activity #12
rename act_13_5  accns13  // Content consumers for activity #13
rename act_14_5  accns14  // Content consumers for activity #14
rename act_15_5  accns15  // Content consumers for activity #15
rename act_16_5  accns16  // Content consumers for activity #16
rename act_17_5  accns17  // Content consumers for activity #17
rename act_18_5  accns18  // Content consumers for activity #18
rename act_19_5  accns19  // Content consumers for activity #19
rename act_20_5  accns20  // Content consumers for activity #20



// #7 Ever Awkward
rename act_1_6    acawk01  // Ever awkward during activity #1
rename act_2_6    acawk02  // Ever awkward during activity #2
rename act_3_6    acawk03  // Ever awkward during activity #3
rename act_4_6    acawk04  // Ever awkward during activity #4
rename act_5_6    acawk05  // Ever awkward during activity #5
rename act_6_6    acawk06  // Ever awkward during activity #6
rename act_7_6    acawk07  // Ever awkward during activity #7
rename act_8_6    acawk08  // Ever awkward during activity #8
rename act_9_6    acawk09  // Ever awkward during activity #9
rename act_10_6   acawk10  // Ever awkward during activity #10
rename act_11_6   acawk11  // Ever awkward during activity #11
rename act_12_6   acawk12  // Ever awkward during activity #12
rename act_13_6   acawk13  // Ever awkward during activity #13
rename act_14_6   acawk14  // Ever awkward during activity #14
rename act_15_6   acawk15  // Ever awkward during activity #15
rename act_16_6   acawk16  // Ever awkward during activity #16
rename act_17_6   acawk17  // Ever awkward during activity #17
rename act_18_6   acawk18  // Ever awkward during activity #18
rename act_19_6   acawk19  // Ever awkward during activity #19
rename act_20_6   acawk20  // Ever awkward during activity #20



// #8 Activity End Time
rename act_1_7_1  acend01  // Activity end time for activity #1
rename act_2_7_1  acend02  // Activity end time for activity #2
rename act_3_7_1  acend03  // Activity end time for activity #3
rename act_4_7_1  acend04  // Activity end time for activity #4
rename act_5_7_1  acend05  // Activity end time for activity #5
rename act_6_7_1  acend06  // Activity end time for activity #6
rename act_7_7_1  acend07  // Activity end time for activity #7
rename act_8_7_1  acend08  // Activity end time for activity #8
rename act_9_7_1  acend09  // Activity end time for activity #9
rename act_10_7_1 acend10  // Activity end time for activity #10
rename act_11_7_1 acend11  // Activity end time for activity #11
rename act_12_7_1 acend12  // Activity end time for activity #12
rename act_13_7_1 acend13  // Activity end time for activity #13
rename act_14_7_1 acend14  // Activity end time for activity #14
rename act_15_7_1 acend15  // Activity end time for activity #15
rename act_16_7_1 acend16  // Activity end time for activity #16
rename act_17_7_1 acend17  // Activity end time for activity #17
rename act_18_7_1 acend18  // Activity end time for activity #18
rename act_19_7_1 acend19  // Activity end time for activity #19
rename act_20_7_1 acend20  // Activity end time for activity #20

codebook actyp01-acend20, compact



// #9 more than 20 activities?
rename q219           ac20plus     // 20+ activities


// #10 Activity Goals/Objectives (acgol***)
rename goal_19        acgolpln      // Planning/strategizing for any purpose
rename goal_18        acgolgrw      // Growing the organization
rename goal_16        acgolcol      // Collaborating/connecting the organization
rename goal_13        acgolgpk      // Getting ppts to know each other
rename goal_14        acgolipa      // Informing/influencing participants
rename goal_5         acgolipu      // Informing/influencing public
rename goal_6         acgolime      // Informing/influencing media
rename goal_7         acgolidm      // Informing/influencing decision-makers
rename goal_17        acgolbrk      // Brokerage
rename goal_3         acgolrsm      // Raising money
rename goal_4         acgoldsm      // Distributing money externally
rename goal_2         acgolsrp      // Serving the public/community
rename goal_8         acgolrcm      // Recognizing members/participants
rename goal_9         acgolrco      // Recognizing the organization
rename goal_10        acgolrct      // Recognizing outsiders
rename goal_11        acgolrch      // Recognizing a holiday/cultural tradition
rename goal_1         acgolicb      // Other internal capacity-building
rename goal_12        acgoloth      // Other
rename goal_12_text   acgolott      // Other - Text



// #11 Initiation & Training – Who Was Trained
rename tr_who_0       actrnnon   // None
rename tr_who_1       actrnnsf   // Non-staff participants
rename tr_who_2       actrnstf   // Staff
rename tr_who_3       actrnpub   // Public



// #12 Initiation & Training – Which Non-Staff Participants
rename tr_m_new       actrnwhn   // Which non-staff participants were trained 



// #13 Initiation & Training – What Non-Staff Were Taught
rename tr_m_1         actrnadm   // Administrative Skills
rename tr_m_2         actrnfoc   // Focal Content
rename tr_m_3         actrnorh   // Organization History
rename tr_m_4         actrnorr   // Org Rules & Practices
rename tr_m_5         actrnpol   // Political Voice Skills
rename tr_m_6         actrnled   // Org Leadership Skills
rename tr_m_7         actrnfld   // Field History



// #14 Initiation & Training – Form of Non-Staff Training
rename tr_mf_1        actrnrit   // Ritual
rename tr_mf_2        actrnobs   // Observe
rename tr_mf_3        actrnslf   // Self-Guided
rename tr_mf_4        actrnlec   // Lecture/Class
rename tr_mf_5        actrndem   // Demonstrate
rename tr_mf_6        actrnoth   // Other
rename tr_mf_6_text   actrntxt   // Other - Text



// #15 Initiation & Training – What Staff Were Taught
rename tr_s_1         actrsadm   // Admin Skills
rename tr_s_2         actrsfoc   // Focal Content
rename tr_s_3         actrsorh   // Org History
rename tr_s_4         actrsorr   // Org Rules & Practices
rename tr_s_5         actrspol   // Political Voice Skills
rename tr_s_6         actrsled   // Org Leadership Skills
rename tr_s_7         actrsfld   // Field History



// #16 Initiation & Training – Form of Staff Training
rename tr_sf_1        actrsrit   // Ritual
rename tr_sf_2        actrsobs   // Observe
rename tr_sf_3        actrsslf   // Self-Guided
rename tr_sf_4        actrslec   // Lecture/Class
rename tr_sf_5        actrsdem   // Demonstrate
rename tr_sf_6        actrsoth   // Other
rename tr_sf_6_text   actrstxt   // Other - Text



*describe Activities variables, new names
codebook actyp01-actrstxt, compact


// #17 Program Wrap Up (Save and Exit)
quietly compress
datasignature set, reset

describe, short

notes: oce-sso-bloom-20241105-data06a.dta created by akp \ Reorders and /// 
       renames Activities section variables.

save oce-sso-bloom-20241105-data06a.dta, replace

clear
log close
exit



