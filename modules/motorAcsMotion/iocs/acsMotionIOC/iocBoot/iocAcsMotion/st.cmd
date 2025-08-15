#!../../bin/linux-x86_64/acsMotion

< /epics/common/xf19id2-ioc1-netsetup.cmd

< envPaths
< envVars

cd "${TOP}"

## Register all support components
dbLoadDatabase("$(TOP)/dbd/acsMotion.dbd")
acsMotion_registerRecordDeviceDriver(pdbbase)

cd "${TOP}/iocBoot/${IOC}"

## motorUtil (allstop & alldone)
dbLoadRecords("$(MOTOR)/db/motorUtil.db", "P=$(PREFIX)")

## 
#< AcsMotion.cmd
< ChitraAcsMotion.cmd
##
#< AcsMotionAuxIO.cmd

#dbLoadRecords("virtualdz1.db","P=$(PREFIX),R=DET:DZ1")

#ioc for manage-iocs reboot
dbLoadRecords("$(IOCSTATS)/db/iocAdminSoft.db", "IOC=XF:19IDD-ES{detCarrier}")

### autoSaveRestore setup
# Autosave configuration (pre-init)
save_restoreSet_Debug(0)

# status-PV prefix, so save_restore can find its status PV's.
save_restoreSet_status_prefix("$(PREFIX)")

# Ok to save/restore save sets with missing values (no CA connection to PV)?
save_restoreSet_IncompleteSetsOk(1)

# Save dated backup files?
# In the restore operation, a copy of the save file will be written.  The
# file name can look like "auto_settings.sav.bu", and be overwritten every
# reboot, or it can look like "auto_settings.sav_020306-083522" (this is what
# is meant by a dated backup file) and every reboot will write a new copy.
save_restoreSet_DatedBackupFiles(1)

# Number of sequenced backup files to write
save_restoreSet_NumSeqFiles(1)
# Time interval between sequenced backups
save_restoreSet_SeqPeriodInSeconds(300)
# specify where save files should be
set_savefile_path("$(MOTOR)", "as")

# specify what save files should be restored.  Note these files must be
# in the directory specified in set_savefile_path(), or, if that function
# has not been called, from the directory current when iocInit is invoked
# example: set_pass0_restoreFile("autosave_geiger.sav")

# specify directories in which to to search for included request files
# set_requestfile_path(${TOP}, "autosaveReqs")
set_requestfile_path("$(MOTOR)/db", "")
set_requestfile_path("$(TOP)/iocBoot/$(IOC)", "")

dbLoadRecords("$(AUTOSAVE)/db/save_restoreStatus.db","P=$(PREFIX)")

# Ok to retry connecting to PVs whose initial connection attempt failed?
save_restoreSet_CAReconnect(1)

# Set callback timeout to trigger save on disconnect (shutdown)
save_restoreSet_CallbackTimeout(5)

# restore settings in pass 0 so encoder ratio is set correctly for position restore in device support init
set_pass0_restoreFile("acsmotion_settings.sav")
# restore positions in pass 0 so motors don't move
set_pass0_restoreFile("acsmotion_positions.sav")
set_pass1_restoreFile("acsmotion_settings.sav")


iocInit

 # Wait 5 seconds before starting autosave
epicsThreadSleep(5.0)  

# Save motor positions every 5 seconds
create_monitor_set("acsmotion_positions.req", 5, "")
# Save motor settings every 30 seconds
create_monitor_set("acsmotion_settings.req", 30, "")

# Set callback timeout to trigger save on disconnect (shutdown)
save_restoreSet_CallbackTimeout(5)

## motorUtil (allstop & alldone)
motorUtilInit("$(PREFIX)")

<Chitra_config_DetSup.cmd

#define enable controllers
#CNEN closed loop ENABLE
#epicsThreadSleep(1)
#dbpf x19Det:m1.CNEN 1
#dbpf $(PREFIX)m1.CNEN 1
#dbpf $(PREFIX)m2.CNEN 1
#dbpf $(PREFIX)m3.CNEN 1
#dbpf $(PREFIX)m4.CNEN 1
#dbpf $(PREFIX)c7:START_COMMUT_HorZ1 1
#dbpf $(PREFIX)c2:START_VerY_CL 1
#dbpf $(PREFIX)c2:START_HorX_CL 1
#dbpf $(PREFIX)c2:START_HorZ1_CL 1
#dbpf xf19DetCa:m3.UREV 50
#dbpf xf19DetCa:m2.RMOD 2
#dbpf xf19DetCa:m2.FRAC .5
# Boot complete
