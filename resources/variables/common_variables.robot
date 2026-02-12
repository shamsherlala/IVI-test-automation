*** Settings ***
Library    OperatingSystem

*** Variables ***
# Load test data
${DATA_FILE}        ${EXECDIR}/data/test_data.yaml

# Common timeouts
${SHORT_WAIT}       2s
${MEDIUM_WAIT}      5s
${LONG_WAIT}        10s

# Test result markers
${PASS}             PASS
${FAIL}             FAIL