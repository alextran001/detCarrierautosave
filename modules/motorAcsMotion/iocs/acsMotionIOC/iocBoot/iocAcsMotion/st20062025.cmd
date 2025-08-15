#!../../bin/linux-x86_64/acsMotion

< /epics/common/xf19id2-ioc1-netsetup.cmd

< envPaths
< envVars

cd "${TOP}"

## Register all support components
dbLoadDatabase "dbd/acsMotion.dbd"
acsMotion_registerRecordDeviceDriver pdbbase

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
iocInit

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
