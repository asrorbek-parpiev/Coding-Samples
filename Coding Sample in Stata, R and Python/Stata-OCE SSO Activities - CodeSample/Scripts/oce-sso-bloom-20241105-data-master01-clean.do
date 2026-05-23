
capture log close master
log using oce-sso-bloom-20241105-data-master01-clean, name(master) replace text

// program:     oce-sso-bloom-20241105-data-master01-clean.do
// task:        Clean OCE-Bloomington SSO data extra from November 2024 by
//              running all do-files from importing the .csv file through
//              case fixing field notes and saving as a complete .dta file.
// project:     OCE Bloomington
// author:      mgb amr akp
// date:        Started: 2025-02-10  \ Last Updated: 2025-08-22


// #1 Import Data

do oce-sso-bloom-20241105-data00-all-import.do


// #2 Rename Vars, Add Labels/Notes, Fix Values

* Record IDs
do oce-sso-bloom-20241105-data00b-recordid-casefix.do
do oce-sso-bloom-20241105-data00c-recordid-create.do

* Convening Basics
do oce-sso-bloom-20241105-data01a-basics-varnames.do
do oce-sso-bloom-20241105-data01b-basics-labels.do

* Formats & Spaces
do oce-sso-bloom-20241105-data02a-formatspace-varnames.do
do oce-sso-bloom-20241105-data02b-formatspace-labels.do

* Space Photos
do oce-sso-bloom-20241105-data03a-photos-varnames.do
do oce-sso-bloom-20241105-data03b-photos-labels.do

* Times & Counts
do oce-sso-bloom-20241105-data04a-timecount-varnames.do
do oce-sso-bloom-20241105-data04b-timecount-labels.do
do oce-sso-bloom-20241105-data04c-timecount-casefix.do

* Procedures & Norms
do oce-sso-bloom-20241105-data05a-procnorms-varnames.do
do oce-sso-bloom-20241105-data05b-procnorms-labels.do

* Activities
do oce-sso-bloom-20241105-data06a-activities-varnames.do
do oce-sso-bloom-20241105-data06b-activities-labels.do
do oce-sso-bloom-20241105-data06c-activities-casefix.do

* Organizing & Mobilizing
do oce-sso-bloom-20241105-data07a-orgmob-varnames.do
do oce-sso-bloom-20241105-data07b-orgmob-labels.do

* Public-Sphere Discussion
do oce-sso-bloom-20241105-data08a-pubsphere-varnames.do
do oce-sso-bloom-20241105-data08b-pubsphere-labels.do

* Decision-Making
do oce-sso-bloom-20241105-data09a-decision-varnames.do
do oce-sso-bloom-20241105-data09b-decision-labels.do

* Planning & Strategizing
do oce-sso-bloom-20241105-data10a-planstrat-varnames.do
do oce-sso-bloom-20241105-data10b-planstrat-labels.do

* Leaders
do oce-sso-bloom-20241105-data11a-leaders-varnames.do
do oce-sso-bloom-20241105-data11b-leaders-labels.do

* Social Boundaries
do oce-sso-bloom-20241105-data12a-boundaries-varnames.do
do oce-sso-bloom-20241105-data12b-boundaries-labels.do

* Interaction & Interaction Styles
do oce-sso-bloom-20241105-data13a-interaction-varnames.do
do oce-sso-bloom-20241105-data13b-interaction-labels.do

* Field Notes
do oce-sso-bloom-20241105-data14a-fnotes-varnames.do
do oce-sso-bloom-20241105-data14b-fnotes-labels.do



// #3 Program Wrap Updated


log close master
exit
