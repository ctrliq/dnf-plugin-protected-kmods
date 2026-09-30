#!/bin/bash

. ../test-common.sh

# Test that a kmod naming no kernel package, configured with a "-base" variant, protects the plain variant kernel
copy_packages kernel-rt1 test15a
copy_packages kmod-test-rt-base1 test15a
mkrepo test15a
mkdnfconfig test15a
installpkg kernel-rt kmod-test-rt-base
copy_packages kernel-rt2 test15b
mkrepo test15b
mkdnfconfig test15b
testdnfcmd test15b "-y update" "INFO: kmod-test-rt-base: filtering kernel-rt 6.0.0-2, no precompiled modules available" "Nothing to do"
cleanup
exitcode
