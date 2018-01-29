PhysIO Wiki Main Page
=====================

This Wiki contains the most up-to date User Guide to the PhysIO Toolbox. It is most conveniently viewed online with gitlab-formatting. Its content can also be retrieved offline after downloading the toolbox, in folder `physio/wikidocs` as
- plain text `.md` markdown files
- as single HTML and PDF  file: `documentation.{html,pdf}`


List of current Wiki files
--------------------------

- [HOME](HOME): This page. Landing Page of PhysIO Wiki. Navigation to all other files and this explanation.
- [FAQ](FAQ): Frequently asked questions (for users) (also frequently updated!)
- [QUICKSTART](QUICKSTART): Example script and how to use it on test data, Intro to Batch Editor GUI
- [EXAMPLES](EXAMPLES): List and explanation of all examples available for download
- [MANUAL](MANUAL): Detailed overview of the toolbox functionality, following its modular structure
    - *These pages are under construction, therefore also check the `physio/docs/QuickStart_PhysIO_Toolbox.pdf` for now, which contains a slightly out-dated, but in principle valid documentation of the toolbox structure*
    - [Read-In of Logfiles](MANUAL_PART_READIN)
    - **TODO** [Preprocessing Physiological Data](MANUAL_PART_PREPROC)
    - **TODO** [Physiological Noise Modeling](MANUAL_PART_MODEL)
    - **TODO** [Performance Assessment](MANUAL_PART_ASSESS)
    - **TODO** [Technical Documentation](MANUAL_PART_DEVELOPERS) For developers, list of all functions, see header of `.m` files for now


Other sources of Documentation
------------------------------

Documentation for this toolbox is also provided in the following forms:

1. Overview and guide to further documentation: README.md and CHANGELOG.md
    - [README.md](https://gitlab.ethz.ch/physio/physio-doc/blob/master/README.md): purpose, installation, getting started, pointer to more help
    - [CHANGELOG.md](https://gitlab.ethz.ch/physio/physio-doc/blob/master/CHANGELOG.md): List of all toolbox versions and the respective release notes, 
      i.e. major changes in functionality, bugfixes etc.

2. Within SPM: All toolbox parameters and their settings are explained in the 
   Help Window of the SPM Batch Editor

3. Within Matlab: Extensive header at the start of each `tapas_physio_*` function and commenting
    - accessible via `help` and `doc` commands from Matlab command line
    - starting point for all parameters (comments within file): `edit tapas_physio_new` 
    - also useful for developers (technical documentation)

4. Scientific Documentation: Our [paper](https://doi.org/10.1016/j.jneumeth.2016.10.019) on the PhysIO Toolbox explains both the scientific background on physiological noise modeling, as well as the modular structure of the toolbox as comprehensivce yet succinct as we (and the reviewers) could.