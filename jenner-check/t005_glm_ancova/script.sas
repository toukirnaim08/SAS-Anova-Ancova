/* Adapted from AonovaAncova.sas (toukirnaim08/SAS-Anova-Ancova).
 * The original's ANCOVA step models COUNT on SEASON with ATEMP as a
 * continuous covariate (`model count=season atemp / solution ss3`),
 * then the season|atemp interaction model, both with Tukey-adjusted
 * LSMEANS. Kept unmodified here against a small inline sample shaped
 * like the repo's real daily.sas7bdat.
 */

data mydata.daily;
	length season $6;
	input season $ workingday casual count atemp;
	datalines;
winter 0 45 985 8.2
winter 1 20 1102 7.9
winter 1 18 1250 8.5
winter 0 60 801 9.1
winter 1 22 1330 8.0
spring 1 120 3450 15.6
spring 0 310 3120 16.2
spring 1 140 3600 15.9
spring 1 135 3700 16.5
spring 0 295 3050 15.1
summer 0 620 5200 26.8
summer 1 410 5600 27.4
summer 1 395 5720 28.0
summer 0 600 5100 26.2
summer 1 420 5850 27.9
fall 1 210 4200 20.3
fall 0 380 3990 19.8
fall 1 200 4350 20.7
fall 1 215 4410 20.5
fall 0 375 3910 19.5
;
run;

proc glm data=mydata.daily;
	class season;
	model count=season atemp/ solution ss3;
	lsmeans season/ adjust=tukey;
	run;

proc glm data=mydata.daily;
	class season;
	model count=season|atemp/ solution ss3;
	lsmeans season/ adjust=tukey;
	run;
