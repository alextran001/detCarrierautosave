# Set IP address
#test stand
#epicsEnvSet("IP", "10.67.146.100")
#detector carrier
epicsEnvSet("IP", "10.67.146.105")
epicsEnvSet("IOCSH", "$(MOTOR)/modules/motorAcsMotion/acsMotionApp")


# Use the following line if motorAcsMotion is built as a submodule of motor
#!iocshLoad("$(MOTOR)/iocsh/ACS_Motion_tcp.iocsh", "INSTANCE=ACS1,IP_ADDR=10.0.0.100,NUM_AXES=8,IDLE_POLL=0.2")
#iocshLoad("$(MOTOR)/iocsh/ACS_Motion_tcp.iocsh", "INSTANCE=ACS1,IP_ADDR=$(IP),NUM_AXES=8,IDLE_POLL=0.2")
#iocshLoad("$(IOCSH)/iocsh/ACS_Motion_tcp.iocsh", "INSTANCE=ACS1,IP_ADDR=10.67.146.100,NUM_AXES=4,IDLE_POLL=0.2")
iocshLoad("$(IOCSH)/iocsh/ACS_Motion_tcp.iocsh", "INSTANCE=ACS1,IP_ADDR=$(IP),NUM_AXES=4,IDLE_POLL=0.2")
# Use the following line if motorAcsMotion is built as a standalone module
#iocshLoad("$(MOTOR_ACSMOTION)/iocsh/ACS_Motion_tcp.iocsh", "INSTANCE=ACS1,IP_ADDR=10.0.0.100,NUM_AXES=8,IDLE_POLL=0.2")
#iocshLoad("$(MOTOR_ACSMOTION)/iocsh/ACS_Motion_tcp.iocsh", "INSTANCE=ACS1,IP_ADDR=10.67.146.100,NUM_AXES=4,IDLE_POLL=0.2")

# Load motor records
#dbLoadTemplate("AcsMotion.substitutions","P=$(PREFIX)")
dbLoadTemplate("Chitra_DetSup.substitutions","P=$(PREFIX)")

# Load an asyn record for debugging
dbLoadRecords("$(ASYN)/db/asynRecord.db","P=$(PREFIX),R=asyn,PORT=ACS1_ETH,ADDR=0,OMAX=256,IMAX=256")
