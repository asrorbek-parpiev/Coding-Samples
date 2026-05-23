
capture log close
log using oce-sso-bloom-20241105-data06c-activities-casefix, replace text

//  program:    oce-sso-bloom-20241105-data06c-activities-casefix.do
//  task:       Casefixes for Activities (Time standardization: HH.MM am/pm).
//  project:    OCE Bloomington
//  author:     akp
//  date:       started: 2025-08-10 | last revised: 2025-08-10


* NOTE: Some time values remain in bare HH.MM format without am/pm.
* These are intentionally left unchanged because original data did not
* specify whether they are AM or PM.


//  #0 Program Setup
version 18.0
clear all
set linesize 80
macro drop _all
set logtype text

use oce-sso-bloom-20241105-data06b.dta, clear


* check data signature, should match known value:
* 687:1495(35587):3561007749:2796917889   
datasignature

describe, short

local tag "oce-sso-bloom-20241105-data06c-activities-casefix.do amr 2025-08-10"



// #1 Changing acstt*** (start time) format to HH.MM am/pm
codebook acstt01-acstt20, compact
tab	acstt01, missing


foreach x of numlist 1/20 {
    local a : display %02.0f `x'    
    replace acstt`a' = strtrim(acstt`a')
    replace acstt`a' = lower(acstt`a')    
    replace acstt`a' = subinstr(acstt`a', ":", ".", .)  
    replace acstt`a' = "0" + acstt`a' if regexm(acstt`a', "^[1-9]\.")  
    replace acstt`a' = regexr(acstt`a', "\s+am$", "am")
    replace acstt`a' = regexr(acstt`a', "\s+pm$", "pm")  
    replace acstt`a' = regexr(acstt`a', "am$", " am") if /// 
	    regexm(acstt`a', "[0-9]am$")
    replace acstt`a' = regexr(acstt`a', "pm$", " pm") if ///
	    regexm(acstt`a', "[0-9]pm$")   
    replace acstt`a' = regexr(acstt`a', "a\s*\.?\s*m\.?$", "am") ///
        if regexm(acstt`a', "a\s*\.?\s*m\.?$")
    replace acstt`a' = regexr(acstt`a', "p\s*\.?\s*m\.?$", "pm") ///
        if regexm(acstt`a', "p\s*\.?\s*m\.?$")
    replace acstt`a' = ".d" if !regexm(acstt`a', "[0-9]") & ///
        regexm(acstt`a', /// 
		"^(dk|idk|d/k|don'?t know|dont know|do not know|n/?a|na|none)$")
}


foreach x of numlist 01/20 {
    local a : display %02.0f `x'
    display "---- Checking acstt`a' ----"
    list acstt`a' if ///
        !regexm(acstt`a', "^(0[1-9]|1[0-2])\.[0-5][0-9]\s(am|pm)$") & ///
        acstt`a' != ".d" & ///
		acstt`a' != ".r" & ///
		acstt`a' != ".n" & ///
        !regexm(acstt`a', "^(0[1-9]|1[0-2])\.[0-5][0-9]$")
}	


replace acstt01 = "05.31 pm" if acstt01 == "05..31 pm"
replace acstt01 = "07.02 am" if acstt01 == "07.02 amm"
replace acstt01 = ".d"       if regexm(lower(acstt01), "dk")

replace acstt02 = "08.20 pm" if acstt02 == "08.20ppm"
replace acstt02 = "09.37 am" if acstt02 == "09.37mam"
replace acstt02 = "10.00"    if acstt02 == "10"

replace acstt03 = "12.00 pm" if lower(acstt03) == "12 noon"

replace acstt04 = "05.00"    if acstt04 == "5"
replace acstt04 = "08.20 am" if acstt04 == "08. 20 am"

replace acstt06 = "08.00"    if acstt06 == "8"

replace acstt08 = "12.00 pm" if acstt08 == "12 pm"


foreach x of numlist 01/20 {
    local a : display %02.0f `x'
    display "---- Checking acstt`a' ----"
    list acstt`a' if ///
        !regexm(acstt`a', "^(0[1-9]|1[0-2])\.[0-5][0-9]\s(am|pm)$") & ///
        acstt`a' != ".d" & ///
		acstt`a' != ".r" & ///
		acstt`a' != ".n" & ///
        !regexm(acstt`a', "^(0[1-9]|1[0-2])\.[0-5][0-9]$")
}	



// #2 Changing acend*** (end time) format to HH.MM am/pm
codebook acend01-acend20, compact
tab	acend01, missing


foreach x of numlist 1/20 {
    local a : display %02.0f `x'    
    replace acend`a' = strtrim(acend`a')
    replace acend`a' = lower(acend`a')    
    replace acend`a' = subinstr(acend`a', ":", ".", .)  
    replace acend`a' = "0" + acend`a' if regexm(acend`a', "^[1-9]\.")  
    replace acend`a' = regexr(acend`a', "\s+am$", "am")
    replace acend`a' = regexr(acend`a', "\s+pm$", "pm")  
    replace acend`a' = regexr(acend`a', "am$", " am") if /// 
	    regexm(acend`a', "[0-9]am$")
    replace acend`a' = regexr(acend`a', "pm$", " pm") if ///
	    regexm(acend`a', "[0-9]pm$")   
    replace acend`a' = regexr(acend`a', "a\s*\.?\s*m\.?$", "am") ///
        if regexm(acend`a', "a\s*\.?\s*m\.?$")
    replace acend`a' = regexr(acend`a', "p\s*\.?\s*m\.?$", "pm") ///
        if regexm(acend`a', "p\s*\.?\s*m\.?$")
    replace acend`a' = ".d" if !regexm(acend`a', "[0-9]") & ///
        regexm(acend`a', ///
		"^(dk|idk|d/k|don'?t know|dont know|do not know|n/?a|na|none)$")
}


foreach x of numlist 01/20 {
    local a : display %02.0f `x'
    display "---- Checking acend`a' ----"
    list acend`a' if ///
        !regexm(acend`a', "^(0[1-9]|1[0-2])\.[0-5][0-9]\s(am|pm)$") & ///
        acend`a' != ".d" & ///
		acstt`a' != ".r" & ///
		acstt`a' != ".n" & ///
        !regexm(acend`a', "^(0[1-9]|1[0-2])\.[0-5][0-9]$") & ///
        !missing(acend`a')
}


replace acend01 = "07.00 pm" if acend01 == "07.00m"
replace acend01 = "08.43 am" if acend01 == "08.43 qm"

replace acend02 = "12.00 pm" if lower(acend02) == "12 noon"
replace acend02 = "12.20 pm" if acend02 == "12. 20 pm"

replace acend03 = "07.00 pm" if acend03 == "07.00p,"

replace acend04 = "11.00"    if acend04 == "11.0"
replace acend04 = "12.23 pm" if acend04 == "12.23 om"





foreach x of numlist 01/20 {
    local a : display %02.0f `x'
    display "---- Checking acend`a' ----"
    list acend`a' if ///
        !regexm(acend`a', "^(0[1-9]|1[0-2])\.[0-5][0-9]\s(am|pm)$") & ///
        acend`a' != ".d" & ///
		acstt`a' != ".r" & ///
		acstt`a' != ".n" & ///
        !regexm(acend`a', "^(0[1-9]|1[0-2])\.[0-5][0-9]$") & ///
        !missing(acend`a')
}



codebook acstt01-acstt20, compact
tab	acstt01, missing










// Adding " am"/" pm" to acstt** and acend** variables automatically based on tctimssst and tctimset variables

gen byte sst_am = regexm(lower(tctimsst), "\sam$")
gen byte set_am = regexm(lower(tctimset), "\sam$")
gen byte agree_am = (sst_am == 1 & set_am == 1)

gen byte sst_pm = regexm(lower(tctimsst), "\spm$")
gen byte set_pm = regexm(lower(tctimset), "\spm$")
gen byte agree_pm = (sst_pm == 1 & set_pm == 1)

* Step 2: Add " am"/" pm" to acstt** and acend** based on agreement
foreach prefix in acstt acend {
    forvalues i = 1/20 {
        local ii : display %02.0f `i'

        quietly {
            replace `prefix'`ii' = strtrim(lower(`prefix'`ii')) ///
                if !missing(`prefix'`ii') & ///
                   !inlist(`prefix'`ii', ".d", ".r", ".n") & ///
                   !regexm(`prefix'`ii', "\s(am|pm)$")

            * Add " am" only if not extended missing and doesn't already have am/pm
            replace `prefix'`ii' = `prefix'`ii' + " am" ///
                if !missing(`prefix'`ii') & ///
                   !inlist(`prefix'`ii', ".d", ".r", ".n") & ///
                   !regexm(`prefix'`ii', "\s(am|pm)$") & agree_am

            * Add " pm" only if not extended missing and doesn't already have am/pm
            replace `prefix'`ii' = `prefix'`ii' + " pm" ///
                if !missing(`prefix'`ii') & ///
                   !inlist(`prefix'`ii', ".d", ".r", ".n") & ///
                   !regexm(`prefix'`ii', "\s(am|pm)$") & agree_pm
        }
    }
}

* Step 3: Audit remaining  HH.MM values
foreach prefix in acstt acend {
    display "---- Remaining bare HH.MM in `prefix'** (no safe assignment) ----"
    forvalues i = 1/20 {
        local ii : display %02.0f `i'
        list `prefix'`ii' if !missing(`prefix'`ii') & ///
            !inlist(`prefix'`ii', ".d", ".r", ".n") & ///
            !regexm(lower(`prefix'`ii'), "\s(am|pm)$")
    }
}


tab acstt01, missing










// #3 Program Wrap Up (Save and Exit)

quietly compress
datasignature set, reset

describe, short

notes: oce-sso-bloom-20241105-data06c.dta created by `tag' \ Makes ///
       casefixes to standardize times.

save oce-sso-bloom-20241105-data06c, replace

clear

log close
exit
