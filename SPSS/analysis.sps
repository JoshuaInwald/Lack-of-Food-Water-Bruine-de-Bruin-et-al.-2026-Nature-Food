* Encoding: UTF-8.
***The World Risk Poll dataset is freely and publicly available from the Lloyd’s Register Foundation: 
    The dataset (entitled 21_wrp.sav) can be downloaded from https://storage.googleapis.com/wrp_shares/site_live/23_wrp.zip. The size of the dataset is 90,152KB.  

GET
  FILE='\\hp1.hp.usc.edu\users$\wandibdb\Documents\World Risk Poll\21_wrp.sav'.
WEIGHT OFF.
select if (year=2021).
execute.

*****PART 1: COMPUTATION OF VARIABLES*****.

*FOOD AND WATER INSECURITY: been without clean drinking water or food for more than a day
1={yes}; 2={no}; 97={does not apply}; 98={don't know}, 99={refused}.
*Recode so that 1={yes} and 0={no, does not apply, or don't know}, and 99 is treated as missing.
FREQUENCIES WP22255  WP22256.
RECODE WP22255  WP22256 (1=1) (2=0) (97=0) (98=0) (else=sysmis) INTO nocleanwater nofood.
EXECUTE.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={responded 1, 2, 97, or 98}.
RECODE WP22255  WP22256 (1=0) (2=0) (97=0) (98=0) (4=0) (else=1) INTO nocleanwater_miss nofood_miss.
EXECUTE.


*FOOD AND WATER INSECURITY COMBINED: 
1={neither water insecurity or food insecurity}, 2={both water insecurity and food insecurity}, 
3={water insecurity without food insecurity}, 4={food insecurity without water insecurity}.
if (nofood=0 and nocleanwater=0) foodwaterinsecure=1.
if (nofood=1 and nocleanwater=1) foodwaterinsecure=2.
if (nofood=0 and nocleanwater=1) foodwaterinsecure=3.
if (nofood=1 and nocleanwater=0) foodwaterinsecure=4.
execute.
*Separate dummy variable reflecting 1={neither water insecurity or food insecurity}, 0={other}.
if (nofood=0 and nocleanwater=0) neither=1.
if (nofood=1 and nocleanwater=1) neither=0.
if (nofood=0 and nocleanwater=1) neither=0.
if (nofood=1 and nocleanwater=0) neither=0.
execute.
*Separate dummy variable reflecting 1={both water insecurity and food insecurity}, 0={other}.
if (nofood=0 and nocleanwater=0) both=0.
if (nofood=1 and nocleanwater=1) both=1.
if (nofood=0 and nocleanwater=1) both=0.
if (nofood=1 and nocleanwater=0) both=0.
execute.
*Separate dummy variable reflecting 1={water insecurity without food insecurity}, 0={other}.
if (nofood=0 and nocleanwater=0) wateralone=0.
if (nofood=1 and nocleanwater=1) wateralone=0.
if (nofood=0 and nocleanwater=1) wateralone=1.
if (nofood=1 and nocleanwater=0) wateralone=0.
execute.
*Separate dummy variable reflecting 1={food insecurity without water insecurity}, 0={other}.
if (nofood=0 and nocleanwater=0) foodalone=0.
if (nofood=1 and nocleanwater=1) foodalone=0.
if (nofood=0 and nocleanwater=1) foodalone=0.
if (nofood=1 and nocleanwater=0) foodalone=1.
execute.




*EXPERIENCED HARM FROM WATER
1={yes, personally experienced}; 2={yes, know someone who has experienced}; 3={both}; 4={no}; 98={don't know}; 99={refused}.
*Recode so that 1={1 or 3} and 0={2, 4, 0r 98}, and 99 is treated as missing.
FREQUENCIES VARIABLES=WP22443
  /ORDER=ANALYSIS.
RECODE WP22443  (1=1) (2=0) (3=1) (4=0) (98=0) (ELSE=sysmis) INTO waterharm.
EXECUTE.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={responded 1, 2, 3, 4, or 98}.
RECODE WP22443  (1=0) (2=0) (3=0) (4=0) (98=0) (else=1) INTO waterharm_miss.
EXECUTE.
freq waterharm waterharm_miss.

*THREATS TO FOOD SAFETY: experienced harm from food
1={yes, personally experienced}; 2={yes, know someone who has experienced}; 3={both}; 4={no}; 98={don't know}; 99={refused}.
*Recode so that 1={1 or 3} and 0={2, 4, or 98}, and 99 is treated as missing.
FREQUENCIES VARIABLES=WP22442
  /ORDER=ANALYSIS.
RECODE WP22442  (1=1) (2=0) (3=1) (4=0) (98=0) (ELSE=sysmis) INTO foodharm.
EXECUTE.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={responded 1, 2, 3, 4, or 98}.
RECODE WP22442  (1=0) (2=0) (3=0) (4=0) (98=0) (else=1) INTO foodharm_miss.
EXECUTE.
freq foodharm foodharm_miss.

*WORRY ABOUT FOOD SAFETY: worry about harm from food
1={very worried}; 2={somewhat worried}; 3={not worried}; 98={don't know}; 99={refused}.
*Recode so that 1={1 or 2} and 0={3 or 98}, and 99 is treated as missing.
FREQUENCIES VARIABLES=WP20720
  /ORDER=ANALYSIS.
RECODE WP20720  (1=1) (2=1) (3=0) (98=0) (else=sysmis) INTO foodworry.
EXECUTE.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={responded 1, 2, 3, or 98}.
RECODE WP20720  (1=0) (2=0) (3=0) (98=0) (else=1) INTO foodworry_miss.
EXECUTE.
freq foodworry foodworry_miss.


*PARTICIPANT CHARACTERISTICS:
*QUINTILES FOR PARTICIPANT INCOME IN COUNTRY.
1={poorest 20%}; 2={second 20%}; 3={middle 20%}; 4={fourth 20%}; 5={richest 20%}.
FREQUENCIES VARIABLES=INCOME_5
  /ORDER=ANALYSIS.
*Separate dummy variable reflecting each income quintile.
if (income_5=1) incomeq1=1.
if (income_5 ne 1) incomeq1=0.
if (income_5=2) incomeq2=1.
if (income_5 ne 2) incomeq2=0.
if (income_5=3) incomeq3=1.
if (income_5 ne 3) incomeq3=0.
if (income_5=4) incomeq4=1.
if (income_5 ne 4) incomeq4=0.
if (income_5=5) incomeq5=1.
if (income_5 ne 5) incomeq5=0.
execute.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={quintile 1, 2, 3, 4, or 5}.
RECODE income_5 (1 thru 5=0) (else=1) INTO income_miss.
EXECUTE.
freq income_5 income_miss.

*FEMALE GENDER
Gender 1={Male}; 2={Female}.
*Recode so that 1={Female} and 0={Male}.
FREQUENCIES VARIABLES=GENDER
  /ORDER=ANALYSIS.
if (gender=1) female=0.
if (gender=2) female=1.
execute.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={1 or 2}.
RECODE gender (1=0) (2=0) (else=1) INTO gender_miss.
EXECUTE.
freq gender gender_miss.

*LIVING WITH CHILDREN
Childreninhousehold 1={none}; 2={one}; 3={two}; 4={three}; 5={four}; 6={five or more}; 7={dont know or refused}.
*Recode so that 1={one or more}, 0={none}. and 7 is treated as missing.
FREQUENCIES VARIABLES=CHILDRENINHOUSEHOLD
  /ORDER=ANALYSIS.
RECODE childreninhousehold (1=0) (7=SYSMIS) (else=1) INTO child.
EXECUTE.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={1 through 6}.
RECODE childreninhousehold (1=0) (2=0) (3=0) (4=0) (5=0) (6=0) (else=1) INTO child_miss.
EXECUTE.
freq child child_miss.

*HOUSEHOLD SIZE
Householdsize 1={1-2 people}; 2={3-4 people}; 3={5-9 people}; 4={10 or more people}.
*Recode so that 1={1-2 people}, 2={3-4 people}; 3={5 or more people}.
FREQUENCIES VARIABLES=HOUSEHOLDSIZE
  /ORDER=ANALYSIS.
RECODE householdsize (1=1) (2=2) (3=3) (4=3) INTO hhsize.
EXECUTE.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={1 through 4}.
RECODE householdsize (1=0) (2=0) (3=0) (4=0) (else=1) INTO hhsize_miss.
EXECUTE.
freq householdsize hhsize hhsize_miss.
*Create dummy variables for household size.
if (hhsize=1) hhsize1=1.
if (hhsize ne 1) hhsize1=0.
execute.
if (hhsize=2) hhsize2=1.
if (hhsize ne 2) hhsize2=0.
execute.
if (hhsize=3) hhsize3=1.
if (hhsize ne 3) hhsize3=0.
execute.


*RURAL
urbanicity 1={rural area or small town}; 2={large city or suburb}; 9={don't know or refused}.
*Recode so that 1={rural area or small town}; 0={large city or suburb}; and 9 is treated as missing. 
FREQUENCIES VARIABLES=URBANICITY
  /ORDER=ANALYSIS.
if (urbanicity=2) ruralWBB=0.
if (urbanicity=1) ruralWBB=1.
execute.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={1 or 2}.
RECODE urbanicity (1=0) (2=0) (else=1) INTO rural_miss.
EXECUTE.
freq urbanicity ruralwbb rural_miss.

*AGE.
*note age in years except 99=99 or older and 100=refused.
*Recode so that 100 is treated as missing. 
FREQUENCIES VARIABLES=AGE
  /ORDER=ANALYSIS.
If (age<=100) agewbb=age.
execute.
*Create dummy variable for older adults (agewbb>=65), treating 100 as missing.
if (agewbb>=65) olderadult=1.
if (agewbb<65) olderadult=0.
execute.
*Create dummy variable for adolescents (agewbb<25), treating 100 as missing.
if (agewbb<25) adolescent=1.
if (agewbb>=25) adolescent=0.
execute.
*Create dummy variable for adults (agewbb>=25 and agewbb<65), treating 100 as missing.
if (agewbb>=25 and agewbb<65) adult=1.
if (agewbb<25 or agewbb>=65) adult=0.
execute.
*create one variable reflecting three age groups.
if (adolescent=1) age3=1.
if (adult=1) age3=2.
if (olderadult=1) age3=3.
execute.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={15 through 99}.
RECODE age (15 thru 99=0) (else=1) INTO age_miss.
EXECUTE.

*EDUCATION
1={primary}; 2={secondary}; 3={tertiary}; 9={DK or refused}.
FREQUENCIES VARIABLES=EDUCATION
  /ORDER=ANALYSIS.
*Create dummy variable for college education, treating 9 as missing.
if (education=3) college=1.
If (education=1 or education=2) college=0.
execute.
*Create dummy variable for high school education, treating 9 as missing.
if (education=2) hs=1.
if (education=1 or education=3) hs=0.
execute.
*Create dummy variable for elementary school education, treating 9 as missing.
if (education=1) elementary=1.
if (education=2 or education=3) elementary=0.
execute.
RECODE education (1=1) (2=2) (3=3) INTO educationWBB.
EXECUTE.
*MISSING RESPONSES: Recode so that 1={missing response} and 0={1, 2, or 3}.
RECODE education (1=0) (2=0) (3=0) (else=1) INTO edu_miss.
EXECUTE.

*COUNTRY INCOME LEVEL.
*countryincomelevel2021 
1={low income}; 2={lower-middle income}; 3={upper-middle income}; 4={high income}; 9={not classified}.
FREQUENCIES VARIABLES=COUNTRYINCOMELEVEL2021
  /ORDER=ANALYSIS.
*Note that all 1000 participants in the non-classified category are from Venezuela (countryincomelevel2021=9),  
which was an upper-middle income country in 2020 and 2022 (countryincomelevel=3).
CROSSTABS
  /TABLES=CountryIncomeLevel2021 BY Country
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT
  /COUNT ROUND CELL.
*Recode countryincomelevel2021 so that category 9 is coded as category 3.
compute wb2021=countryincomelevel2021.
if (countryincomelevel2021=1) wb2021=1.
if (countryincomelevel2021=2) wb2021=2.
if (countryincomelevel2021=3) wb2021_3.
if (countryincomelevel2021=4) wb2021=4.
if (countryincomelevel2021=9) wb2021=3.
execute.
*Create dummy variables for each level.
if (wb2021=1) lowincomecountry=1.
if (wb2021>1) lowincomecountry=0.
if (wb2021=2) lowmidincomecountry=1.
if (wb2021<2 or wb2021>2) lowmidincomecountry=0.
if (wb2021=3) highmidincomecountry=1.
if (wb2021<3 or wb2021>3) highmidincomecountry=0.
if (wb2021=4) highincomecountry=1.
if (wb2021<4 or wb2021>4) highincomecountry=0.
execute.


*****PART 2: METHOD SECTION: MISSING RESPONSES.*****.

*TOTAL MISSING RESPONSES ACROSS MODELED VARIABLES.
if (nofood_miss=1 or  nocleanwater_miss=1 or foodharm_miss=1 or foodworry_miss=1 or income_miss=1 or gender_miss=1 or child_miss=1 or rural_miss=1 or age_miss=1 or edu_miss=1) anymiss=1.
if (nofood_miss=0 and  nocleanwater_miss=0 and foodharm_miss=0 and foodworry_miss=0 and income_miss=0 AND gender_miss=0 AND child_miss=0 AND rural_miss=0 AND age_miss=0 AND edu_miss=0) anymiss=0.
execute.
if (nofood_miss=1 or  nocleanwater_miss=1 or foodharm_miss=1 or foodworry_miss=1) mainQ_miss=1.
if (nofood_miss=0 and  nocleanwater_miss=0 and foodharm_miss=0 and foodworry_miss=0) mainQ_miss=0.
execute.

WEIGHT OFF.
freq anymiss.

WEIGHT BY PROJWT_2021.
freq anymiss.

CROSSTABS
  /TABLES=anymiss BY nofood nocleanwater foodwaterinsecure
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT COLUMN 
  /COUNT ROUND CELL.
CROSSTABS
  /TABLES=anymiss BY INCOME_5
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT COLUMN 
  /COUNT ROUND CELL.
CROSSTABS
  /TABLES=anymiss BY wb2021
  /FORMAT=AVALUE TABLES
  /CELLS=COUNT COLUMN 
  /COUNT ROUND CELL.
CROSSTABS
  /TABLES=anymiss BY globalregion
  /FORMAT=AVALUE TABLES
  /CELLS=column  /COUNT ROUND CELL.
CROSSTABS
  /TABLES=anymiss BY country
  /FORMAT=AVALUE TABLES
  /CELLS=column  /COUNT ROUND CELL.



*****PART 3: ANALYSES*****.
*Select participants only if they have no missing responses.
select if (anymiss=0).
execute.

*Turn weights off because weights will be turned on as part of the syntax for each analysis.
WEIGHT OFF.

*DOES WATER INSECURITY PREDICT FOOD INSECURITY? (TABLE 1).
*Overall analysis across 121 countries.
GENLINMIXED
  /DATA_STRUCTURE SUBJECTS=Country 
  /FIELDS TARGET=nofood TRIALS=NONE ANALYSIS_WEIGHT=PROJWT_2021 OFFSET=NONE
  /TARGET_OPTIONS DISTRIBUTION=BINOMIAL LINK=LOGIT
  /FIXED effects=  nocleanwater  elementary hs  adolescent adult  female ruralwbb child hhsize2 hhsize3 incomeq1 incomeq2 incomeq3 incomeq4 
    lowincomecountry lowmidincomecountry highmidincomecountry   USE_INTERCEPT=TRUE
  /RANDOM USE_INTERCEPT=TRUE SUBJECTS=Country COVARIANCE_TYPE=VARIANCE_COMPONENTS SOLUTION=FALSE 
  /BUILD_OPTIONS TARGET_CATEGORY_ORDER=DESCENDING INPUTS_CATEGORY_ORDER=DESCENDING 
    MAX_ITERATIONS=100 CONFIDENCE_LEVEL=95 DF_METHOD=RESIDUAL COVB=ROBUST PCONVERGE=0.000001(ABSOLUTE) 
    SCORING=0 SINGULAR=0.000000000001
  /EMMEANS_OPTIONS SCALE=ORIGINAL PADJUST=LSD.    
*Conduct the following analysis for each country income category (wb2021) and for each global region (globalregion).
GENLINMIXED
  /DATA_STRUCTURE SUBJECTS=Country 
  /FIELDS TARGET=nofood TRIALS=NONE ANALYSIS_WEIGHT=PROJWT_2021 OFFSET=NONE
  /TARGET_OPTIONS DISTRIBUTION=BINOMIAL LINK=LOGIT
  /FIXED effects=   nocleanwater  elementary hs  adolescent adult  female ruralwbb child hhsize2 hhsize3  incomeq1 incomeq2 incomeq3 incomeq4  
     USE_INTERCEPT=TRUE
  /RANDOM USE_INTERCEPT=TRUE SUBJECTS=Country COVARIANCE_TYPE=VARIANCE_COMPONENTS SOLUTION=FALSE 
  /BUILD_OPTIONS TARGET_CATEGORY_ORDER=DESCENDING INPUTS_CATEGORY_ORDER=DESCENDING 
    MAX_ITERATIONS=100 CONFIDENCE_LEVEL=95 DF_METHOD=RESIDUAL COVB=ROBUST PCONVERGE=0.000001(ABSOLUTE) 
    SCORING=0 SINGULAR=0.000000000001
  /EMMEANS_OPTIONS SCALE=ORIGINAL PADJUST=LSD.   

***DOES WATER INSECURITY PREDICT THREATS TO FOOD SAFETY AND FOOD SAFETY CONCERNS? (TABLE 2).
*Overall analyses across 121 countries.
  GENLINMIXED
  /DATA_STRUCTURE SUBJECTS=Country 
  /FIELDS TARGET=foodharm TRIALS=NONE ANALYSIS_WEIGHT=PROJWT_2021 OFFSET=NONE
  /TARGET_OPTIONS DISTRIBUTION=BINOMIAL LINK=LOGIT
  /FIXED effects=  both foodalone wateralone  elementary hs  adult adolescent adult ruralwbb child hhsize2 hhsize3  incomeq1 incomeq2 incomeq3 incomeq4 
    lowincomecountry lowmidincomecountry highmidincomecountry    USE_INTERCEPT=TRUE
  /RANDOM USE_INTERCEPT=TRUE SUBJECTS=Country COVARIANCE_TYPE=VARIANCE_COMPONENTS SOLUTION=FALSE 
  /BUILD_OPTIONS TARGET_CATEGORY_ORDER=DESCENDING INPUTS_CATEGORY_ORDER=DESCENDING 
    MAX_ITERATIONS=100 CONFIDENCE_LEVEL=95 DF_METHOD=RESIDUAL COVB=ROBUST PCONVERGE=0.000001(ABSOLUTE) 
    SCORING=0 SINGULAR=0.000000000001
  /EMMEANS_OPTIONS SCALE=ORIGINAL PADJUST=LSD.    
  GENLINMIXED
  /DATA_STRUCTURE SUBJECTS=Country 
  /FIELDS TARGET=foodworry TRIALS=NONE ANALYSIS_WEIGHT=PROJWT_2021 OFFSET=NONE
  /TARGET_OPTIONS DISTRIBUTION=BINOMIAL LINK=LOGIT
  /FIXED effects= both foodalone wateralone foodharm  elementary hs  adolescent adult female ruralwbb child hhsize2 hhsize3  incomeq1 incomeq2 incomeq3 incomeq4 
    lowincomecountry lowmidincomecountry highmidincomecountry     USE_INTERCEPT=TRUE
  /RANDOM USE_INTERCEPT=TRUE SUBJECTS=Country COVARIANCE_TYPE=VARIANCE_COMPONENTS SOLUTION=FALSE 
  /BUILD_OPTIONS TARGET_CATEGORY_ORDER=DESCENDING INPUTS_CATEGORY_ORDER=DESCENDING 
    MAX_ITERATIONS=100 CONFIDENCE_LEVEL=95 DF_METHOD=RESIDUAL COVB=ROBUST PCONVERGE=0.000001(ABSOLUTE) 
    SCORING=0 SINGULAR=0.000000000001
  /EMMEANS_OPTIONS SCALE=ORIGINAL PADJUST=LSD.    
*Conduct the following analyses for each country income category (wb2021) and for each global region (globalregion).
  GENLINMIXED
  /DATA_STRUCTURE SUBJECTS=Country 
  /FIELDS TARGET=foodharm TRIALS=NONE ANALYSIS_WEIGHT=PROJWT_2021 OFFSET=NONE
  /TARGET_OPTIONS DISTRIBUTION=BINOMIAL LINK=LOGIT
  /FIXED effects=  both foodalone wateralone  elementary hs  adolescent adult female ruralwbb child hhsize2 hhsize3  incomeq1 incomeq2 incomeq3 incomeq4 
     USE_INTERCEPT=TRUE
  /RANDOM USE_INTERCEPT=TRUE SUBJECTS=Country COVARIANCE_TYPE=VARIANCE_COMPONENTS SOLUTION=FALSE 
  /BUILD_OPTIONS TARGET_CATEGORY_ORDER=DESCENDING INPUTS_CATEGORY_ORDER=DESCENDING 
    MAX_ITERATIONS=100 CONFIDENCE_LEVEL=95 DF_METHOD=RESIDUAL COVB=ROBUST PCONVERGE=0.000001(ABSOLUTE) 
    SCORING=0 SINGULAR=0.000000000001
  /EMMEANS_OPTIONS SCALE=ORIGINAL PADJUST=LSD.    
 GENLINMIXED
  /DATA_STRUCTURE SUBJECTS=Country 
  /FIELDS TARGET=foodworry TRIALS=NONE ANALYSIS_WEIGHT=PROJWT_2021 OFFSET=NONE
  /TARGET_OPTIONS DISTRIBUTION=BINOMIAL LINK=LOGIT
  /FIXED effects= both foodalone wateralone foodharm  elementary hs  adolescent adult female ruralwbb child hhsize2 hhsize3  incomeq1 incomeq2 incomeq3 incomeq4 
    USE_INTERCEPT=TRUE
  /RANDOM USE_INTERCEPT=TRUE SUBJECTS=Country COVARIANCE_TYPE=VARIANCE_COMPONENTS SOLUTION=FALSE 
  /BUILD_OPTIONS TARGET_CATEGORY_ORDER=DESCENDING INPUTS_CATEGORY_ORDER=DESCENDING 
    MAX_ITERATIONS=100 CONFIDENCE_LEVEL=95 DF_METHOD=RESIDUAL COVB=ROBUST PCONVERGE=0.000001(ABSOLUTE) 
    SCORING=0 SINGULAR=0.000000000001
  /EMMEANS_OPTIONS SCALE=ORIGINAL PADJUST=LSD.    


*****PART 4: DESCRIPTIVE STATISTICS*****.
*weights are on.
WEIGHT BY projwt_2021.
execute.

*TABLE S2-S3.
*Compute for all countries, each country income level and global region.
descr ruralwbb incomeq1 incomeq2 incomeq3 incomeq4 incomeq5 female elementary hs college adolescent adult olderadult hhsize1 hhsize2 hhsize3 child .
descr ruralwbb incomeq1 female elementary hs college adolescent adult olderadult hhsize1 hhsize2 hhsize3 child .
freq globalregion.
freq hhsize.

*TABLE S1.
*Compute across all countries, each country income level and global region.
*foodwaterinsecure 1=none, 2=both, 3=water, 4=food.
freq foodwaterinsecure.

*FIGURE 2 AND TABLE S5.
*Compute across all countries, each country income level and global region.
crosstabs 
 /TABLES=nocleanwater by nofood 
 /STATISTICS CHISQ
  /CELLS= row 
  /COUNT ROUND CELL.

*FIGURE 3 AND TABLE S6.
*Compute across all countries, each country income level and global region.
*Reminder: foodwaterinsecure 1=none, 2=both, 3=water, 4=food.
*Comparing both vs. none.
USE ALL.
COMPUTE filter_$=(foodwaterinsecure=1 or foodwaterinsecure=2).
VARIABLE LABELS filter_$ 'foodwaterinsecure=1 or foodwaterinsecure=2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
CROSSTABS
  /TABLES=foodharm BY foodwaterinsecure 
  /statistics chisq
  /FORMAT=AVALUE TABLES
  /CELLS= col
  /COUNT ROUND CELL.
*Comparing food vs. none.
USE ALL.
COMPUTE filter_$=(foodwaterinsecure=1 or foodwaterinsecure=4).
VARIABLE LABELS filter_$ 'foodwaterinsecure=1 or foodwaterinsecure=4 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
CROSSTABS
  /TABLES=foodharm BY foodwaterinsecure 
  /statistics chisq
  /FORMAT=AVALUE TABLES
  /CELLS= col
  /COUNT ROUND CELL.
*Comparing water vs. none.
USE ALL.
COMPUTE filter_$=(foodwaterinsecure=1 or foodwaterinsecure=3).
VARIABLE LABELS filter_$ 'foodwaterinsecure=1 or foodwaterinsecure=3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
CROSSTABS
  /TABLES=foodharm BY foodwaterinsecure 
  /statistics chisq
  /FORMAT=AVALUE TABLES
  /CELLS= col
  /COUNT ROUND CELL.
*Comparing both vs. food..
USE ALL.
COMPUTE filter_$=(foodwaterinsecure=2 or foodwaterinsecure=4).
VARIABLE LABELS filter_$ 'foodwaterinsecure=2 or foodwaterinsecure=4 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
CROSSTABS
  /TABLES=foodharm BY foodwaterinsecure 
  /statistics chisq
  /FORMAT=AVALUE TABLES
  /CELLS= col
  /COUNT ROUND CELL.



*FIGURE 4 and TABLE S7.
*compute for world, for each country income category, and each global region.
*Reminder: foodwaterinsecure 1=none, 2=both, 3=water, 4=food.
*Comparing both vs. none.
USE ALL.
COMPUTE filter_$=(foodwaterinsecure=1 or foodwaterinsecure=2).
VARIABLE LABELS filter_$ 'foodwaterinsecure=1 or foodwaterinsecure=2 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
CROSSTABS
  /TABLES=foodworry BY foodwaterinsecure 
  /statistics chisq
  /FORMAT=AVALUE TABLES
  /CELLS= col
  /COUNT ROUND CELL.
*Comparing food vs. none.
USE ALL.
COMPUTE filter_$=(foodwaterinsecure=1 or foodwaterinsecure=4).
VARIABLE LABELS filter_$ 'foodwaterinsecure=1 or foodwaterinsecure=4 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
CROSSTABS
  /TABLES=foodworry BY foodwaterinsecure 
  /statistics chisq
  /FORMAT=AVALUE TABLES
  /CELLS= col
  /COUNT ROUND CELL.
*Comparing water vs. none.
USE ALL.
COMPUTE filter_$=(foodwaterinsecure=1 or foodwaterinsecure=3).
VARIABLE LABELS filter_$ 'foodwaterinsecure=1 or foodwaterinsecure=3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
CROSSTABS
  /TABLES=foodworry BY foodwaterinsecure 
  /statistics chisq
  /FORMAT=AVALUE TABLES
  /CELLS= col
  /COUNT ROUND CELL.
*Comparing both vs. food..
USE ALL.
COMPUTE filter_$=(foodwaterinsecure=2 or foodwaterinsecure=4).
VARIABLE LABELS filter_$ 'foodwaterinsecure=2 or foodwaterinsecure=4 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
CROSSTABS
  /TABLES=foodworry BY foodwaterinsecure 
  /statistics chisq
  /FORMAT=AVALUE TABLES
  /CELLS= col
  /COUNT ROUND CELL.
*Comparing both vs. water.
USE ALL.
COMPUTE filter_$=(foodwaterinsecure=2 or foodwaterinsecure=3).
VARIABLE LABELS filter_$ 'foodwaterinsecure=2 or foodwaterinsecure=3 (FILTER)'.
VALUE LABELS filter_$ 0 'Not Selected' 1 'Selected'.
FORMATS filter_$ (f1.0).
FILTER BY filter_$.
EXECUTE.
CROSSTABS
  /TABLES=foodworry BY foodwaterinsecure 
  /statistics chisq
  /FORMAT=AVALUE TABLES
  /CELLS= col
  /COUNT ROUND CELL.




*****PART 5: COUNTRY-LEVEL CORRELATIONS*****.
*Open Countrycomparisons_revision.xls' 

*Spearman rank correlation of WRP lacking food and World Bank FIES.
NONPAR CORR
  /VARIABLES=Nofood_WRP FIES_WorldBank_2021
  /PRINT=SPEARMAN TWOTAIL NOSIG FULL
  /MISSING=PAIRWISE.
*Spearman rank correlation of WRP lacking clean drinkin water and Bethancourt's 12-item and 4-item IWISE. .
NONPAR CORR
  /VARIABLES=Nowater_WRP BethancourtIWISE12 BethancourtIWISE4
  /PRINT=SPEARMAN TWOTAIL NOSIG FULL
  /MISSING=PAIRWISE.
*Spearman rank correlation of World Bank country-income level with . .
NONPAR CORR
  /VARIABLES=Countryincomecategory Economist_GFSI Safe2022 Basic2022 Limit2022 Unimpr2022 Surface2022 INFORMriskindex
  /PRINT=SPEARMAN TWOTAIL NOSIG FULL
  /MISSING=PAIRWISE.












