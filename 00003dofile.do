*load data
use "usa_00003.dta"

*clean
replace chborn = . if chborn == 0
replace empstat = . if empstat == 0
replace disabwrk = . if disabwrk == 0
replace ftotinc = . if ftotinc == 9999999
drop if age < 18

drop if sex == 1

*define range of children ever born
drop if inlist(chborn, 8, 9, 10, 11, 12, 13)

*generate dummy variables
gen age2 = age^2
gen urban_val = (urban == 2)
gen ever_married = (marst == 1 | marst == 2 | marst == 3 | marst == 4 | marst == 5)
gen white = (race == 1)
gen employed = (empstat == 1)
drop if disabwrk == .
gen disability = (disabwrk == 2 | disabwrk == 3)

*generate an empty dummy educ_group
gen educ_group = .
* below average
replace educ_group = 1 if inlist(educd, 2, 11, 12, 13, 20, 30, 40, 50, 61)
* average
replace educ_group = 2 if educd == 62
* above average
replace educ_group = 3 if inlist(educd, 71, 82, 83, 101, 114, 115, 116)
*generate them
gen educ_below_avg = (educ_group == 1)
gen educ_avg = (educ_group == 2)
gen educ_above_avg = (educ_group == 3)

*generating dummies for below median, median, and above median income
gen log_income = .
replace log_income = log(ftotinc) if ftotinc > 0
summarize log_income, detail
quietly summarize log_income, detail

gen below_median_income = (log_income < 10.35812)
gen median_income_dummy = (log_income == 10.37)
gen above_median_income = (log_income > 10.41628)

*demean age
summarize age
summarize age, detail
quietly summarize age, detail
gen age_demeaned = age - 33
gen age2_demeaned = age_demeaned^2

*Assumption Testing*

*check assumption 3
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned, robust
vif
*check assumption 5
*--Breuch-Pagan Test
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned
predict uh, resid
gen uhsq = uh^2
reg uhsq educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned
*--White Test
*run the regression and save the residuals
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned
predict residuals, residuals
*square the residuals
gen uhsq2 = residuals^2
*create squares of the explanatory variables
gen educ_below_avg_sq = educ_below_avg^2
gen educ_above_avg_sq = educ_above_avg^2
gen below_median_income_sq = below_median_income^2
gen above_median_income_sq = above_median_income^2
gen urban_val_sq = urban_val^2
gen ever_married_sq = ever_married^2
gen white_sq = white^2
gen employed_sq = employed^2
gen disability_sq = disability^2
gen famsize_sq = famsize^2
gen age_demeaned_sq = age_demeaned^2
gen age2_demeaned_sq = age2_demeaned^2
*create interaction terms for the explanatory variables
gen educ_below_avg_x_above_avg = educ_below_avg * educ_above_avg
gen educ_below_avg_x_below_inc = educ_below_avg * below_median_income
gen educ_below_avg_x_above_inc = educ_below_avg * above_median_income
gen educ_below_avg_x_urban = educ_below_avg * urban_val
gen educ_below_avg_x_evermar = educ_below_avg * ever_married
gen educ_below_avg_x_white = educ_below_avg * white
gen educ_below_avg_x_empl = educ_below_avg * employed
gen educ_below_avg_x_disab = educ_below_avg * disability
gen educ_below_avg_x_famsize = educ_below_avg * famsize
gen educ_below_avg_x_age1 = educ_below_avg * age_demeaned
gen educ_below_avg_x_age2 = educ_below_avg * age2_demeaned

gen educ_above_avg_x_below_inc = educ_above_avg * below_median_income
gen educ_above_avg_x_above_inc = educ_above_avg * above_median_income
gen educ_above_avg_x_urban = educ_above_avg * urban_val
gen educ_above_avg_x_evermar = educ_above_avg * ever_married
gen educ_above_avg_x_white = educ_above_avg * white
gen educ_above_avg_x_empl = educ_above_avg * employed
gen educ_above_avg_x_disab = educ_above_avg * disability
gen educ_above_avg_x_famsize = educ_above_avg * famsize
gen educ_above_avg_x_age1 = educ_above_avg * age_demeaned
gen educ_above_avg_x_age2 = educ_above_avg * age2_demeaned

gen below_inc_x_urban = below_median_income * urban_val
gen below_inc_x_evermar = below_median_income * ever_married
gen below_inc_x_white = below_median_income * white
gen below_inc_x_empl = below_median_income * employed
gen below_inc_x_disab = below_median_income * disability
gen below_inc_x_famsize = below_median_income * famsize
gen below_inc_x_age1 = below_median_income * age_demeaned
gen below_inc_x_age2 = below_median_income * age2_demeaned

gen above_inc_x_urban = above_median_income * urban_val
gen above_inc_x_evermar = above_median_income * ever_married
gen above_inc_x_white = above_median_income * white
gen above_inc_x_empl = above_median_income * employed
gen above_inc_x_disab = above_median_income * disability
gen above_inc_x_famsize = above_median_income * famsize
gen above_inc_x_age1 = above_median_income * age_demeaned
gen above_inc_x_age2 = above_median_income * age2_demeaned

gen urban_x_evermar = urban_val * ever_married
gen urban_x_white = urban_val * white
gen urban_x_empl = urban_val * employed
gen urban_x_disab = urban_val * disability
gen urban_x_famsize = urban_val * famsize
gen urban_x_age1 = urban_val * age_demeaned
gen urban_x_age2 = urban_val * age2_demeaned

gen evermar_x_white = ever_married * white
gen evermar_x_empl = ever_married * employed
gen evermar_x_disab = ever_married * disability
gen evermar_x_famsize = ever_married * famsize
gen evermar_x_age1 = ever_married * age_demeaned
gen evermar_x_age2 = ever_married * age2_demeaned

gen white_x_empl = white * employed
gen white_x_disab = white * disability
gen white_x_famsize = white * famsize
gen white_x_age1 = white * age_demeaned
gen white_x_age2 = white * age2_demeaned

gen empl_x_disab = employed * disability
gen empl_x_famsize = employed * famsize
gen empl_x_age1 = employed * age_demeaned
gen empl_x_age2 = employed * age2_demeaned

gen disab_x_famsize = disability * famsize
gen disab_x_age1 = disability * age_demeaned
gen disab_x_age2 = disability * age2_demeaned

gen famsize_x_age1 = famsize * age_demeaned
gen famsize_x_age2 = famsize * age2_demeaned

gen age1_x_age2 = age_demeaned * age2_demeaned

* run the regression uhsq2 on explanatory variables, their squares and their interaction terms
reg uhsq2 educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned educ_below_avg_sq educ_above_avg_sq below_median_income_sq above_median_income_sq urban_val_sq ever_married_sq white_sq employed_sq disability_sq famsize_sq age_demeaned_sq age2_demeaned_sq educ_below_avg_x_above_avg educ_below_avg_x_below_inc educ_below_avg_x_above_inc educ_below_avg_x_urban educ_below_avg_x_evermar educ_below_avg_x_white educ_below_avg_x_empl educ_below_avg_x_disab educ_below_avg_x_famsize educ_below_avg_x_age1 educ_below_avg_x_age2 educ_above_avg_x_below_inc educ_above_avg_x_above_inc educ_above_avg_x_urban educ_above_avg_x_evermar educ_above_avg_x_white educ_above_avg_x_empl educ_above_avg_x_disab educ_above_avg_x_famsize educ_above_avg_x_age1 educ_above_avg_x_age2 below_inc_x_urban below_inc_x_evermar below_inc_x_white below_inc_x_empl below_inc_x_disab below_inc_x_famsize below_inc_x_age1 below_inc_x_age2 above_inc_x_urban above_inc_x_evermar above_inc_x_white above_inc_x_empl above_inc_x_disab above_inc_x_famsize above_inc_x_age1 above_inc_x_age2 urban_x_evermar urban_x_white urban_x_empl urban_x_disab urban_x_famsize urban_x_age1 urban_x_age2 evermar_x_white evermar_x_empl evermar_x_disab evermar_x_famsize evermar_x_age1 evermar_x_age2 white_x_empl white_x_disab white_x_famsize white_x_age1 white_x_age2 empl_x_disab empl_x_famsize empl_x_age1 empl_x_age2 disab_x_famsize disab_x_age1 disab_x_age2 famsize_x_age1 famsize_x_age2 age1_x_age2
*--Special White test
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned
predict y_hat, xb
predict u_hat, residuals
gen u_hat_sq = u_hat^2
gen y_hat_sq = y_hat^2 
reg u_hat_sq y_hat y_hat_sq

*Model Performance Metrics*

*-Test for H_0
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned, robust
*-Test using F-statistics
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned, robust
reg chborn below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned, robust
*-R-squared and adjusted R-squared and MSE
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned, robust
*-Coefficient variance bias, and Error Variance Bias
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned
*PI
lincom _cons + educ_below_avg *0 + educ_above_avg *1 + below_median_income *0 + above_median_income *1 + urban_val *1 + ever_married *1 + white *1 + employed *1 + disability *0 + famsize *4 + age_demeaned *33 + age2_demeaned *33
di sqrt(.003^2 + 1.213^2)
di 4.744 - 1.96*1.213
di 4.744 + 1.96*1.213
*residual analysis
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned, robust
predict chbornhat
predict uhat , resid
list chborn chbornhat uhat in 1/10
*chow test
 *SSR pooled
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white disability famsize age_demeaned age2_demeaned
 *SSR employed
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white disability famsize age_demeaned age2_demeaned if employed
  *SSR unemployed
*F-test
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white disability famsize age_demeaned age2_demeaned if ~employed
di (( 6954508.39 - (2829299.78 + 4029422.15))/(2829299.78 + 4029422.15))*((4719317 - 2*(11+1))/(11+1))
*linear probability model
gen has_child = (chborn > 1)
reg has_child educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned, robust
predict chborn_hat
gen chborn_tilde = (chborn_hat >= 0.5)
list chborn_hat chborn_tilde has_child in 421/435
tab has_child chborn_tilde
di ((691584)+(3295705))/4719317
di (1280186/4719317)*(691584/1280186) + (3439131/4719317)*(3295705/3439131)

*1 regression
reg chborn educ, robust
*2 regression
reg chborn educ_below_avg educ_above_avg, robust
*3 regression
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income,robust
*4 regression
reg chborn educ_below_avg educ_above_avg below_median_income above_median_income urban_val ever_married white employed disability famsize age_demeaned age2_demeaned, robust
