Quickstart Manual
=================

Purpose
-------

This page provides simple walk-throughs of the SPM Batch Editor GUI, the scripts to run the main examples, and the most common output plots of the PhysIO Toolbox.


Requirements
------------

- Download the latest PhysIO Toolbox version from the [TAPAS software release page](https://github.com/translationalneuromodeling/tapas/releases) on GitHub.
- Download the `physio-examples` repository of the PhysIO Toolbox from our [TNU website](https://www.tnu.ethz.ch/en/software/tapas/data.html)


One-Page-Quickstart (with SPM)
------------------------------

...of SPM Batch Editor GUI for PhysIO Toolbox

1. Copy the PhysIO Toolbox `physio/code` folder to `spm/toolbox`
    - (Optional) Rename the folder to something meaningful, e.g. PhysIO (see Figure 1).
2. (Re-)Start SPM (spm fmri) and the Batch editor.
3. The PhysIO Toolbox should now occur under SPM -> Tools -> TAPAS PhysIO Toolbox
4. Change directory (!) to `examples/Philips/ECG3T`-folder and load an example spm_job file into the batch editor, e.g : `example_spm_job_ECG3T.m`
5. Press Play!

![Quickstart PhysIO Toolbox as SPM Toolbox via Batch Editor](images/one_page_quickstart.png)
