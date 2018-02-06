# Siemens

## Manual Recording

Physiological data collection on the Siemens scanners uses the physiological monitoring unit (PMU). The initial sampling is performed at 400 Hz, but through the PMU buffer the effective sampling intervals are ECG: 2.5 ms, RESP: 20 ms, PULS: 20 ms and EXT: 5 ms.

There are several ways to control the physiological data collection. The 'manual' version is available on all platforms. It uses the telnet mpcu/ideacmdtool to manually start and stop the log file acquisition. The log files (logFileName.ecg, logFileName.resp, logFileName.puls, logFileName.ext) are stored in \MedCom\log. More details on how to record these data can be found [here] (https://cfn.upenn.edu/aguirre/wiki/public:pulse-oximetry_during_fmri_scanning) or in the "Other Miscellaneous Topics" slides from the IDEA course.

An example of a .puls logfile is given below. The data are stored in one long line. The text between 5002 and 6002 forms the header, and the text between 5003 and 6003 the footer. Important information in the footer is the LogStartMDHTime and the LogStopMDHTime (in ms since midnight), which can be used to synchronize the logfiles with the dicom images using the AcquisitionTime in the dicom header (in hhmmss.ms). The values 5000 and 6000 are inserted into the signal trace and indicate trigger events. Note that only the modality which is selected to be displayed during the acquisition will have triggers.

```
1 2 40 280 5002 Logging PULSE signal: reduction factor = 1, PULS_SAMPLES_PER_SECOND = 50; PULS_SAMPLE_INTERVAL = 20000 6002 1653 1593 1545 1510 1484 ...
ACQ FINISHED
 6002 3093 3096 3064 5000 3016 2926 5003
ECG  Freq Per: 0 0
PULS Freq Per: 66 906
RESP Freq Per: 18 3260
EXT  Freq Per: 0 0
ECG  Min Max Avg StdDiff: 0 0 0 0
PULS Min Max Avg StdDiff: 731 1113 914 1
RESP Min Max Avg StdDiff: 3080 4540 3779 73
EXT  Min Max Avg StdDiff: 0 0 0 0
NrTrig NrMP NrArr AcqWin: 0 0 0 0
LogStartMDHTime:  47029710
LogStopMDHTime:   47654452
LogStartMPCUTime: 47030087
LogStopMPCUTime:  47652240
6003
```

## CMRR Sequence

The CMRR sequence on VD/VE also allows the automatic recording of physiological log files (to be selected in the sequence special card). For more information have a look at the [manual](https://www.cmrr.umn.edu/multiband/). The physiological traces are stored in logFileName_PULS.log, logFileName_RESP, logFileName_ECG.log. Timing information is stored in logFileName_Info.log and external trigger events in logFileName_EXT.log.

An example of the current format (December 2017, Release 016a) for the logFileName_Info.log is given below: 

```
UUID        = 7a16ea95-ac36-4ee3-9b76-bbb686ac07ca
ScanDate    = 20171206_150609
LogVersion  = EJA_1
LogDataType = ACQUISITION_INFO
NumSlices   = 48
NumVolumes  = 30
NumEchoes   = 3

VOLUME   SLICE   ACQ_START_TICS  ACQ_FINISH_TICS  ECHO

     0       0         21754755         21754762     0
     0      12         21754755         21754762     0
     0      24         21754755         21754762     0
     0      36         21754755         21754762     0
     0       0         21754763         21754770     1
     0      12         21754763         21754770     1
     0      24         21754763         21754770     1
     0      36         21754763         21754770     1
     0       0         21754771         21754779     2
     0      12         21754771         21754779     2
     0      24         21754771         21754779     2
     0      36         21754771         21754779     2
     0       5         21754787         21754795     0
     0      17         21754787         21754795     0
     0      29         21754787         21754795     0
     0      41         21754787         21754795     0
     0       5         21754795         21754803     1
     0      17         21754795         21754803     1
```

The accompanying logFileName_PULS.log looks like this:

```
UUID        = 7a16ea95-ac36-4ee3-9b76-bbb686ac07ca
ScanDate    = 20171206_150609
LogVersion  = EJA_1
LogDataType = PULS
SampleTime  = 2

ACQ_TIME_TICS  CHANNEL  VALUE  SIGNAL

     21747857     PULS   2086 
     21747859     PULS   2076 
     21747861     PULS   2071 
     21747863     PULS   2057 
     21747867     PULS   2038 
     21747869     PULS   2024 
     21747871     PULS   2010 
     21747873     PULS   1991 
     21747875     PULS   1976 
     21747877     PULS   1962 
```

PhysIO uses the logFileName_Info.log to synchronize the physiological traces with the data acquisition. Note that the reference slice does not yet take into account the multiband slice ordering, but just assumes an even distribution. Older version of the CMRR sequence produced slightly different output files, which might work. Please log an issue if you have a very different format that is not supported.

# Human Connectome Project

Disclaimer: Most of the information below is a best guess from the developers, but without any guarantee of accuracy.

The physiological log file (*paradigm*_Physio_log.txt) distributed with the Human Connectome Project data contains respiratory and puls-oximeter data in one file. The first column marks when data acquisition is performed, the second and third contain the respiratory and puls-oximeter traces, respectively. The files are written at a sampling rate of 400Hz and start and end with the scan. PhysIO does provide a reader, you just need to select the appropriate option in the file format tab. An example is provided below:

```
1	1904	1756
1	1904	1756
1	1907	1754
1	1904	1756
1	1907	1756
1	1907	1756
1	1907	1758
1	1907	1760
1	1910	1760
1	1907	1762
1	1907	1762
1	1904	1764
1	1907	1766
1	1904	1766
1	1907	1768
1	1907	1768
1	1904	1768
1	1904	1770
1	1904	1770
1	1904	1772
1	1904	1772
1	1904	1776
1	1904	1776
1	1904	1778
1	1904	1780
```