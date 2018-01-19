Siemens
-------

Physiological data collection on the Siemens scanners uses the physiological monitoring unit (PMU). The sampling intervals are set to

ECG: 2.5 ms
RESP: 20 ms
PULS: 20 ms
EXT: 5 ms

There are several ways to control the physiological data collection. The 'manual' version is available on all platforms. It uses the telnet mpcu to manually start and stop the log file acquisition. The log files (logFileName.ecg, logFileName.resp, logFileName.puls, logFileName.ext) are stored in \MedCom\log. More details can on how to record the data can be found here (https://cfn.upenn.edu/aguirre/wiki/public:pulse-oximetry_during_fmri_scanning).

LogStartMDHTime and LogStopMDHTime