* Encoding: UTF-8.
*check frequency.
FREQUENCIES VARIABLES=SleepTotalTime SportTotalTime ScreenTotalTime 
  /STATISTICS=STDDEV MINIMUM MAXIMUM MEAN MEDIAN SKEWNESS SESKEW KURTOSIS SEKURT 
  /HISTOGRAM NORMAL 
  /ORDER=ANALYSIS.

*recode skewed LPA indicators (winnow).
RECODE SportTotalTime (6 thru Highest=6).
VARIABLE LABELS  SportTotalTime '99% and above --> 99%'.
EXECUTE.

RECODE ScreenTotalTime (3 thru Highest=3).
VARIABLE LABELS  ScreenTotalTime '99% and above --> 99%'.
EXECUTE.

COMPUTE sqrtSPORT=SQRT(SportTotalTime).
VARIABLE LABELS  sqrtSPORT 'COMPUTE sqrtSPORT=SQRT(SportTotalTime)'.
EXECUTE.

COMPUTE lg10SPORT=LG10(SportTotalTime+1).
VARIABLE LABELS  lg10SPORT 'COMPUTE lg10SPORT=LG10(SportTotalTime)'.
EXECUTE.

COMPUTE sqrtSCREEN=SQRT(ScreenTotalTime).
VARIABLE LABELS  sqrtSCREEN 'COMPUTE sqrtSCREEN=SQRT(ScreenTotalTime)'.
EXECUTE.

COMPUTE lg10SCREEN=LG10(ScreenTotalTime+1).
VARIABLE LABELS  lg10SCREEN 'COMPUTE lg10SCREEN=LG10(ScreenTotalTime)'.
EXECUTE.

*check frequency.
FREQUENCIES VARIABLES=SleepTotalTime SportTotalTime ScreenTotalTime sqrtSPORT lg10SPORT sqrtSCREEN lg10SCREEN
  /STATISTICS=STDDEV MINIMUM MAXIMUM MEAN MEDIAN SKEWNESS SESKEW KURTOSIS SEKURT 
  /HISTOGRAM NORMAL 
  /ORDER=ANALYSIS.

*Sleep-raw score, Sport and Screen-winnowing score or sqrt score.

*create lagged variables.
DO IF id=LAG(id,1)  AND Day=( LAG(Day,1) + 1 ) .
              COMPUTE   ER1_lag1=LAG(ER1,1).
                            END IF.
execute.

DO IF id=LAG(id,1)  AND Day=( LAG(Day,1) + 1 ) .
              COMPUTE   ER2_lag1=LAG(ER2,1).
                            END IF.
execute.

*recode missing.
RECODE id KG Class Age Gender EducationMother EducationFather JobMother JobFather SleepTotalTime
SleepQuality SportTotalTime ScreenTotalTime ER1 ER2 Day Weekend sqrtSPORT lg10SPORT sqrtSCREEN lg10SCREEN ER1_lag1 ER2_lag1 (missing=-999).
EXECUTE.

MISSING VALUES id KG Class Age Gender EducationMother EducationFather JobMother JobFather SleepTotalTime
SleepQuality SportTotalTime ScreenTotalTime ER1 ER2 Day Weekend sqrtSPORT lg10SPORT sqrtSCREEN lg10SCREEN ER1_lag1 ER2_lag1 (-999).
EXECUTE.



