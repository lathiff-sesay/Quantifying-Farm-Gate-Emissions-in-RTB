// Import Main_Data 


encode rtb, gen(rtb1)
xtset rtb1 year

// Logarithmic transformation
generate lncrops=ln(crops )
generate lnlivestock =ln(livestock )
generate lnforestry =ln(forestry )
generate lnfertilizer =ln(fertilizer )
generate lnemissions =ln(emissions )
generate lnirrigation =ln(irrigation )
generate lnfemale=ln(female )

// Trend

twoway (lfitci lnemissions lncrops , bcolor(stone)) (scatter lnemissions lncrops), saving(emiss_crops.gph, replace)
twoway (lfitci lnemissions lnlivestock , bcolor(stone)) (scatter lnemissions lnlivestock), saving(emiss_livestock.gph, replace)
twoway (lfitci lnemissions lnforestry , bcolor(stone)) (scatter lnemissions lnforestry), saving(emiss_forestry.gph, replace)
twoway (lfitci lnemissions lnfertilizer , bcolor(stone)) (scatter lnemissions lnfertilizer), saving(emiss_fertilizer.gph, replace)
twoway (lfitci lnemissions lnirrigation , bcolor(stone)) (scatter lnemissions lnirrigation), saving(emiss_irrigation.gph, replace)
twoway (lfitci lnemissions lnfemale , bcolor(stone)) (scatter lnemissions lnfemale), saving(emiss_female.gph, replace)
graph combine emiss_crops.gph emiss_livestock.gph emiss_forestry.gph emiss_fertilizer.gph emiss_irrigation.gph emiss_female.gph, imargin(small) title("Emissions Drivers")


// Summary statistics

summarize emissions crops livestock forestry fertilizer irrigation female


// Variance inflation factor

reg lnemissions lncrops lnforestry lnlivestock lnirrigation lnfertilizer lnfemale

estat vif


// cross sectional dependence tests
xtcse2 lnemissions lncrops lnlivestock lnforestry lnirrigation lnfertilizer lnfemale


//Stationarity test Second- generation unit root test (PESCADF)

pescadf lnemissions, lags(1) nodemean
pescadf d.lnemissions, lags(1) nodemean
pescadf lnemissions, lags(1) nodemean trend
pescadf d.lnemissions, lags(1) nodemean trend

pescadf lncrops, lags(1) nodemean
pescadf d.lncrops, lags(1) nodemean
pescadf lncrops, lags(1) nodemean trend
pescadf d.lncrops, lags(1) nodemean trend

pescadf lnlivestock, lags(1) nodemean
pescadf d.lnlivestock, lags(1) nodemean
pescadf lnlivestock, lags(1) nodemean trend
pescadf d.lnlivestock, lags(1) nodemean trend

pescadf lnforestry, lags(1) nodemean
pescadf d.lnforestry, lags(1) nodemean
pescadf lnforestry, lags(1) nodemean trend
pescadf d.lnforestry, lags(1) nodemean trend

pescadf lnfemale, lags(1) nodemean
pescadf d.lnfemale, lags(1) nodemean
pescadf lnfemale, lags(1) nodemean trend
pescadf d.lnfemale, lags(1) nodemean trend

pescadf lnirrigation, lags(1) nodemean
pescadf d.lnirrigation, lags(1) nodemean
pescadf lnirrigation, lags(1) nodemean trend
pescadf d.lnirrigation, lags(1) nodemean trend

pescadf lnfertilizer, lags(1) nodemean
pescadf d.lnfertilizer, lags(1) nodemean
pescadf lnfertilizer, lags(1) nodemean trend
pescadf d.lnfertilizer, lags(1) nodemean trend


//Stationarity test Second- generation unit root test (CIPS)

xtcips lnemissions, bglag(2) maxlags(2)
xtcips d.lnemissions, bglag(2) maxlags(2)
xtcips lnemissions, bglag(2) maxlags(2) trend
xtcips d.lnemissions, bglag(2) maxlags(2) trend


xtcips lncrops, bglag(2) maxlags(2)
xtcips d.lncrops, bglag(2) maxlags(2)
xtcips lncrops, bglag(2) maxlags(2) trend
xtcips d.lncrops, bglag(2) maxlags(2) trend

xtcips lnlivestock, bglag(2) maxlags(2)
xtcips d.lnlivestock, bglag(2) maxlags(2)
xtcips lnlivestock, bglag(2) maxlags(2) trend
xtcips d.lnlivestock, bglag(2) maxlags(2) trend

xtcips lnforestry, bglag(2) maxlags(2)
xtcips d.lnforestry, bglag(2) maxlags(2)
xtcips lnforestry, bglag(2) maxlags(2) trend
xtcips d.lnforestry, bglag(2) maxlags(2) trend

xtcips lnfemale, bglag(2) maxlags(2)
xtcips d.lnfemale, bglag(2) maxlags(2)
xtcips lnfemale, bglag(2) maxlags(2) trend
xtcips d.lnfemale, bglag(2) maxlags(2) trend

xtcips lnirrigation, bglag(2) maxlags(2)
xtcips d.lnirrigation, bglag(2) maxlags(2)
xtcips lnirrigation, bglag(2) maxlags(2) trend
xtcips d.lnirrigation, bglag(2) maxlags(2) trend

xtcips lnfertilizer, bglag(2) maxlags(2)
xtcips d.lnfertilizer, bglag(2) maxlags(2)
xtcips lnfertilizer, bglag(2) maxlags(2) trend
xtcips d.lnfertilizer, bglag(2) maxlags(2) trend


// Slope heterogeneity test
xthst d.lnemissions L.d.lnemissions lncrops lnlivestock lnforestry lnirrigation lnfemale lnfertilizer


// Test for structural breaks

gen D_L_lncrops = D.L.lncrops
egen csa_D_L_lncrops = mean(D_L_lncrops), by( year )
gen D_L_lnlivestock = D.L.lnlivestock
egen csa_D_L_lnlivestock = mean(D_L_lnlivestock), by( year )
gen D_L_lnforestry = D.L.lnforestry
egen csa_D_L_lnforestry = mean(D_L_lnforestry), by( year )
gen D_L_lnfemale = D.L.lnfemale
egen csa_D_L_lnfemale = mean(D_L_lnfemale), by( year )
gen D_L_lnirrigation = D.L.lnirrigation
egen csa_D_L_lnirrigation = mean(D_L_lnirrigation), by( year )

xtbreak d.lnemissions d.L(1/1).lncrops lnlivestock lnforestry, csa( D_L_lncrops D_L_lnlivestock D_L_lnforestry) vce(wpn) trim(0.25) skiph2


// Generate dummy for breaks

gen D = (year >= 1999)

gen D1 = (year >= 2007)

gen D2 = (year >= 2015)


// Estimate the short and long run model for dynamic panel using CS-ARDL estimation technique


xtdcce2 lnemissions lncrops lnlivestock lnforestry lnirrigation lnfertilizer lnfemale, lr(l.lnemissions lncrops lnlivestock lnforestry lnirrigation lnfertilizer lnfemale) lr_options(ardl) cr( lnemissions lncrops lnlivestock lnforestry lnirrigation lnfertilizer lnfemale) cr_lags(0)

est store emissions_without_breaks


xtdcce2 lnemissions lncrops lnlivestock lnforestry lnirrigation lnfertilizer lnfemale D D1 D2, lr(l.lnemissions lncrops lnlivestock lnforestry lnirrigation lnfertilizer lnfemale) lr_options(ardl) cr( lnemissions lncrops lnlivestock lnforestry lnirrigation lnfertilizer lnfemale) cr_lags(0)

est store emissions_with_breaks


est tab emissions_without_breaks emissions_with_breaks, stats(aic sic) star


// Robustness check- common correlated effects mean group (CCEMG)
xtmg lnemissions lncrops lnlivestock lnforestry lnirrigation lnfertilizer lnfemale, cce robust


//Panel granger causality test

// Import D-H data from excel

// Note: Since D-H causality test required balanced panel. five years moving average was used to fill the missing values for the fertilizer variable. Moreover, Angola, Burundi, and Comoros were drop from the sample because of limited within variation in these panels.

// Data declaration
encode rtb, gen(rtb1)
xtset rtb1 year


// Logarithmic transformation
generate lncrops=ln(crops )
generate lnlivestock =ln(livestock )
generate lnforestry =ln(forestry )
generate lnfertilizer =ln(fertilizer )
generate lnemissions =ln(emissions )
generate lnirrigation =ln(irrigation )
generate lnfemale=ln(female )

xtgcause lnemissions lnfemale, lag(1)
xtgcause lnfemale lnemissions, lag(1)

xtgcause emissions crops, lag(1)
xtgcause crops emissions, lag(1)

xtgcause emissions livestock, lag(1)
xtgcause livestock emissions, lag(1)

xtgcause emissions forestry, lag(1)
xtgcause forestry emissions, lag(1)

xtgcause lnemissions lnirrigation, lag(1)
xtgcause lnirrigation lnemissions, lag(1)

xtgcause lnemissions lnfertilizer, lag(1)
xtgcause lnfertilizer lnemissions, lag(1)






