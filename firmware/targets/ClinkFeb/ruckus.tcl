# Load RUCKUS environment and library
source -quiet $::env(RUCKUS_DIR)/vivado_proc.tcl

#############################################
# Check for version between 2022.1 and 2024.1
#############################################
# Q: Why this range?
# A: We are finding that 2024.2 and 2025.1 is
#    creating "hold" timing errors that are
#    not observed in the older versions
#############################################
if { [VersionRangeCheck 2022.1 2024.1] < 0 } {exit -1}

# Load submodules' code and constraints
loadRuckusTcl $::env(TOP_DIR)/submodules/surf
loadRuckusTcl $::env(TOP_DIR)/submodules/clink-gateway-fw-lib

# Load local source Code and constraints
loadSource -dir "$::DIR_PATH/hdl"
