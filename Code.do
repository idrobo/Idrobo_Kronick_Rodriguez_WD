/***************************************************************************
* Replication Do-file
* Paper:   "On Unfounded Claims of Electoral Fraud"
* Journal: World Development
* Authors: Nicolás Idrobo, Dorothy Kronick, and Francisco Rodríguez
* September 2025
* 
* This do-file reproduces the figures and results presented in the paper.
* Please ensure that "Data.dta" is in the same directory before running.
***************************************************************************/

clear
clear all
clear matrix
cap log close
set more off

* Loading the data
use "Data.dta", clear

* Replacing missing dates by a missing value
replace trep_date_ulttrans = . if trep_missing_date_ulttrans == 1

* Sorting and generating the proportion of booths counted
sort trep_date_ulttrans
gen pcs_trans = _n / _N

* Calculating the 2019 vote margin
gen margin2019 = mshare_nbnn_so - cshare_nbnn_so
replace margin2019 = . if trep_missing_date_ulttrans == 1
replace margin2016 = . if trep_missing_date_ulttrans == 1
replace margin2019 = margin2019 * 100
replace margin2016 = margin2016 * 100

*-----------*
* Figure 4b *
*-----------*
rdplot margin2019 pcs_trans if pcs_trans >= 0.75, ///
	c(0.95) p(2) ///
	graph_options( ///
	ylab(-20(20)80, angle(0) glpattern(dot) glcolor(black%40)) ///
	xlab(,grid glpattern(dot) glcolor(black%40)) ///
	legend(off) ///
	graphregion(color(white)) ///
	xsize(7) ysize(4.7))

*-----------*
* Figure 4c *
*-----------*
rdplot margin2016 pcs_trans if pcs_trans >= 0.75, ///
	c(0.95) p(2) ///
	graph_options( ///
	ylab(-20(20)80, angle(0) glpattern(dot) glcolor(black%40)) ///
	xlab(,grid glpattern(dot) glcolor(black%40)) ///
	legend(off) ///
	graphregion(color(white)) ///
	xsize(7) ysize(4.7))

*------------------------------------------------------------------------------*
clear all
