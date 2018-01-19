Siemens
-------

Collecting physiological data on the Siemens scanners uses the patient monitoring unit (PMU). The sampling times are set to

ECG: 2.5 ms
RESP: 20 ms
PULS: 5 ms
EXT: 5ms


There are several ways to collect physiological data on Siemens scanners. The 'manual' version is available on both VE (1.5 & 3T) and VB (7T) platforms. It uses the telnet mpcu to manually start and stop the log file acquisition.: (i) starting the recording manually through mpcutelnet
ECG: 2.5ms
RESP: 20ms
PULS: 20ms
EXT: 5ms

LogStartMDHTime and LogStopMDHTime