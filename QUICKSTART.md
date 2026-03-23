Quickstart Manual
=================

Purpose
-------

This page provides simple walk-throughs of the SPM Batch Editor GUI, the scripts to run the main examples, and the most common output plots of the PhysIO Toolbox.


Requirements
------------

- Download the latest PhysIO Toolbox version from the [TAPAS PhysIO software release page](https://github.com/ComputationalPsychiatry/PhysIO/releases) on GitHub.
- Download the example data by running `tapas_physio_download_example_data()` in the main folder of PhysIO.


One-Page-Quickstart (with SPM)
------------------------------

Using the SPM Batch Editor GUI for the PhysIO Toolbox

1. Go to the `PhysIO` folder and run `tapas_physio_init()`
    - This should check whether PhysIO and SPM are properly installed, whether paths are set correctly, and whether the PhysIO folder is properly linked (or copied, for Windows) to the sub-folder `spm/toolbox`, where SPM expects its Batch Editor toolboxes to reside.
2. (Re-)Start SPM (`spm fmri`) and open the Batch editor (Button Batch in SPM GUI).
3. The PhysIO Toolbox should now show up under SPM -> Tools -> TAPAS PhysIO Toolbox
4. Change directory (!) to `examples/Siemens_VB/PPU3T_Sync_First`-folder and open an example spm-job file with the Batch Editor, e.g., `example_siemens_vb_ppu3t_sync_first_spm_job.m`

    - If you click on any of the various parameters, you will see a detailed description in the Help Box in the lower part of the Batch Editor window. 
5. Press Play (in the Batch Editor)!
6. Feel free to try out the other batches in other vendor/device subfolders, which always end in `*_spm_job.m` or `*_spm_job.mat`

![Quickstart PhysIO Toolbox as SPM Toolbox via Batch Editor](images/one_page_quickstart.png)

One-Page-Quickstart (Matlab only, no SPM)
------------------------------

1. Go to the `tapas/PhysIO` folder and run `tapas_physio_init()`
2. Change Matlab directory to `examples/Philips/ECG3T`-folder
3. Open an example matlab script, e.g., `example_philips_ecg3t_matlab_script.m`
4. Press Play (in Matlab, or F5)!
5. Feel free to try out the other matlab scripts in other vendor/device subfolders, which always end in `*_matlab_script.m`
    - A detailed documentation of all parameters is found in `tapas_physio_new.m`, next to each parameter, just open this file with Matlab or any editor.

Troubleshoot
------------

1. If the PhysIO Toolbox does not show up in the SPM Batch Editor, the necessary matlab code-files cannot be found by SPM.
    - Manually copy the PhysIO Toolbox folder `PhysIO` to `spm/toolbox/PhysIO`(see Figure 1).
2. See more troubleshooting help on the [FAQ](https://github.com/ComputationalPsychiatry/PhysIO/wiki/FAQ) page